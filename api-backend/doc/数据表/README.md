# API接口开放平台 - 数据表文档

## 📋 文档概述

本目录包含API接口开放平台的**数据库设计文档**，包括表关系类图、表结构说明、索引设计、优化建议等。

---

## 📁 文件清单

### 完整数据库设计

| 文件名 | 类型 | 说明 |
|--------|------|------|
| **数据库表关系类图.puml** | PlantUML | ER图（11张表的关系类图） |
| **数据库设计说明.md** | Markdown | 详细的表结构和设计说明 |
| **README.md** | Markdown | 本文档，数据表目录说明 |

### 单表结构设计

| 文件名 | 类型 | 说明 |
|--------|------|------|
| **user表结构设计.md** | Markdown | user表详细设计文档 |
| **user表结构图.puml** | PlantUML | user表结构可视化图表 |
| **表结构图说明.md** | Markdown | 表结构图使用说明 |

---

## 📊 数据库概览

### 数据库信息

| 项目 | 说明 |
|------|------|
| **数据库名称** | api_platform |
| **字符集** | utf8mb4 |
| **排序规则** | utf8mb4_unicode_ci |
| **存储引擎** | InnoDB |
| **数据库版本** | MySQL 8.0+ |

### 表统计

| 表类型 | 数量 | 表名 |
|--------|------|------|
| **核心表** | 2个 | user, interface_info |
| **关系表** | 1个 | user_interface_info |
| **日志表** | 2个 | interface_info_log, gateway_access_log |
| **统计表** | 1个 | interface_traffic_metrics |
| **预测表** | 1个 | interface_traffic_forecast |
| **调度表** | 1个 | resource_schedule_suggestion |
| **审计表** | 1个 | operation_log |
| **总计** | **9个表** | - |

---

## 📋 单表结构设计说明

### user表（用户表）

**文件位置：** `doc/数据表/user表结构设计.md`

**表结构：**

| 序号 | 字段名 | 数据类型 | 长度 | 允许空值 | 主键 | 含义 |
|------|--------|----------|------|----------|------|------|
| 1 | id | int | - | N | Y | Id |
| 2 | username | varchar | 100 | N | N | 用户名 |
| 3 | password | varchar | 255 | N | N | 用户密码 |
| 4 | face_token | varchar | 100 | Y | N | 人脸信息 |
| 5 | phone | varchar | 15 | Y | N | 手机号码 |
| 6 | email | varchar | 255 | Y | N | 邮箱 |

**核心特性：**
- ✅ 支持用户名密码登录
- ✅ 支持人脸识别登录（face_token）
- ✅ 支持手机号/邮箱找回密码
- ✅ 密码BCrypt加密存储
- ✅ 用户名唯一性约束

**查看方式：**
- 详细文档：查看 `user表结构设计.md`
- 可视化图表：查看 `user表结构图.puml`（使用PlantUML渲染）
- 使用说明：查看 `表结构图说明.md`

---

## 🗂️ 表分类说明

### 1️⃣ 核心业务表（2个）

#### user（用户表）
- **主键：** id
- **唯一键：** username, accessKey
- **外键：** 无
- **说明：** 存储用户基本信息、登录凭证、API密钥

**核心字段：**
```
id, username, password, 
accessKey, secretKey,
email, phone, role
```

#### interface_info（接口信息表）
- **主键：** id
- **外键：** userId → user.id
- **说明：** 存储接口元数据信息

**核心字段：**
```
id, name, url, method, 
status, userId,
requestParams, responseHeader
```

---

### 2️⃣ 关系表（1个）

#### user_interface_info（用户接口关系表）
- **主键：** id
- **唯一键：** (userId, interfaceInfoId)
- **外键：** userId → user.id, interfaceInfoId → interface_info.id
- **说明：** 记录用户调用接口的次数统计

**核心字段：**
```
id, userId, interfaceInfoId,
totalNum（总调用次数）,
leftNum（剩余调用次数）
```

---

### 3️⃣ 日志表（2个）

#### interface_info_log（接口调用日志表）
- **主键：** id
- **外键：** user_id → user.id, interface_info_id → interface_info.id
- **说明：** 记录每次接口调用的简要日志

**核心字段：**
```
id, interface_info_id, user_id,
code（响应状态码）,
message（响应消息）
```

**数据量：** 日增10万+，建议按月分表

#### gateway_access_log（网关访问日志表）
- **主键：** id
- **唯一键：** requestId
- **外键：** userId → user.id, interfaceInfoId → interface_info.id
- **说明：** 记录网关层所有请求的详细信息

**核心字段：**
```
requestId（请求唯一标识）,
userId, interfaceInfoId,
ip, ua（User-Agent）,
latencyMs（响应时间）,
code, success
```

**用途：**
- 风控分析（IP、UA、请求特征）
- 性能监控（latencyMs）
- 异常排查

---

### 4️⃣ 统计表（1个）

