# 过滤器执行顺序和扣款逻辑测试指南

## 📋 修改内容

### 1. 调整了 ApiGlobalFilter 的执行顺序
- **修改位置**: `ApiGlobalFilter.java` 的 `getOrder()` 方法
- **原值**: `-20` (优先级很高，在限流之前执行)
- **新值**: `0` (在限流之后执行)

### 2. 简化了 KeyResolver 逻辑
- **修改位置**: `RateLimiterConfig.java` 的 `userAndIpKeyResolver()` 方法
- **原逻辑**: 在限流阶段就进行用户验证、签名校验等复杂操作
- **新逻辑**: 只返回限流标识符（accessKey 或 IP），所有业务验证都在 ApiGlobalFilter 中处理

## 🔄 新的执行流程

```
请求到达
  ↓
限流过滤器 (Order: -1)
  ├─ 调用 KeyResolver 获取限流 key (只返回 accessKey)
  ├─ 执行令牌桶限流逻辑
  ├─ 通过 → 继续执行
  └─ 不通过 → 返回 429 (请求次数过多)
  ↓
ApiGlobalFilter (Order: 0)
  ├─ 用户鉴权（验证 ak、sk）
  ├─ Nonce 防重放攻击校验
  ├─ 时间戳校验
  ├─ 签名校验
  ├─ 接口是否存在校验
  ├─ 用户调用次数检查
  ├─ 调用 handleResponse 设置响应装饰器
  └─ 通过 → 继续执行
  ↓
转发到后端服务
  ↓
后端服务处理并返回响应
  ↓
响应回到网关
  ↓
触发 handleResponse 中的装饰器逻辑
  ├─ 读取响应内容
  ├─ 调用 innerUserInterfaceInfoService.invokeCount() 扣款
  └─ 记录接口调用日志
  ↓
返回响应给客户端
```

## ✅ 预期效果

### 场景1: 未触发限流
- ✅ 请求通过限流检查
- ✅ 进入 ApiGlobalFilter 进行业务验证
- ✅ 转发到后端服务
- ✅ 响应返回时执行扣款逻辑
- ✅ 接口调用次数 -1

### 场景2: 触发限流
- ❌ 请求被限流拦截
- ❌ 直接返回 429 错误
- ❌ 不会执行 ApiGlobalFilter
- ❌ 不会扣款（因为请求根本没有到达后端）

### 场景3: 通过限流但业务验证失败
- ✅ 请求通过限流检查
- ❌ 在 ApiGlobalFilter 中验证失败（用户不存在、签名错误、次数不足等）
- ❌ 返回 403 或其他错误
- ❌ 不会扣款（因为验证失败，没有实际调用后端）

## 🧪 测试步骤

### 1. 清理 Redis 数据
```bash
redis-cli -h 192.168.140.128 -p 6379
> DEL api:rate_limit:config:1
> KEYS request_rate_limiter.*
> DEL request_rate_limiter.api_route_1.*
```

### 2. 设置测试限流配置
在测试代码中：
```java
// 设置严格的限流：1 QPS，桶容量 3
setupTestRateLimitConfig(1, 3);
```

### 3. 发送并发请求测试
```java
@Test
void testRateLimitWithInvokeCount() {
    // 设置限流：每秒 2 个令牌，桶容量 5
    setupTestRateLimitConfig(2, 5);
    
    // 快速发送 10 个请求
    int totalRequests = 10;
    AtomicInteger successCount = new AtomicInteger(0);
    AtomicInteger rateLimitedCount = new AtomicInteger(0);
    
    for (int i = 0; i < totalRequests; i++) {
        try {
            String body = apiClient.request(...);
            Map<String, Object> json = gson.fromJson(body, Map.class);
            
            if ("200".equals(String.valueOf(json.get("code")))) {
                successCount.incrementAndGet();
                log.info("请求 {} 成功，应该已扣款", i + 1);
            } else {
                rateLimitedCount.incrementAndGet();
                log.warn("请求 {} 被限流或失败", i + 1);
            }
        } catch (Exception e) {
            rateLimitedCount.incrementAndGet();
        }
    }
    
    log.info("成功请求: {}, 被限流/失败: {}", successCount.get(), rateLimitedCount.get());
    
    // 验证：应该有约 5 个成功（桶容量），其他被限流
    assertTrue(successCount.get() <= 6, "成功请求数应该接近桶容量");
    assertTrue(rateLimitedCount.get() >= 4, "应该有请求被限流");
    
    // ✅ 关键验证：检查数据库中的调用次数是否减少
    // 调用次数应该减少 successCount 次
}
```

