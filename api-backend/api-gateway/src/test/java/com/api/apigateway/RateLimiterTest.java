package com.api.apigateway;

import com.api.apiclientsdk.client.ApiClient;
import com.google.gson.Gson;
import com.google.gson.JsonSyntaxException;
import lombok.extern.slf4j.Slf4j;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Qualifier;
import org.springframework.boot.test.context.SpringBootTest;
import org.springframework.boot.test.web.server.LocalServerPort;

import org.springframework.data.redis.core.ReactiveRedisTemplate;
import org.springframework.data.redis.core.RedisTemplate;
import org.springframework.http.HttpStatus;
import org.springframework.test.web.reactive.server.WebTestClient;


import java.util.HashMap;
import java.util.Map;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.atomic.AtomicInteger;

import static org.junit.jupiter.api.Assertions.*;

/**
 * 动态限流测试类
 * 
 * 测试场景：
 * 1. 单用户触发限流
 * 2. 多用户并发测试
 * 3. 配置动态更新测试
 * 4. 降级场景测试
 * 
 * @author cui
 */
@Slf4j
@SpringBootTest(webEnvironment = SpringBootTest.WebEnvironment.RANDOM_PORT)
class RateLimiterTest {

    @LocalServerPort
    private int port;

    @Autowired
    private WebTestClient webTestClient;

    @Autowired
//    @Qualifier("rateLimitRedisTemplate")
    private RedisTemplate<String, Object> redisTemplate;
    @Autowired
    private ReactiveRedisTemplate<String, Object> rateLimitRedisTemplate;

    private String baseUrl;
    private static final String TEST_ACCESS_KEY = "276518e05177f03266cc3bab653c980d";
    private static final String TEST_SECRET_KEY = "94a63d4e74a8585c34f74141aa0a90b3";
    private static final String TEST_INTERFACE_ID = "1";

    private ApiClient apiClient;
    @BeforeEach
    void setUp() {

        apiClient=new ApiClient();
        baseUrl = "http://localhost:" + port;
        
        // 清理 Redis 测试数据
        cleanupRedisData();
        
        // 设置测试用的限流配置（低阈值，易于触发）
        setupTestRateLimitConfig(5, 5);  // 5 QPS, 10 容量
    }

    @Test
    void  testRedis(){
        log.info("redis {}",redisTemplate.opsForHash().entries("api:rate_limit:config:1"));
        rateLimitRedisTemplate.opsForHash().entries("api:rate_limit:config:1")
                .subscribe(
                        map -> {
                            int replenishRate = getIntValue(map, "replenishRate", 10);
                            int burstCapacity = getIntValue(map, "burstCapacity", 10);
                            // map 就是 Hash 中所有的 field -> value
                            log.info("Field: " + map.getKey() + ", Value: " + map.getValue());
//                            log.info("replenishRate " + replenishRate);
//                            log.info("burstCapacity " + burstCapacity);
                        },
                        error -> {
                            log.info("Error fetching hash: " + error.getMessage());
                        }
                );

    }
    private int getIntValue(Map.Entry<Object, Object> map, String key, int defaultValue) {
         Object value = map.getValue();
        if (value instanceof Number) {
            return ((Number) value).intValue();
        }
        if (value instanceof String) {
            try {
                return Integer.parseInt((String) value);
            } catch (NumberFormatException e) {
                return defaultValue;
            }
        }
        return -1;
    }

    /**
     * 测试 1: 单用户连续请求触发限流
     */
    @Test
    void testSingleUserRateLimit() {
        log.info("========== 测试 1: 单用户触发限流 ==========");
        
        int totalRequests = 40;
        int allowedRequests = 10; // 桶容量

        AtomicInteger successCount = new AtomicInteger(0);
        AtomicInteger rateLimitedCount = new AtomicInteger(0);

        Map<String,Object> params=new HashMap<>();
        params.put("name","123");
        params.put("id","1");
        Gson gson=new Gson();

        // 快速发送 20 个请求
        for (int i = 0; i < totalRequests; i++) {
            int i_=i;
            try {
                String body = apiClient.request(
                        baseUrl + "/api/name/user",
                        "POST",
                        gson.toJson(params),
                        TEST_ACCESS_KEY,
                        TEST_SECRET_KEY
                );
                log.info("请求 {}",body);

                try {
                    Map json = gson.fromJson(body, Map.class);
                    rateLimitedCount.incrementAndGet();
                    log.warn("请求 {} 被限流 (429)", i_ + 1);
                }catch (Exception e){
                    successCount.incrementAndGet();
                    log.info("请求 {} 成功", i_ + 1);
                }

                log.info("请求 {}",body);
            } catch (Exception e) {
                log.error("请求失败", e);
            }
        }
        
        log.info("成功请求: {}, 被限流: {}", successCount.get(), rateLimitedCount.get());
        
        // 验证：应该有部分请求被限流
        assertTrue(rateLimitedCount.get() > 0, "应该有请求被限流");
        assertTrue(successCount.get() <= allowedRequests + 1, "成功请求数应该接近桶容量");


    }