#### interface_traffic_metrics（流量统计表）
- **主键：** id
- **唯一键：** (interfaceInfoId, date, hour)
- **外键：** interfaceInfoId → interface_info.id
- **说明：** 按天/小时聚合的接口流量统计数据

**核心字段：**
```
interfaceInfoId, date, hour,
requestCount（请求总数）,
successCount, failCount,
avgLatency, p95Latency, p99Latency
```

**聚合粒度：**
- 小时级：hour字段有值（0-23）
- 天级：hour字段为NULL

**用途：** 流量预测的历史数据源

---

### 5️⃣ 预测表（1个）

#### interface_traffic_forecast（流量预测表）
- **主键：** id
- **外键：** interfaceInfoId → interface_info.id
- **说明：** 存储接口流量预测结果

**核心字段：**
```
interfaceInfoId, forecastTime,
predictedValue（预测值）,
confidenceLower, confidenceUpper（95%置信区间）,
model（prophet/lstm/arima/ensemble）,
accuracy（预测准确率）
```

**预测范围：** 未来24小时

---

### 6️⃣ 调度表（1个）

#### resource_schedule_suggestion（资源调度建议表）
- **主键：** id
- **外键：** interfaceInfoId → interface_info.id
- **说明：** 基于流量预测生成的资源调度建议

**核心字段：**
```
interfaceInfoId,
currentInstances（当前实例数）,
suggestedInstances（建议实例数）,
predictedQPS, confidence,
action（scale_up/scale_down/no_change）,
applied（是否已应用）
```

**计算公式：**
```
所需实例数 = ceil(预测QPS / 单实例QPS × 1.2)
```

---

### 7️⃣ 审计表（1个）

#### operation_log（操作日志表）
- **主键：** id
- **外键：** userId → user.id
- **说明：** 记录管理员操作审计日志

**核心字段：**
```
userId, operation,
interfaceId, ipAddress
```

**审计范围：**
- 接口上线/下线
- 用户管理操作
- 权限变更

---

## 🔗 表关系图解

### 核心关系

```
User (1:N)
├─ InterfaceInfo (创建的接口)
├─ UserInterfaceInfo (调用关系)
├─ InterfaceInfoLog (调用日志)
├─ GatewayAccessLog (网关日志)
└─ OperationLog (操作日志)

InterfaceInfo (1:N)
├─ UserInterfaceInfo (被哪些用户调用)
├─ InterfaceInfoLog (调用日志)
├─ GatewayAccessLog (网关日志)
├─ InterfaceTrafficMetrics (流量统计)
├─ InterfaceTrafficForecast (流量预测)
└─ ResourceScheduleSuggestion (调度建议)
```

### 数据流转

```
用户调用接口
    ↓
gateway_access_log（网关日志）
    ↓
interface_info_log（接口日志）
    ↓
user_interface_info（次数扣减）
    ↓
定时聚合
    ↓
interface_traffic_metrics（流量统计）
    ↓
Python预测服务
    ↓
interface_traffic_forecast（流量预测）
    ↓
resource_schedule_suggestion（调度建议）
```

---

## 📈 性能优化

### 索引设计原则

**已优化索引：**
- ✅ 主键索引（所有表）
- ✅ 唯一索引（username, accessKey等）
- ✅ 外键索引（所有外键字段）
- ✅ 常用查询索引（status, date, createTime等）
- ✅ 联合索引（组合查询场景）

**索引示例：**
```sql
-- user表
PRIMARY KEY (id)
UNIQUE KEY uk_username (username)
UNIQUE KEY uk_accessKey (accessKey)

-- interface_info表
PRIMARY KEY (id)
KEY idx_userId (userId)
KEY idx_status (status)
KEY idx_url_method (url, method)

-- user_interface_info表
PRIMARY KEY (id)
UNIQUE KEY uk_user_interface (userId, interfaceInfoId)

-- gateway_access_log表
PRIMARY KEY (id)
UNIQUE KEY uk_requestId (requestId)
KEY idx_userId (userId)
KEY idx_ip (ip)
KEY idx_createdAt (createdAt)
```

---

### 分表策略

**需要分表的表：**

| 表名 | 分表策略 | 原因 |
|------|---------|------|
| interface_info_log | 按月分表 | 日增10万+ |
| gateway_access_log | 按月分表 | 日增10万+ |
| interface_traffic_metrics | 按年分表 | 历史数据归档 |

**分表命名规则：**
```
interface_info_log_202501
interface_info_log_202502
```

---

### 读写分离

| 操作类型 | 数据库 | 说明 |
|---------|--------|------|
| **写操作** | Master（主库） | INSERT/UPDATE/DELETE |
| **读操作** | Slave（从库） | SELECT查询 |
| **统计查询** | Slave（从库） | 复杂聚合查询 |

---

### 缓存策略

**Redis缓存Key设计：**

