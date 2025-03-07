package com.api.apiclientsdk.client;

import cn.hutool.core.util.CharsetUtil;
import cn.hutool.core.util.RandomUtil;
import cn.hutool.core.util.StrUtil;
import cn.hutool.core.util.URLUtil;
import cn.hutool.http.HttpRequest;
import cn.hutool.http.HttpResponse;
import cn.hutool.json.JSONUtil;
import com.api.apiclientsdk.model.enums.APIConstant;
import java.util.HashMap;
import java.util.Map;
import static com.api.apiclientsdk.utils.SignUtils.genSign;


/**
 * 调用第三方接口的客户端
 *
 * @author <a href="https://github.com/liyupi">程序员鱼皮</a>
 * @from <a href="https://yupi.icu">编程导航知识星球</a>
 */
public class ApiClient {


    public String request(String url, String method, String params, String accessKey, String secretKey) {
        // 参数检查
        validateParams(url, method, params, accessKey, secretKey);

        // 请求参数处理
        String body = URLUtil.decode(params.trim(), CharsetUtil.CHARSET_UTF_8);
        Map<String, Object> paramMap = JSONUtil.toBean(body, Map.class);

        // 构建请求头
        Map<String, String> headers = createHeaderMap(params, accessKey, secretKey);

        // 执行请求
        return executeRequest(url, method, paramMap, body, headers);
    }
    // 执行 HTTP 请求
    private String executeRequest(String url, String method, Map<String, Object> paramMap, String body, Map<String, String> headers) {
        HttpResponse response;
        try {
//            logger.info("发送请求: url={}, method={}, params={}", url, method, paramMap);
            if (APIConstant.GET.getValue().equalsIgnoreCase(method)) {
                response = HttpRequest.get(url)
                        .addHeaders(headers)
                        .form(paramMap)
                        .execute();
            } else if (APIConstant.POST.getValue().equalsIgnoreCase(method)) {
                response = HttpRequest.post(url)
                        .addHeaders(headers)
                        .body(body)
                        .execute();
            } else {
                throw new IllegalArgumentException("不支持的请求方法: " + method);
            }
//            logger.info("请求响应: status={}, body={}", response.getStatus(), response.body());
            return response.body();
        } catch (Exception e) {
//            logger.error("请求失败: {}", e.getMessage());
            throw new RuntimeException("请求失败: " + e.getMessage(), e);
        }
    }

    // 构建请求头
    private Map<String, String> createHeaderMap(String params, String accessKey, String secretKey) {
        Map<String, String> headers = new HashMap<>();
        headers.put("accessKey", accessKey);
        headers.put("nonce", RandomUtil.randomNumbers(4));
        headers.put("body", params);
        headers.put("timestamp", String.valueOf(System.currentTimeMillis() / 1000));
        headers.put("sign", genSign(params, secretKey));
        return headers;
    }
    // 校验参数
    private void validateParams(String url, String method, String params, String accessKey, String secretKey) {
        if (StrUtil.isBlank(url) || StrUtil.isBlank(method) || StrUtil.isBlank(params)
                || StrUtil.isBlank(accessKey) || StrUtil.isBlank(secretKey)) {
            throw new RuntimeException("参数不能为空");
        }
    }


//    @Deprecated
//    public String request(String url, String method, String params, String accessKey, String secretKey) {
//        if (StrUtil.isBlank(url) || StrUtil.isBlank(method) || StrUtil.isBlank(params) || StrUtil.isBlank(accessKey)
//                || StrUtil.isBlank(secretKey)) {
//            throw new RuntimeException("参数不能为空");
//        }
//
//        String body = URLUtil.decode(params.trim(), CharsetUtil.CHARSET_UTF_8);
//        String result = "";
//        if (APIConstant.GET.getValue().equals(method)) {
//             Map<String,Object> bean = JSONUtil.toBean(body, Map.class);
//            try (HttpResponse response = HttpRequest.get(url + "?" + body)
//                    .form(bean)
//                    .addHeaders(createHeaderMap(params, accessKey, secretKey))
//                    .execute()) {
//                result = response.body();
//            }
//        } else if (APIConstant.POST.getValue().equals(method)) {
//            try (HttpResponse response = HttpRequest.post(url)
//                    .addHeaders(createHeaderMap(params, accessKey, secretKey))
//                    .form(body)
//                    .body(body)
//                    .execute()) {
//                result = response.body();
//            }
//        }
//        return result;
//
//    }



}
