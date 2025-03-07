package com.api.apigateway.filter;

import cn.hutool.json.JSONUtil;
import com.api.apiclientsdk.utils.SignUtils;
import com.api.common.common.ErrorCode;
import com.api.common.common.ResultUtils;
import com.api.common.manager.APIInterfaceLogManager;
import com.api.common.model.entity.InterfaceInfo;
import com.api.common.model.entity.InterfaceInfoLog;
import com.api.common.model.entity.User;
import com.api.common.service.InnerInterfaceInfoService;
import com.api.common.service.InnerUserInterfaceInfoService;
import com.api.common.service.InnerUserService;
import com.google.gson.Gson;
import lombok.extern.slf4j.Slf4j;
import org.apache.commons.lang3.StringUtils;
import org.apache.dubbo.config.annotation.DubboReference;
import org.reactivestreams.Publisher;
import org.springframework.cloud.gateway.filter.GatewayFilterChain;
import org.springframework.cloud.gateway.filter.GlobalFilter;
import org.springframework.cloud.gateway.route.RouteDefinitionWriter;
import org.springframework.core.Ordered;
import org.springframework.core.io.buffer.DataBuffer;
import org.springframework.core.io.buffer.DataBufferFactory;
import org.springframework.core.io.buffer.DataBufferUtils;
import org.springframework.http.HttpHeaders;
import org.springframework.http.HttpMethod;
import org.springframework.http.HttpStatus;
import org.springframework.http.server.reactive.ServerHttpRequest;
import org.springframework.http.server.reactive.ServerHttpResponse;
import org.springframework.http.server.reactive.ServerHttpResponseDecorator;
import org.springframework.stereotype.Component;
import org.springframework.web.server.ServerWebExchange;
import reactor.core.publisher.Flux;
import reactor.core.publisher.Mono;

import javax.annotation.Resource;
import java.nio.charset.StandardCharsets;
import java.util.*;

/**
 * @author: 崔老爷
 * Date: 2024/9/28 12:52
 * @Description: 全局过滤
 */

@Component
@Slf4j
public class CustomGlobalFilter implements GlobalFilter, Ordered {


    @DubboReference
    private InnerUserService innerUserService;
    @DubboReference
    private InnerInterfaceInfoService innerInterfaceInfoService;
    @DubboReference
    private InnerUserInterfaceInfoService innerUserInterfaceInfoService;
    @Resource
    private APIInterfaceLogManager apiInterfaceLogManager;

    private static final List<String> IP_WHITE_LIST = Arrays.asList("127.0.0.1");

    private static final String INTERFACE_INFO_PATH = "http://localhost:8100";

