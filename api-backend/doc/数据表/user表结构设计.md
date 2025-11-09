# 用户表（user）结构设计

## 📋 表概述

**表名：** `user`

**表说明：** 用户基本信息表

**字符集：** UTF-8

**存储引擎：** InnoDB

---

## 📊 表结构

| 序号 | 字段名 | 数据类型 | 长度 | 允许空值 | 主键 | 含义 |
|------|--------|----------|------|----------|------|------|
| 1 | id | int | - | N | Y | Id |
| 2 | username | varchar | 100 | N | N | 用户名 |
| 3 | password | varchar | 255 | N | N | 用户密码 |
| 4 | face_token | varchar | 100 | Y | N | 人脸信息 |
| 5 | phone | varchar | 15 | Y | N | 手机号码 |
| 6 | email | varchar | 255 | Y | N | 邮箱 |

---

## 🔑 主键和索引

### 主键

- **PRIMARY KEY:** `id`
  - 类型：自增主键
  - 说明：用户唯一标识

### 唯一索引

- **UNIQUE KEY:** `username`
  - 说明：用户名唯一，防止重复注册

### 普通索引

- **INDEX:** `phone`
  - 说明：手机号快速查询
  
- **INDEX:** `email`
  - 说明：邮箱快速查询

---

## 📝 字段详细说明

### 1. id（主键）
- **类型：** INT
- **约束：** NOT NULL, PRIMARY KEY, AUTO_INCREMENT
- **说明：** 用户唯一标识符，自增主键

### 2. username（用户名）
- **类型：** VARCHAR(100)
- **约束：** NOT NULL, UNIQUE
- **说明：** 用户登录账号，必须唯一
- **校验规则：**
  - 长度：3-20个字符
  - 允许：字母、数字、下划线
  - 正则：`^[a-zA-Z0-9_]{3,20}$`

### 3. password（用户密码）
- **类型：** VARCHAR(255)
- **约束：** NOT NULL
- **说明：** 用户登录密码（加密存储）
- **加密方式：** BCrypt / MD5 + Salt
- **安全要求：**
  - 前端传输：HTTPS + RSA加密
  - 后端存储：BCrypt Hash
  - 禁止明文存储

### 4. face_token（人脸信息）
- **类型：** VARCHAR(100)
- **约束：** NULL
- **说明：** 用户人脸识别特征值或Token
- **用途：**
  - 人脸登录验证
  - 人脸支付验证
  - 生物识别鉴权
- **注意：** 可选字段，支持人脸识别功能时使用

### 5. phone（手机号码）
- **类型：** VARCHAR(15)
- **约束：** NULL
- **说明：** 用户手机号码
- **格式：** 中国大陆手机号（11位）
- **校验规则：**
  - 正则：`^1[3-9]\d{9}$`
  - 可用于：短信验证、找回密码、双因素认证
- **注意：** 可选字段，但建议用户填写

### 6. email（邮箱）
- **类型：** VARCHAR(255)
- **约束：** NULL
- **说明：** 用户邮箱地址
- **校验规则：**
  - 正则：`^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$`
  - 可用于：邮件通知、找回密码、账号验证
- **注意：** 可选字段，但建议用户填写

---

## 🔒 安全设计

### 1. 密码安全

**加密流程：**
```
用户输入明文密码
    ↓
前端：RSA公钥加密
    ↓
HTTPS传输到后端
    ↓
后端：RSA私钥解密
    ↓
BCrypt Hash加密（自动加盐）
    ↓
存储到数据库
```

**密码复杂度要求：**
- 最小长度：8位
- 必须包含：大写字母、小写字母、数字
- 可选：特殊字符（!@#$%^&*）

### 2. 账号安全

**防护措施：**
- ✅ 用户名唯一性约束
- ✅ 密码复杂度校验
- ✅ 登录失败次数限制（5次锁定15分钟）
- ✅ 异常登录地点提醒
- ✅ 人脸识别二次验证（可选）

### 3. 隐私保护

**敏感字段：**
- `password` - 加密存储，永不明文
- `phone` - 日志脱敏（139****1234）
- `email` - 日志脱敏（abc***@qq.com）
- `face_token` - 加密存储，仅用于比对

---

## 📈 索引设计

### 索引列表

| 索引名 | 类型 | 字段 | 说明 |
|--------|------|------|------|
| PRIMARY | 主键索引 | id | 主键 |
| uk_username | 唯一索引 | username | 用户名唯一 |
| idx_phone | 普通索引 | phone | 手机号查询 |
| idx_email | 普通索引 | email | 邮箱查询 |

### 索引使用场景

**1. 用户登录**
```sql
-- 使用 uk_username 索引
SELECT id, username, password, face_token 
FROM user 
WHERE username = 'zhangsan';
```

**2. 手机号查询**
```sql
-- 使用 idx_phone 索引
SELECT id, username, phone 
FROM user 
WHERE phone = '13912345678';
```

