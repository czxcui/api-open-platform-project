# API 接口开放平台 - 后端系统

## 项目简介

这是一个基于 Spring Boot 的 API 接口开放平台后端系统，提供接口管理、调用统计、用户管理等功能。该平台采用微服务架构，支持接口的动态注册、调用监控、数据分析等核心功能。

**🆕 新增特性**：集成了基于时间序列算法的智能流量预测系统，结合机器学习模型（Prophet/LSTM/ARIMA）预测接口流量趋势，并根据预测结果自动生成资源调度建议，实现智能弹性伸缩，提升系统稳定性和资源利用率。

### 主要功能

- **接口管理**：支持接口的增删改查、上线下线、动态路由配置
- **用户管理**：用户注册登录、权限管理、Session 管理
- **调用统计**：记录接口调用次数、成功率、失败率等数据
- **数据分析**：接口调用 TOP 排行、调用趋势分析
- **接口日志**：详细记录每次接口调用的请求和响应信息
- **智能推荐**：基于用户行为的接口推荐功能
- **API 网关**：统一接口入口、流量控制、熔断降级、智能路由
- **🔥 流量预测**：基于时间序列算法预测接口流量趋势（Prophet/LSTM/ARIMA）
- **🚀 智能弹性伸缩**：根据流量预测自动生成资源调度建议
- **📊 实时监控**：分钟级和小时级流量指标聚合，支持实时大屏展示

## 技术架构

### 技术栈

#### Java 后端
- **核心框架**：Spring Boot 2.7.0
- **数据访问**：MyBatis-Plus 3.5.1、MySQL
- **缓存**：Redis、Redisson 3.21.3
- **微服务**：Dubbo 3.0.9、Nacos 2.1.0
- **网关**：Spring Cloud Gateway 2021.0.5
- **搜索引擎**：Elasticsearch
- **消息队列**：RabbitMQ、Canal 1.1.0
- **接口文档**：Knife4j 3.0.3 (Swagger)
- **工具库**：Lombok、Hutool、Gson、Apache Commons Lang3
- **AI 推理**：ONNX Runtime、JPMML

#### Python 服务
- **Web框架**：Flask 2.x
- **时间序列预测**：
  - Prophet（Facebook开源，适合季节性数据）
  - LSTM（深度学习，适合复杂非线性模式）
  - ARIMA（经典统计模型，适合平稳序列）
  - Ensemble（集成多模型，提高准确度）
- **数据处理**：Pandas、NumPy、Scikit-learn
- **模型导出**：ONNX

### 项目模块

```
api-backend/
├── api-backend                    # 主后端服务（用户、接口、统计等核心功能）
├── api-gateway                    # API 网关服务（路由转发、限流、鉴权）
├── api-interface                  # 接口服务 1
├── api-interface-2                # 接口服务 2
├── api-client-sdk                 # 客户端 SDK（供第三方调用）
├── api-common                     # 公共模块（实体类、工具类等）
├── python-forecast-service/       # Python 时间序列预测服务
│   ├── app.py                     # Flask 应用入口
│   ├── models/                    # 预测模型（Prophet/LSTM/ARIMA/Ensemble）
│   ├── utils/                     # 数据处理和评估工具
│   └── requirements.txt           # Python 依赖
├── onnx/                          # ONNX 模型文件
├── sql/                           # 数据库脚本
└── doc/                           # 项目文档
```

## 快速开始

### 环境要求

#### Java 环境
- JDK 1.8+
- Maven 3.6+
- MySQL 8.0+
- Redis 6.0+
- Nacos 2.1.0+
- Elasticsearch 7.x
- RabbitMQ 3.x
- Canal 1.1.0

#### Python 环境（可选，用于流量预测功能）
- Python 3.8+
- pip 20.0+

### 安装步骤

#### 1. 克隆项目

```bash
git clone <repository-url>
cd api-backend
```

#### 2. 数据库初始化

执行 SQL 脚本创建数据库和表：

```bash
mysql -u root -p < sql/api.sql
```

#### 3. 配置文件修改

修改 `src/main/resources/application.yml` 配置：

```yaml
spring:
  datasource:
    url: jdbc:mysql://your-host:3306/yuapi
    username: your-username
    password: your-password
  redis:
    host: your-redis-host
    port: 6379
  rabbitmq:
    host: your-rabbitmq-host
    port: 5672
    username: rabbit
    password: your-password
  elasticsearch:
    uris: http://your-es-host:9200
    username: root
    password: your-password

dubbo:
  registry:
    address: nacos://your-nacos-host:8848

canal:
  host: your-canal-host
  port: 11111
```