    /**
     * 1.用户发送请求到 API 网关
     *
     * @param exchange
     * @param chain
     * @return
     */
    @Override
    public Mono<Void> filter(ServerWebExchange exchange, GatewayFilterChain chain) {
        log.info("-----------------CustomGlobalFilter-----------------");
        //2.请求日志
        ServerHttpRequest request = exchange.getRequest();
        String path = INTERFACE_INFO_PATH + request.getPath().value();
        String method = request.getMethod().toString();
        log.info("请求唯一标识：" + request.getId());
        log.info("请求路径：" + request.getPath());
        log.info("请求方法：" + method);
        log.info("请求参数：" + request.getQueryParams());
        log.info("请求体：" + request.getHeaders().getFirst("body"));
        log.info("请求头：" + request.getHeaders());
        log.info("请求来源地址：" + request.getLocalAddress());
        String sourceAddress = Objects.requireNonNull(request.getLocalAddress()).getHostString();
        ServerHttpResponse response = exchange.getResponse();
        //3.访问控制-（黑白名单）
//        if (!IP_WHITE_LIST.contains(sourceAddress)) {
//            //不在白名单内的地址，就让其访问
//            response.setStatusCode(HttpStatus.FORBIDDEN);
//            return response.setComplete();
//        }
        //4.用户鉴权（判断 ak、sk 是否合法）
        HttpHeaders headers = request.getHeaders();
        String accessKey = headers.getFirst("accessKey");
        String nonce = headers.getFirst("nonce");
        String timestamp = headers.getFirst("timestamp");
        String sign = headers.getFirst("sign");
        String body = headers.getFirst("body");
        User invokeUser = null;
        try {
            invokeUser = innerUserService.getInvokeUser(accessKey);
        } catch (Exception e) {
            log.error("getInvokeUser error", e);
        }
        if (invokeUser == null) {
            return handleNoAuth(response);
        }
        if (Long.parseLong(Objects.requireNonNull(nonce)) > 10000L) {
            return handleNoAuth(response);
        }
        // 时间和当前时间不能超过 5 分钟
        long currentTime = System.currentTimeMillis() / 1000;
        final long FIVE_MINUTES = 60 * 5L;
        if ((currentTime - Long.parseLong(timestamp)) >= FIVE_MINUTES) {
            return handleNoAuth(response);
        }
        // 实际情况中是从数据库中查出 secretKey
        String secretKey = invokeUser.getSecretKey();
        String serverSign = SignUtils.genSign(body, secretKey);
        if (sign == null || !sign.equals(serverSign)) {
            return handleNoAuth(response);
        }
        //5.请求的模拟接口是否存在？
        //从数据库中查询模拟接口是否存在，已经请求方法是否匹配,这边调用前端直接传入参数和对应接口id
        InterfaceInfo interfaceInfo = null;
        Gson gson = new Gson();
        if (StringUtils.isBlank(body)) {
            return handleNoAuth(response);
        }
        Map<String, String> bodyMap = gson.fromJson(body, Map.class);
        String id = bodyMap.get("id");
        try {
//            interfaceInfo = innerInterfaceInfoService.getInterfaceInfo(path, method);
            interfaceInfo = innerInterfaceInfoService.getInterfaceInfoById(id);
        } catch (Exception e) {
            log.error("getInvokeUser error", e);
        }
        if (interfaceInfo == null) {
            return handleNoAuth(response);
        }
        final Long userId = invokeUser.getId();
        final Long interfaceInfoId = interfaceInfo.getId();
        //判断调用接口是否是测试调用，如果是测试调用

        /**
         * todo 用户是否还有调用次数
         * 根据用户id和接口id获取用户接口关系详情对象
         * 从用户接口关系详情对象中获取剩余调用次数
         * 判断剩余调用次数是否 >0 如果小于0则直接拒绝
         * 大于0则直接执行调用接口流程
         * 因为是在网关层统一实现，为避免在网关层引入业务层的环境，加深耦合度，我们采取远程RPC调用接口管理平台的接口实现
         */
        int invokeInterfaceNum = innerUserInterfaceInfoService.invokeInterfaceNum(userId, interfaceInfoId);
        if (invokeInterfaceNum <= 0) {
            return handleNoInterfaceInvokeCount(response);
        }
        //6.请求转发，调用模拟接口 + 7.响应日志 + 8.调用成功，接口调用次数 + 1
        return handleResponse(exchange, chain, interfaceInfoId, userId);

    }