### 4. 查看日志验证
重启网关后，查看日志应该看到：

```
# 1. 限流日志（限流过滤器）
限流标识: 276518e05177f03266cc3bab653c980d
动态读取限流配置: interfaceId=1, replenishRate=2, burstCapacity=5

# 2. 业务逻辑日志（ApiGlobalFilter）
-----------------ApiGlobalFilter-----------------
请求唯一标识：xxx
请求路径：/api/name/user
请求方法：POST

# 3. 扣款日志
调用扣款成功, interfaceId:1, userId:xxx, requestId=xxx

# 4. 限流触发日志（如果被限流）
触发动态限流: routeId=api_route_1, id=xxx, limit=2 QPS
已限流: api_route_1
```

## 🔍 调试技巧

### 1. 添加日志查看执行顺序
在 `ApiGlobalFilter.filter()` 方法开头添加：
```java
log.info("========== ApiGlobalFilter 开始执行 ==========");
```

在 `DynamicRedisRateLimiter.isAllowed()` 方法中添加：
```java
log.info("========== 限流检查开始 ==========");
```

### 2. 检查扣款是否执行
在 `handleResponse` 的响应装饰器中添加：
```java
log.info("========== 响应装饰器触发，准备扣款 ==========");
```

### 3. 使用断点调试
在以下位置设置断点：
- `ApiGlobalFilter.filter()` 第 103 行
- `ApiGlobalFilter.handleResponse()` 第 258 行
- `handleResponse` 中的 `invokeCount` 调用处（第 288 行）

## 📊 预期数据库变化

假设用户初始调用次数为 100：

| 场景 | 发送请求数 | 通过限流数 | 扣款成功数 | 剩余次数 |
|-----|----------|-----------|-----------|---------|
| 限流配置: 2 QPS, 桶容量 5 | 10 | ~5 | ~5 | ~95 |
| 限流配置: 1 QPS, 桶容量 3 | 10 | ~3 | ~3 | ~97 |

## ⚠️ 常见问题

### Q1: 通过限流但仍然没有扣款？
**可能原因**:
1. ApiGlobalFilter 中的其他验证失败（用户不存在、签名错误等）
2. 后端服务返回非 200 状态码
3. Dubbo 调用 `invokeCount` 方法失败

**解决方法**:
- 检查日志中是否有 "调用扣款成功" 的信息
- 检查是否有异常日志
- 确认后端服务是否正常返回

### Q2: 限流没有生效？
**可能原因**:
1. Redis 中的限流配置不存在或值不对
2. Lua 脚本执行失败

**解决方法**:
```bash
# 检查 Redis 中的配置
redis-cli -h 192.168.140.128 -p 6379
> HGETALL api:rate_limit:config:1
# 应该看到：
# replenishRate: "2"
# burstCapacity: "5"
```

### Q3: 所有请求都被限流？
**可能原因**:
1. 限流配置的值太小
2. 多个测试同时运行，共享同一个限流 key

**解决方法**:
- 调高限流配置的值
- 每次测试前清理 Redis 数据
- 使用不同的 accessKey 进行测试

## 🎯 成功标准

修改成功的标志：
- ✅ 限流功能正常工作（能够触发 429 错误）
- ✅ 通过限流的请求能够正常到达后端服务
- ✅ 通过限流的请求能够正常扣款
- ✅ 日志中能看到完整的执行流程
- ✅ 数据库中的调用次数正确减少