| 缓存Key | TTL | 说明 |
|---------|-----|------|
| user:{id} | 30分钟 | 用户信息 |
| interface:{id} | 10分钟 | 接口信息 |
| interface:list | 10分钟 | 接口列表 |
| interface:top | 10分钟 | TOP排行 |
| forecast:{interfaceId}:{days} | 1小时 | 预测结果 |

---

### 数据清理

**数据保留策略：**

| 表名 | 保留时间 | 清理方式 |
|------|---------|---------|
| interface_info_log | 3个月 | 定时任务删除 |
| gateway_access_log | 3个月 | 定时任务删除 |
| interface_traffic_metrics | 1年 | 归档到历史表 |
| interface_traffic_forecast | 1个月 | 定时任务删除 |
| operation_log | 1年 | 归档到历史表 |

---

## 🔒 数据安全

### 敏感数据加密

| 字段 | 加密方式 | 说明 |
|------|---------|------|
| password | BCrypt | 密码单向加密 |
| secretKey | AES-256 | 对称加密存储 |

### 软删除

所有核心表使用软删除（isDelete字段），不进行物理删除。

### 数据备份

- **全量备份：** 每天凌晨3点
- **增量备份：** 每小时
- **备份保留：** 7天

---

## 📖 如何查看ER图

### 方法1：在线PlantUML编辑器

1. 访问：http://www.plantuml.com/plantuml/uml/
2. 复制 `数据库表关系类图.puml` 文件内容
3. 粘贴到编辑器
4. 自动生成ER图

### 方法2：VS Code插件（推荐）

1. 安装插件：`PlantUML`
2. 打开 `数据库表关系类图.puml` 文件
3. 按 `Alt + D` 实时预览
4. 按 `Ctrl + Shift + E` 导出PNG

### 方法3：本地PlantUML工具

```bash
java -jar plantuml.jar 数据库表关系类图.puml
```

---

## 🔗 相关文档

| 文档 | 位置 | 说明 |
|------|------|------|
| **数据库设计说明** | 数据库设计说明.md | 详细的表结构说明 |
| **数据库脚本** | ../sql/ | SQL建表脚本 |
| **系统功能架构图** | ../架构图/ | 功能模块结构 |
| **时序图** | ../时序图/ | 业务流程时序图 |
| **用例规约表** | ../用例规约表/ | 用例规约 |

---

## 💡 数据库设计亮点

### 1️⃣ 完善的日志系统

**两层日志：**
- **interface_info_log**：接口调用简要日志
- **gateway_access_log**：网关详细日志（包含风控特征）

**用途：**
- 调用统计
- 风控分析
- 性能监控
- 异常排查

---

### 2️⃣ 智能流量预测

**数据链路：**
```
gateway_access_log（原始日志）
    ↓
定时聚合
    ↓
interface_traffic_metrics（统计数据）
    ↓
Python预测服务
    ↓
interface_traffic_forecast（预测结果）
    ↓
resource_schedule_suggestion（调度建议）
```

**预测模型：**
- Prophet（季节性）
- LSTM（非线性）
- ARIMA（平稳序列）
- Ensemble（集成）

---

### 3️⃣ 灵活的扩展性

**设计原则：**
- ✅ 软删除支持数据恢复
- ✅ 分表策略应对大数据量
- ✅ 读写分离提高性能
- ✅ 缓存策略减轻数据库压力
- ✅ 外键约束保证数据一致性

---

## 📊 数据量预估

### 生产环境预估（1年）

| 表名 | 日增量 | 月增量 | 年增量 | 存储大小 |
|------|--------|--------|--------|---------|
| user | 100 | 3000 | 36000 | 10MB |
| interface_info | 10 | 300 | 3600 | 1MB |
| user_interface_info | 200 | 6000 | 72000 | 20MB |
| interface_info_log | 10万+ | 300万+ | 3600万+ | 50GB |
| gateway_access_log | 10万+ | 300万+ | 3600万+ | 100GB |
| interface_traffic_metrics | 100 | 3000 | 36000 | 10MB |
| interface_traffic_forecast | 2400 | 72000 | 864000 | 100MB |
| operation_log | 100 | 3000 | 36000 | 10MB |

**总计：** 约150GB（含索引）

---

## 🔄 数据库变更管理

### 版本控制

**使用Flyway或Liquibase进行数据库版本管理**

**变更脚本命名：**
```
V1.0.0__init_database.sql
V1.0.1__add_traffic_forecast_table.sql
V1.0.2__add_index_on_gateway_log.sql
```

### 变更流程

```
开发环境 → 测试环境 → 预发布环境 → 生产环境
```

**每次变更：**
1. 编写变更SQL脚本
2. 在测试环境验证
3. 提交Code Review
4. 在生产环境执行
5. 验证数据一致性

---

**文档维护者：** 崔老爷  
**最后更新时间：** 2025-11-07  
**文档版本：** v1.0