    /**
     * 处理响应
     *
     * @param exchange
     * @param chain
     * @return
     */
    public Mono<Void> handleResponse(ServerWebExchange exchange, GatewayFilterChain chain, long interfaceInfoId, long userId) {
        try {
            ServerHttpResponse originalResponse = exchange.getResponse();
            // 缓存数据的工厂
            DataBufferFactory bufferFactory = originalResponse.bufferFactory();
            // 拿到响应码
            HttpStatus statusCode = originalResponse.getStatusCode();
            if (statusCode == HttpStatus.OK) {
                // 装饰，增强能力
                ServerHttpResponseDecorator decoratedResponse = new ServerHttpResponseDecorator(originalResponse) {
                    // 等调用完转发的接口后才会执行
                    @Override
                    public Mono<Void> writeWith(Publisher<? extends DataBuffer> body) {
                        log.info("body instanceof Flux: {}", (body instanceof Flux));
                        if (body instanceof Flux) {
                            Flux<? extends DataBuffer> fluxBody = Flux.from(body);
                            // 往返回值里写数据
                            // 拼接字符串
                            return super.writeWith(
                                    fluxBody.map(dataBuffer -> {
                                        // 8. 调用成功，接口调用次数 + 1 invokeCount
                                        try {
                                            innerUserInterfaceInfoService.invokeCount(interfaceInfoId, userId);
                                        } catch (Exception e) {
                                            log.error("invokeCount error", e);
                                        }
                                        byte[] content = new byte[dataBuffer.readableByteCount()];
                                        dataBuffer.read(content);
                                        DataBufferUtils.release(dataBuffer);//释放掉内存
                                        // 构建日志
                                        StringBuilder sb2 = new StringBuilder(200);
                                        List<Object> rspArgs = new ArrayList<>();
                                        rspArgs.add(originalResponse.getStatusCode());
                                        String data = new String(content, StandardCharsets.UTF_8); //data
                                        sb2.append(data);
                                        // 打印日志
                                        log.info("响应结果：" + data);
                                        return bufferFactory.wrap(content);
                                    }));
                        } else {
                            //9.调用失败，返回一个规范的错误码
                            log.error("<--- {} 响应code异常", getStatusCode());
                        }
                        return super.writeWith(body);
                    }
                };
                InterfaceInfoLog interfaceInfoLog = new InterfaceInfoLog();
                interfaceInfoLog.setInterface_info_id(interfaceInfoId);
                interfaceInfoLog.setUser_id(userId);
                interfaceInfoLog.setCode(decoratedResponse.getStatusCode().value());
                Gson gson=new Gson();
                apiInterfaceLogManager.sendMessage(gson.toJson(interfaceInfoLog));
                // 设置 response 对象为装饰过的
                return chain.filter(exchange.mutate().response(decoratedResponse).build());
            }
            return chain.filter(exchange); // 降级处理返回数据
        } catch (Exception e) {
            log.error("网关处理响应异常" + e);
            InterfaceInfoLog interfaceInfoLog = new InterfaceInfoLog();
            interfaceInfoLog.setInterface_info_id(interfaceInfoId);
            interfaceInfoLog.setUser_id(userId);
            interfaceInfoLog.setCode(e.hashCode());
            interfaceInfoLog.setMessage(e.getMessage());
            Gson gson=new Gson();
            apiInterfaceLogManager.sendMessage(gson.toJson(interfaceInfoLog));
            return chain.filter(exchange);
        }
    }

    /**
     * 返回接口没有调用次数时，返回错误信息
     *
     * @param response
     * @return
     */
    public Mono<Void> handleNoInterfaceInvokeCount(ServerHttpResponse response) {
        // 当请求发生错误时自定义返回值
        response.setStatusCode(HttpStatus.INTERNAL_SERVER_ERROR);
        response.getHeaders().add(HttpHeaders.CONTENT_TYPE, "application/json");
        byte[] bytes = JSONUtil.toJsonStr(ResultUtils.error(ErrorCode.INVOKE_INTERFACE_ERROR, "接口调用次数已用尽")).getBytes();
        // 使用 response.writeWith 将数据写入响应体
        /**
         * response.writeWith：这个方法接受一个 Publisher<DataBuffer>，将数据写入响应的 body。这里通过 Mono.just(buffer) 来将 DataBuffer 写入响应。
         * response.writeWith 已经完成了响应体的写入，因此不需要再调用 response.setComplete()。
         * DataBuffer：使用 response.bufferFactory().wrap(bytes) 将字节数组包装为 DataBuffer。
         */
        DataBuffer buffer = response.bufferFactory().wrap(bytes);
        response.getHeaders().setContentLength(bytes.length);
        return response.writeWith(Mono.just(buffer));
    }

    public Mono<Void> handleNoAuth(ServerHttpResponse response) {
        response.setStatusCode(HttpStatus.FORBIDDEN);
        return response.setComplete();
    }

    public Mono<Void> handleInvokeError(ServerHttpResponse response) {
        response.setStatusCode(HttpStatus.INTERNAL_SERVER_ERROR);
        return response.setComplete();
    }

    @Override
    public int getOrder() {
        return -1;
    }
}