#### 4. 启动 Nacos

```bash
# 下载并启动 Nacos
sh startup.sh -m standalone
```

#### 5. 编译项目

```bash
mvn clean install
```

#### 6. 启动 Python 预测服务（可选）

如果需要使用流量预测功能，需要先启动 Python 服务：

```bash
cd python-forecast-service

# 创建虚拟环境（推荐）
python -m venv venv
source venv/bin/activate  # Windows: venv\Scripts\activate

# 安装依赖
pip install -r requirements.txt

# 启动服务（默认端口 5000）
python app.py
```

#### 7. 启动 Java 各模块

**启动顺序：**

1. 启动主后端服务（api-backend）
2. 启动网关服务（api-gateway）
3. 启动接口服务（api-interface、api-interface-2）

```bash
# 启动主后端服务
cd api-backend
mvn spring-boot:run

# 启动网关服务
cd api-gateway
mvn spring-boot:run

# 启动接口服务
cd api-interface
mvn spring-boot:run
```

### 访问项目

- **后端服务**：http://localhost:7529/api
- **接口文档**：http://localhost:7529/api/doc.html
- **网关服务**：http://localhost:8090
- **Python预测服务**：http://localhost:5000（可选）

## 核心功能说明

### 1. 接口管理

- 支持接口的 CRUD 操作
- 接口上线/下线功能
- 动态路由配置（网关自动更新路由）
- 接口参数校验和文档生成

### 2. 用户调用统计

- 记录用户调用接口的次数
- 统计调用成功率和失败率
- 生成调用趋势图和 TOP 排行

### 3. API 网关

- **统一入口**：所有接口请求通过网关转发
- **限流保护**：基于 Redis 的分布式限流
- **熔断降级**：使用 Resilience4j 实现熔断
- **智能路由**：基于 AI 模型的智能路由选择（ONNX Runtime）
- **日志记录**：记录所有网关访问日志

### 4. 数据同步

- 使用 Canal 实现 MySQL 到 Elasticsearch 的数据同步
- 实时搜索和数据分析

### 5. 客户端 SDK

提供简单易用的客户端 SDK，方便第三方快速接入：

```java
// 示例代码
ApiClient client = new ApiClient("accessKey", "secretKey");
Response response = client.invoke("/api/name/user", params);
```

### 6. 流量预测与智能调度 🔥

#### 6.1 流量指标聚合

**定时任务**：
- **分钟级聚合**：每分钟执行一次，聚合上一分钟的流量数据
- **小时级聚合**：每小时第5分钟执行，聚合上一小时的流量数据

**聚合指标**：
- 请求量：总请求数、成功数、失败数
- 性能：平均延迟、最大延迟、P95/P99延迟（小时级）
- 流量：总请求体大小
- 用户：独立用户数、独立IP数

**数据存储**：
- MySQL：持久化存储，用于历史查询和预测
- Redis：缓存最近1小时数据，用于实时查询

#### 6.2 时间序列流量预测

**预测模型**：
- **Prophet**：Facebook开源，适合有明显季节性的数据（默认）
- **LSTM**：长短期记忆网络，适合复杂非线性模式
- **ARIMA**：经典统计模型，适合平稳时间序列
- **Ensemble**：集成多个模型，提高预测准确度

**工作流程**：
1. 定时任务（每小时第10分钟）获取活跃接口列表
2. 查询过去7天的历史流量数据
3. 调用 Python 服务进行时间序列预测
4. 预测未来24小时的流量，包含置信区间
5. 将预测结果存储到数据库

**数据要求**：
- 最少168小时（7天）的历史数据
- 数据完整性：无大量缺失值
- 数据质量：无异常突刺

#### 6.3 智能资源调度

**定时任务**：每30分钟执行一次，生成资源调度建议

**调度策略**：
```
预测QPS = 预测请求数 / 3600秒
所需实例数 = ceil(预测QPS / 单实例QPS * 1.2)
```
- 单实例处理能力：100 QPS
- 冗余系数：1.2（预留20%资源）

**自动应用**（可选）：
- 仅对高置信度（≥80%）的建议自动应用
- 支持与 Kubernetes、Docker Swarm 等编排工具集成
- 记录详细日志，支持审计和回滚

**应用场景**：
- 提前应对流量高峰，避免服务过载
- 自动缩容节省资源成本
- 实现弹性伸缩，提高系统可用性

## API 文档

启动项目后访问 Knife4j 文档：http://localhost:7529/api/doc.html

主要接口包括：