    /**
     * 测试 2: 令牌补充机制
     */
    @Test
    void testTokenReplenishment() throws InterruptedException {
        log.info("========== 测试 2: 令牌补充机制 ==========");
        
        // 第一波：耗尽令牌
        for (int i = 0; i < 10; i++) {
            webTestClient.get()
                .uri("/api/name/get?name=test")
                .header("accessKey", TEST_ACCESS_KEY)
                .exchange()
                .expectStatus()
                .isOk();
        }
        
        // 尝试再发一个请求，应该被限流
        webTestClient.get()
            .uri("/api/name/get?name=test")
            .header("accessKey", TEST_ACCESS_KEY)
            .exchange()
            .expectStatus()
            .isEqualTo(HttpStatus.TOO_MANY_REQUESTS);
        
        log.info("令牌已耗尽，等待 1 秒补充令牌...");
        
        // 等待 1 秒，应该补充 5 个令牌（replenishRate = 5）
        Thread.sleep(1000);
        
        // 第二波：应该可以发送 5 个请求
        int successCount = 0;
        for (int i = 0; i < 7; i++) {
            int i_=i;
            try {
                webTestClient.get()
                    .uri("/api/name/get?name=test")
                    .header("accessKey", TEST_ACCESS_KEY)
                    .exchange()
                    .expectStatus()
                    .value(status -> {
                        if (status == HttpStatus.OK.value()) {
                            log.info("补充后请求 {} 成功", i_ + 1);
                        }
                    });
                successCount++;
            } catch (AssertionError e) {
                log.warn("补充后请求 {} 被限流", i + 1);
                break;
            }
        }
        
        log.info("1秒后成功请求: {}", successCount);
        assertTrue(successCount >= 4 && successCount <= 6, 
            "1秒后应该补充约5个令牌");
    }

    /**
     * 测试 3: 多用户独立限流
     */
    @Test
    void testMultipleUsersIndependentRateLimit() {
        log.info("========== 测试 3: 多用户独立限流 ==========");
        
        String user1 = "user_001";
        String user2 = "user_002";
        
        // 用户1 耗尽令牌
        for (int i = 0; i < 10; i++) {
            webTestClient.get()
                .uri("/api/name/get?name=test")
                .header("accessKey", user1)
                .exchange()
                .expectStatus()
                .isOk();
        }
        
        // 用户1 被限流
        webTestClient.get()
            .uri("/api/name/get?name=test")
            .header("accessKey", user1)
            .exchange()
            .expectStatus()
            .isEqualTo(HttpStatus.TOO_MANY_REQUESTS);
        
        log.info("用户1 已被限流");
        
        // 用户2 应该仍可正常访问（独立令牌桶）
        webTestClient.get()
            .uri("/api/name/get?name=test")
            .header("accessKey", user2)
            .exchange()
            .expectStatus()
            .isOk();
        
        log.info("用户2 不受影响，访问成功 ✅");
    }

    /**
     * 测试 4: 动态配置更新
     */
    @Test
    void testDynamicConfigUpdate() throws InterruptedException {
        log.info("========== 测试 4: 动态配置更新 ==========");
        
        // 初始配置：5 QPS
        setupTestRateLimitConfig(5, 10);
        
        // 发送 10 个请求，耗尽令牌
        for (int i = 0; i < 10; i++) {
            webTestClient.get()
                .uri("/api/name/get?name=test")
                .header("accessKey", TEST_ACCESS_KEY)
                .exchange()
                .expectStatus()
                .isOk();
        }
        
        // 应该被限流
        webTestClient.get()
            .uri("/api/name/get?name=test")
            .header("accessKey", TEST_ACCESS_KEY)
            .exchange()
            .expectStatus()
            .isEqualTo(HttpStatus.TOO_MANY_REQUESTS);
        
        log.info("初始配置下被限流");
        
        // 动态更新配置：提高到 100 QPS
        setupTestRateLimitConfig(100, 200);
        
        // 清空限流状态
        String limitKey = "request_rate_limiter.api_route_" + TEST_INTERFACE_ID 
            + ".rate_limit:" + TEST_ACCESS_KEY;
        redisTemplate.delete(limitKey);
        redisTemplate.delete(limitKey + ".timestamp");
        
        log.info("配置已更新为 100 QPS，清空限流状态");
        
        // 应该可以正常访问
        webTestClient.get()
            .uri("/api/name/get?name=test")
            .header("accessKey", TEST_ACCESS_KEY)
            .exchange()
            .expectStatus()
            .isOk();
        
        log.info("更新配置后访问成功 ✅");
    }

