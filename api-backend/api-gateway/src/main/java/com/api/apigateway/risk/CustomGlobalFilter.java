package com.api.apigateway.risk;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.core.Ordered;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Component;
import org.springframework.web.server.ServerWebExchange;
import org.springframework.cloud.gateway.filter.GlobalFilter;
import org.springframework.cloud.gateway.filter.GatewayFilterChain;
import reactor.core.publisher.Mono;

import java.nio.charset.StandardCharsets;
import java.util.Enumeration;
import java.util.HashMap;
import java.util.Map;

/**
 * 全局风控过滤器（Gateway）
 * 运行逻辑：
 * - 位置：鉴权通过之后、转发下游服务之前；
 * - 动作：提取上下文 → 风控决策 → 写入审计头 / 加严头；必要时 403 拦截；
 * - 高风险但未拦截：标记 `X-Risk-NearBlock:1`，可在前端触发验证码/加强校验；
 * - 审计：把综合分/标签写到响应头（灰度/内网环境可用，线上可采日志）。
 */
@Component
public class CustomGlobalFilter implements GlobalFilter, Ordered {

    @Autowired
    private SlidingWindowStats windowStats;
    @Autowired
    private RiskService riskService;

    @Override
    public Mono<Void> filter(ServerWebExchange exchange, GatewayFilterChain chain) {
        // —— 1) 组装 RiskContext（仅示例：真实场景请从你的鉴权/网关上下文读取）——
        RiskContext ctx = new RiskContext();
        ctx.nowMillis = System.currentTimeMillis();
        ctx.ip = exchange.getRequest().getHeaders().getFirst("X-Real-IP");
        if (ctx.ip == null) ctx.ip = exchange.getRequest().getRemoteAddress()==null? null
                : exchange.getRequest().getRemoteAddress().getAddress().getHostAddress();
        ctx.ua = exchange.getRequest().getHeaders().getFirst("User-Agent");
        ctx.method = exchange.getRequest().getMethodValue();
        String rawPath = exchange.getRequest().getPath().value();
        ctx.path = FeatureExtractor.normalizePath(rawPath);
        ctx.ak = exchange.getRequest().getHeaders().getFirst("X-AK");
        String uid = exchange.getRequest().getHeaders().getFirst("X-User-Id");
        if (uid != null) try { ctx.userId = Long.valueOf(uid); } catch (Exception ignored) {}

        // 粗略参数统计（Query + 体积）
        String q = exchange.getRequest().getURI().getRawQuery();
        ctx.querySizeBytes = q==null? 0 : q.length();
        ctx.paramCount = q==null? 0 : Math.max(1, q.split("&").length);
        // Body 大小（若需要精确体尺寸，可在 ReadBodyFilter 中获取后塞到 exchange attribute）
        ctx.bodySizeBytes = 0;

        // 头部快照（可选）
        Map<String,String> hs = new HashMap<String,String>();
        exchange.getRequest().getHeaders().forEach((k,v)-> hs.put(k, v==null||v.isEmpty()? "" : v.get(0)));
        ctx.headers = hs;

        // —— 2) 时序计数打点（在风控之前，让本次也纳入滑窗统计）——
        windowStats.mark(ctx.userId, ctx.ak, ctx.ip, ctx.path);

        // —— 3) 风控决策 —— 
        RiskDecision d = riskService.decide(ctx);

        // —— 4) 审计与加严 —— 
        exchange.getResponse().getHeaders().set("X-Risk-Score", String.valueOf(d.score));
        exchange.getResponse().getHeaders().set("X-Risk-Reason", d.reason);
        if (d.nearBlock) {
            // 给前端/下游一个提示：需要二次验证/更严配额
            exchange.getResponse().getHeaders().set("X-Risk-NearBlock", "1");
        }

        // —— 5) 拦截：超过拦截阈值 —— 
        if (!d.allow){
            exchange.getResponse().setStatusCode(HttpStatus.FORBIDDEN);
            byte[] body = ("{\"code\":403,\"msg\":\"Blocked by risk control\",\"reason\":\""+d.reason+"\"}")
                    .getBytes(StandardCharsets.UTF_8);
            return exchange.getResponse().writeWith(Mono.just(exchange.getResponse()
                    .bufferFactory().wrap(body)));
        }

        // —— 6) 放行到下游（可能携带 NearBlock 头用于下游加严流程）——
        return chain.filter(exchange);
    }

    @Override
    public int getOrder() {
        // 越小越靠前，放在限流/熔断之前或之后按需调整
        return -10;
    }
}