- `/interfaceInfo/*` - 接口管理相关接口
- `/user/*` - 用户管理相关接口
- `/userInterfaceInfo/*` - 用户调用统计接口
- `/analysis/*` - 数据分析接口
- `/recommend/*` - 推荐接口

## 数据库设计

### 主要表结构

#### 基础表
- `user` - 用户表
- `interface_info` - 接口信息表
- `user_interface_info` - 用户调用接口关系表
- `interface_info_log` - 接口调用日志表
- `gateway_access_log` - 网关访问日志表
- `post` - 帖子表

#### 流量分析与预测表 🆕
- `interface_traffic_metrics` - 流量指标表（分钟级）
- `interface_traffic_metrics_hourly` - 流量指标表（小时级）
- `interface_traffic_forecast` - 流量预测结果表
- `resource_schedule_recommendation` - 资源调度建议表

详细建表语句见 `sql/api.sql` 文件。

## 开发说明

### 项目结构

```
src/main/java/com/cui/project/
├── aop/                      # 切面（日志、权限等）
├── api/                      # 外部服务客户端
│   └── PythonForecastClient.java  # Python预测服务HTTP客户端
├── config/                   # 配置类（MyBatis、Redis、Dubbo 等）
├── controller/               # 控制器层
├── exception/                # 异常处理
├── mapper/                   # MyBatis Mapper
├── model/                    # 实体类、DTO、VO
│   ├── entity/              # 实体类
│   └── enums/               # 枚举类
├── provider/                 # Dubbo 服务提供者
├── service/                  # 服务层
│   └── impl/
│       └── data/            # 数据分析服务 🆕
│           ├── TrafficMetricsAggregationService.java    # 流量指标聚合
│           ├── PythonTimeSeriesForecastService.java     # 时间序列预测
│           └── ResourceScheduleService.java             # 资源调度
├── utils/                    # 工具类
└── ApiApplication.java       # 启动类
```

### 代码规范

- 使用 Lombok 简化代码
- 统一使用 `BaseResponse` 封装返回结果
- 统一异常处理（GlobalExceptionHandler）
- 接口参数校验（validXXX 方法）
- 日志记录（LogInterceptor）
- 权限校验（AuthInterceptor、@AuthCheck 注解）

## 配置说明

### 环境配置

项目支持多环境配置：

- `application.yml` - 默认配置
- `application-dev.yml` - 开发环境
- `application-prod.yml` - 生产环境

### 端口配置

- **主后端服务**：7529
- **网关服务**：8090
- **接口服务 1**：8100
- **接口服务 2**：自定义

### Redis 配置

- Session 存储
- 分布式锁（Redisson）
- 缓存管理

### Dubbo 配置

- 协议：Dubbo
- 注册中心：Nacos
- 端口：自动分配（-1）

### Python 服务配置 🆕

在 `application.yml` 中配置 Python 服务地址：

```yaml
python:
  forecast:
    service:
      url: http://localhost:5000  # Python服务地址
      timeout: 30000              # 超时时间（毫秒）
```

### 定时任务配置 🆕

系统包含以下定时任务，无需额外配置：

| 任务名称 | 执行频率 | 说明 |
|---------|---------|------|
| 流量指标聚合（分钟级） | 每分钟第0秒 | 聚合上一分钟的流量数据 |
| 流量指标聚合（小时级） | 每小时第5分钟 | 聚合上一小时的流量数据，计算P95/P99 |
| 时间序列流量预测 | 每小时第10分钟 | 调用Python服务预测未来24小时流量 |
| 资源调度建议生成 | 每30分钟 | 根据预测生成扩缩容建议 |
| 自动应用调度建议 | 每10分钟（默认禁用） | 自动应用高置信度建议 |

## 部署指南

### Docker 部署（推荐）

```bash
# 构建镜像
mvn clean package
docker build -t api-backend .

# 运行容器
docker run -d -p 7529:7529 api-backend
```

### 传统部署

```bash
# 打包
mvn clean package -DskipTests

# 运行
java -jar target/api-backend-0.0.1-SNAPSHOT.jar
```

## 常见问题

### 1. Nacos 连接失败

- 检查 Nacos 是否正常启动
- 确认配置文件中的 Nacos 地址是否正确

### 2. Dubbo 服务注册失败

- 确保 Nacos 已启动
- 检查防火墙是否开放相应端口

### 3. Redis 连接失败

- 确认 Redis 服务是否启动
- 检查配置文件中的 Redis 地址和密码

### 4. 数据库连接失败

- 确认 MySQL 服务是否启动
- 检查数据库用户名、密码和数据库名是否正确