    /**
     * 测试 5: 并发压力测试
     */
    @Test
    void testConcurrentRequests() throws InterruptedException {
        log.info("========== 测试 5: 并发压力测试 ==========");
        
        int concurrentUsers = 10;
        int requestsPerUser = 5;
        
        CountDownLatch latch = new CountDownLatch(concurrentUsers);
        AtomicInteger totalSuccess = new AtomicInteger(0);
        AtomicInteger totalRateLimited = new AtomicInteger(0);
        
        // 模拟 10 个用户同时发送请求
        for (int userId = 0; userId < concurrentUsers; userId++) {
            final String accessKey = "concurrent_user_" + userId;
            
            new Thread(() -> {
                try {
                    for (int i = 0; i < requestsPerUser; i++) {
                        try {
                            webTestClient.get()
                                .uri("/api/name/get?name=test")
                                .header("accessKey", accessKey)
                                .exchange()
                                .expectStatus()
                                .value(status -> {
                                    if (status == HttpStatus.OK.value()) {
                                        totalSuccess.incrementAndGet();
                                    } else if (status == HttpStatus.TOO_MANY_REQUESTS.value()) {
                                        totalRateLimited.incrementAndGet();
                                    }
                                });
                        } catch (Exception e) {
                            // 忽略异常
                        }
                        
                        // 稍微间隔一下
                        Thread.sleep(10);
                    }
                } catch (InterruptedException e) {
                    Thread.currentThread().interrupt();
                } finally {
                    latch.countDown();
                }
            }).start();
        }
        
        // 等待所有线程完成
        latch.await();
        
        log.info("并发测试完成: 成功={}, 限流={}, 总请求={}", 
            totalSuccess.get(), totalRateLimited.get(), 
            concurrentUsers * requestsPerUser);
        
        assertTrue(totalSuccess.get() > 0, "应该有成功的请求");
    }

    /**
     * 测试 6: 响应头验证
     */
    @Test
    void testRateLimitHeaders() {
        log.info("========== 测试 6: 响应头验证 ==========");
        
        webTestClient.get()
            .uri("/api/name/get?name=test")
            .header("accessKey", TEST_ACCESS_KEY)
            .exchange()
            .expectStatus()
            .isOk()
            .expectHeader()
            .exists("X-RateLimit-Remaining")
            .expectHeader()
            .exists("X-RateLimit-Replenish-Rate")
            .expectHeader()
            .exists("X-RateLimit-Burst-Capacity")
            .expectHeader()
            .valueMatches("X-RateLimit-Replenish-Rate", "5")
            .expectHeader()
            .valueMatches("X-RateLimit-Burst-Capacity", "10");
        
        log.info("响应头验证成功 ✅");
    }

    // ==================== 辅助方法 ====================

    /**
     * 设置测试用的限流配置
     */
    private void setupTestRateLimitConfig(int replenishRate, int burstCapacity) {
        String configKey = "api:rate_limit:config:" + TEST_INTERFACE_ID;
        Map<String, Object> config = new HashMap<>();
        config.put("replenishRate", replenishRate);
        config.put("burstCapacity", burstCapacity);

        redisTemplate.opsForHash().put(configKey, "replenishRate", String.valueOf(replenishRate));
        redisTemplate.opsForHash().put(configKey, "burstCapacity", String.valueOf((int)(burstCapacity * 1.2)));
        
        log.info("设置测试配置: replenishRate={}, burstCapacity={}", 
            replenishRate, burstCapacity);
    }

    /**
     * 清理 Redis 测试数据
     */
    private void cleanupRedisData() {
        // 清理限流配置
        redisTemplate.delete("api:rate_limit:config:" + TEST_INTERFACE_ID);
        
        // 清理限流状态（可能需要通配符删除）
        String pattern = "request_rate_limiter.*";
        redisTemplate.keys(pattern).forEach(key -> redisTemplate.delete(key));
        
        log.info("清理测试数据完成");
    }


    // 测试代码示例
    @Test
    public void testRateLimitConfig() {
        // 1. 清理旧数据
        redisTemplate.delete("api:rate_limit:config:test");

        // 2. 写入字符串
        String configKey = "api:rate_limit:config:test";
        Map<String, Object> config1 = new HashMap<>();
        config1.put("replenishRate", 100);
        config1.put("burstCapacity", 100 * 1.5);  // 突发容量为50%
        redisTemplate.opsForHash().putAll(configKey,config1);


        // 3. 读取验证
        Map<Object, Object> config = rateLimitRedisTemplate.opsForHash()
                .entries("api:rate_limit:config:test")
                .collectMap(Map.Entry::getKey, Map.Entry::getValue)
                .block();

        log.info("读取配置: {}", config);
        // 期望输出: {replenishRate=100, burstCapacity=200}
    }

    @Test

    public void test(){
        Object o = redisTemplate.opsForValue().get("api:server_ip_list");
        log.info("redis {}",o);
    }
}