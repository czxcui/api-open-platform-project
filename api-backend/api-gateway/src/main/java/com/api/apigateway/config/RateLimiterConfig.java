package com.api.apigateway.config;

import com.api.apiclientsdk.utils.SignUtils;
import com.api.common.model.entity.User;
import com.api.common.service.InnerInterfaceInfoService;
import com.api.common.service.InnerUserService;
import lombok.extern.slf4j.Slf4j;
import org.apache.commons.lang3.StringUtils;
import org.apache.dubbo.config.annotation.DubboReference;

import org.springframework.cloud.gateway.filter.ratelimit.KeyResolver;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;
import org.springframework.http.HttpHeaders;
import org.springframework.http.HttpStatus;
import org.springframework.http.server.reactive.ServerHttpRequest;
import org.springframework.http.server.reactive.ServerHttpResponse;
import reactor.core.publisher.Mono;

import java.util.Objects;
import java.util.Optional;

/**
 * @author: 崔老爷
 * Date: 2024/10/14 8:15
 * @Description:
 */

@Configuration
@Slf4j
public class RateLimiterConfig {
    @DubboReference
    private InnerUserService innerUserService;

    private final static String RATE_LIMIT="rate_limit:";

    @Bean
    public KeyResolver userAndIpKeyResolver() {
        return exchange -> {
            log.info("-----------------RateLimiterConfig-----------------");
            ServerHttpRequest request = exchange.getRequest();
            ServerHttpResponse response = exchange.getResponse();
            HttpHeaders headers = request.getHeaders();
            String body = headers.getFirst("body");
            String accessKey = headers.getFirst("accessKey");
            String nonce = headers.getFirst("nonce");
            String timestamp = headers.getFirst("timestamp");
            String sign = headers.getFirst("sign");
            String method = request.getMethodValue();
            log.info("请求唯一标识：" + request.getId());
            log.info("请求路径：" + request.getPath());
            log.info("请求方法：" + method);
            log.info("请求参数：" + request.getQueryParams());
            log.info("请求体：" + request.getHeaders().getFirst("body"));
            log.info("请求头：" + request.getHeaders());
            log.info("请求来源地址：" + request.getLocalAddress());

//            if (Long.parseLong(Objects.requireNonNull(nonce)) > 10000L) {
//                return Mono.error(new IllegalArgumentException("参数不正确"));
//            }
//            // 时间和当前时间不能超过 5 分钟
//            long currentTime = System.currentTimeMillis() / 1000;
//            final long FIVE_MINUTES = 60 * 5L;
//            if ((currentTime - Long.parseLong(timestamp)) >= FIVE_MINUTES) {
//                return Mono.error(new IllegalArgumentException("参数不正确"));
//            }

            User invokeUser = null;
            try {
                invokeUser = innerUserService.getInvokeUser(accessKey);
            } catch (Exception e) {
                log.error("getInvokeUser error", e);
            }
            if (invokeUser == null) {
                response.setStatusCode(HttpStatus.FORBIDDEN);
                return Mono.error(new IllegalArgumentException("参数不正确"));
            }
//
//            String secretKey = invokeUser.getSecretKey();
//            String serverSign = SignUtils.genSign(body, secretKey);
//            if (sign == null || !sign.equals(serverSign)) {
//                return Mono.error(new IllegalArgumentException("参数不正确"));
//            }
            return Mono.just(RATE_LIMIT+invokeUser.getAccessKey());
        };
    }

    public Mono<Void> handleNoAuth(ServerHttpResponse response) {
        response.setStatusCode(HttpStatus.FORBIDDEN);
        return response.setComplete();
    }

    /**
     * X-User-Id 是前端传递的用户标识符（比如用户的 ID）。你可以根据实际的请求头字段来调整代码。
     * 如果用户没有传递 X-User-Id，则默认为 "anonymous"，即对匿名用户进行限流。s
     *
     * @return
     */
//    @Bean
    public KeyResolver userKeyResolver() {
        return exchange -> {
            // 根据请求头中的 "X-User-Id" 来识别用户
            String userId = exchange.getRequest().getHeaders().getFirst("X-User-Id");
            return Mono.just(Optional.ofNullable(userId).orElse("anonymous"));
        };
    }

    /**
     * 基于 IP 地址的限流
     * 基于用户身份认证后的 Token。
     * 基于请求的 IP 地址（适用于匿名用户）。
     * 你可以根据实际业务需求定义更多维度的 KeyResolver。
     *
     * @return
     */
//    @Bean
    public KeyResolver ipKeyResolver() {
        return exchange -> Mono.just(exchange.getRequest().getRemoteAddress().getHostName());
    }
}