### 5. Python 预测服务连接失败

- 确认 Python 服务是否启动（端口5000）
- 检查配置文件中的 `python.forecast.service.url` 是否正确
- 查看 Python 服务日志排查错误
- 确认依赖是否完整安装：`pip install -r requirements.txt`

## 性能优化

### 数据库优化
- MyBatis 分页查询优化
- 数据库索引优化
- 批量写入减少数据库交互

### 缓存优化
- Redis 缓存热点数据
- 分钟级/小时级流量数据双写（MySQL + Redis）
- Redisson 分布式锁避免并发问题

### 搜索优化
- Elasticsearch 实现高效搜索
- Canal 实现 MySQL 到 ES 的实时同步

### 预测服务优化 🆕
- 批量保存：每300条记录保存一次
- 异常隔离：单个接口预测失败不影响其他接口
- 数据过滤：历史数据不足的接口自动跳过
- 跨语言通信：Java ↔ Python 通过 HTTP REST API

## 安全说明

- 使用 Session + Redis 进行用户认证
- 接口调用需要签名验证（AccessKey/SecretKey）
- 支持管理员和普通用户权限控制
- 网关层进行请求验证和限流

## 技术亮点 ✨

### 1. 智能流量预测
- 集成多种时间序列预测模型（Prophet、LSTM、ARIMA、Ensemble）
- 支持95%置信区间预测
- 预测未来24小时流量趋势

### 2. 弹性资源调度
- 基于流量预测自动生成扩缩容建议
- 支持与K8s、Docker Swarm等编排工具集成
- 预留20%资源冗余确保稳定性

### 3. 实时流量监控
- 分钟级和小时级双粒度聚合
- MySQL + Redis 双写策略
- 支持P95、P99等性能指标

### 4. 跨语言架构
- Java负责数据准备、调度、存储
- Python负责复杂的时间序列算法
- HTTP REST API实现跨语言通信

### 5. 高可用设计
- 异常隔离：单个接口失败不影响全局
- 批量处理：减少数据库压力
- 事务控制：确保数据一致性

## 系统架构图

```
┌─────────────────────────────────────────────────────────────┐
│                         API Gateway                          │
│                    (路由、限流、鉴权)                        │
└──────────────────────┬──────────────────────────────────────┘
                       │
       ┌───────────────┼───────────────┐
       │               │               │
       ▼               ▼               ▼
┌────────────┐  ┌────────────┐  ┌────────────┐
│ Interface  │  │ Interface  │  │ Interface  │
│ Service 1  │  │ Service 2  │  │ Service N  │
└────────────┘  └────────────┘  └────────────┘
       │               │               │
       └───────────────┼───────────────┘
                       │
                       ▼
       ┌───────────────────────────────┐
       │     Gateway Access Log        │
       │    (网关访问日志记录)         │
       └───────────────┬───────────────┘
                       │
                       ▼
       ┌───────────────────────────────┐
       │  Traffic Metrics Aggregation  │
       │    (流量指标聚合服务)         │
       │   • 分钟级聚合 (每分钟)       │
       │   • 小时级聚合 (每小时)       │
       └───────┬───────────────────────┘
               │
               │ 历史数据
               ▼
       ┌───────────────────────────────┐
       │  Python Forecast Service      │
       │    (时间序列预测服务)         │
       │   • Prophet / LSTM / ARIMA    │
       │   • Ensemble 集成模型         │
       └───────┬───────────────────────┘
               │
               │ 预测结果
               ▼
       ┌───────────────────────────────┐
       │  Resource Schedule Service    │
       │    (资源调度服务)             │
       │   • 计算所需实例数            │
       │   • 生成扩缩容建议            │
       │   • 自动应用(可选)            │
       └───────────────────────────────┘
               │
               │ 调度指令
               ▼
       ┌───────────────────────────────┐
       │  Kubernetes / Docker Swarm    │
       │    (容器编排平台)             │
       └───────────────────────────────┘
```

## 贡献指南

欢迎提交 Issue 和 Pull Request！

### 贡献流程
1. Fork 本仓库
2. 创建特性分支 (`git checkout -b feature/AmazingFeature`)
3. 提交改动 (`git commit -m 'Add some AmazingFeature'`)
4. 推送到分支 (`git push origin feature/AmazingFeature`)
5. 提交 Pull Request

## 许可证

本项目遵循 MIT 许可证。

## 联系方式

如有问题，请通过以下方式联系：

- Issue：提交 GitHub Issue
- Email：your-email@example.com

---

**开发者：cui** | **最后更新：2025-11-02**