**3. 邮箱查询**
```sql
-- 使用 idx_email 索引
SELECT id, username, email 
FROM user 
WHERE email = 'zhangsan@example.com';
```

---

## 💾 建表SQL

```sql
CREATE TABLE `user` (
  `id` INT NOT NULL AUTO_INCREMENT COMMENT 'Id',
  `username` VARCHAR(100) NOT NULL COMMENT '用户名',
  `password` VARCHAR(255) NOT NULL COMMENT '用户密码',
  `face_token` VARCHAR(100) DEFAULT NULL COMMENT '人脸信息',
  `phone` VARCHAR(15) DEFAULT NULL COMMENT '手机号码',
  `email` VARCHAR(255) DEFAULT NULL COMMENT '邮箱',
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_username` (`username`),
  KEY `idx_phone` (`phone`),
  KEY `idx_email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COMMENT='用户表';
```

---

## 📝 示例数据

```sql
INSERT INTO `user` (username, password, face_token, phone, email) VALUES
('zhangsan', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iKTVKIUi', 'face_token_123456', '13912345678', 'zhangsan@example.com'),
('lisi', '$2a$10$5R7A8f5h6kLqVm8ZqN6iLOYq9i5FnO7c1eK2sI4dR3xT8uW0vY1mK', NULL, '13987654321', 'lisi@example.com'),
('wangwu', '$2a$10$8T3bNm9pXqWz4VrCsY7eEuRtFgHiJkLmNoPqRsTuVwXyZaBcDeFgH', 'face_token_789012', NULL, 'wangwu@example.com');
```

---

## 🔄 业务流程

### 1. 用户注册流程

```
用户填写注册信息（username, password, phone/email）
    ↓
前端验证（格式校验、密码强度）
    ↓
后端验证（用户名唯一性、手机号/邮箱格式）
    ↓
密码加密（BCrypt）
    ↓
插入数据库
    ↓
发送验证短信/邮件
    ↓
注册成功
```

### 2. 用户登录流程

```
用户输入 username + password
    ↓
后端查询用户信息
    ↓
BCrypt 密码比对
    ↓
验证成功 → 生成 Token（JWT）
    ↓
返回用户信息 + Token
```

### 3. 人脸登录流程

```
用户选择人脸登录
    ↓
前端调用摄像头采集人脸
    ↓
人脸特征提取
    ↓
后端比对 face_token
    ↓
比对成功 → 生成 Token
    ↓
返回用户信息 + Token
```

### 4. 找回密码流程

```
用户输入 username 或 phone 或 email
    ↓
验证账号存在性
    ↓
发送验证码（短信/邮件）
    ↓
用户输入验证码 + 新密码
    ↓
验证码校验
    ↓
新密码加密并更新
    ↓
找回成功
```

---

## ⚠️ 注意事项

### 1. 字段长度限制

| 字段 | 长度限制 | 说明 |
|------|----------|------|
| username | 100字符 | 建议3-20字符 |
| password | 255字符 | BCrypt加密后长度约60字符 |
| face_token | 100字符 | 人脸特征Token |
| phone | 15字符 | 支持国际手机号 |
| email | 255字符 | 标准邮箱长度 |

### 2. 性能优化建议

**查询优化：**
- 登录查询：使用 `username` 索引，避免全表扫描
- 批量查询：使用 `IN` 子句 + 主键ID
- 分页查询：使用 `LIMIT offset, count`

**缓存策略：**
- Redis缓存用户信息：`user:{id}` - TTL 30分钟
- 登录Token缓存：`token:{userId}` - TTL 2小时
- 登录失败计数：`login:fail:{username}` - TTL 15分钟

### 3. 扩展字段建议

**可选扩展字段：**
- `nickname` - VARCHAR(50) - 用户昵称
- `avatar` - VARCHAR(255) - 头像URL
- `gender` - TINYINT - 性别（0未知/1男/2女）
- `birthday` - DATE - 生日
- `register_ip` - VARCHAR(50) - 注册IP
- `last_login_time` - DATETIME - 最后登录时间
- `status` - TINYINT - 账号状态（0禁用/1正常）
- `create_time` - DATETIME - 创建时间
- `update_time` - DATETIME - 更新时间

---

## 📊 数据统计

### 容量预估

| 场景 | 用户数 | 存储大小 |
|------|--------|---------|
| 小型应用 | 1万 | 5MB |
| 中型应用 | 10万 | 50MB |
|大型应用 | 100万 | 500MB |
| 超大型应用 | 1000万 | 5GB |

**计算方式：**
```
单条记录大小 ≈ 500字节
100万用户 ≈ 500MB（不含索引）
加上索引 ≈ 500MB × 1.5 = 750MB
```

---

## 🔗 相关文档

- [数据库表关系类图](./数据库表关系类图.puml)
- [数据库设计说明](./数据库设计说明.md)
- [API接口文档](../README.md)

---

**文档维护者：** 崔老爷  
**最后更新时间：** 2025-11-07  
**文档版本：** v1.0

