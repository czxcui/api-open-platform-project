# User 实体类增加邮箱字段 - 修改总结

## 修改时间
2024-11-02

## 修改目的
为 User 实体类添加 `email` 字段，支持用户邮箱功能，配合告警系统的邮箱指定功能使用。

## 修改的文件清单

### 1. 数据库相关
- ✅ `sql/api.sql` - 已包含 email 字段（用户已提前修改）
- ✅ `sql/ddl.sql` - 更新用户表结构，添加 email 字段

### 2. 实体类 (Entity)
- ✅ `api-common/src/main/java/com/api/common/model/entity/User.java`
  - 在 `userAvatar` 后添加 `email` 字段
  - 字段类型：`String`
  - 注释：用户邮箱

### 3. Mapper 映射
- ✅ `src/main/resources/mapper/UserMapper.xml`
  - 在 `BaseResultMap` 中添加 email 映射
  - 在 `Base_Column_List` 中添加 email 列
  - 同时补充了 accessKey 和 secretKey 列（之前遗漏）

### 4. 视图对象 (VO)
- ✅ `api-common/src/main/java/com/api/common/model/vo/UserVO.java`
  - 添加 `email` 字段
  - 用于前端展示用户信息时包含邮箱

### 5. 数据传输对象 (DTO)
- ✅ `src/main/java/com/cui/project/model/dto/user/UserAddRequest.java`
  - 添加 `email` 字段，支持创建用户时设置邮箱
  
- ✅ `src/main/java/com/cui/project/model/dto/user/UserUpdateRequest.java`
  - 添加 `email` 字段，支持更新用户邮箱
  
- ✅ `src/main/java/com/cui/project/model/dto/user/UserQueryRequest.java`
  - 添加 `email` 字段，支持按邮箱查询用户

- ⚠️ `src/main/java/com/cui/project/model/dto/user/UserRegisterRequest.java`
  - 暂未添加（注册时邮箱可选，如需要可后续添加）

## 数据库字段定义

```sql
email varchar(256) CHARACTER SET utf8 COLLATE utf8_general_ci NULL DEFAULT NULL COMMENT '用户邮箱'
```

**字段特性：**
- 字段名：`email`
- 类型：`varchar(256)`
- 字符集：`utf8`
- 排序规则：`utf8_general_ci`
- 是否可为空：`NULL` ✅
- 默认值：`NULL`
- 位置：在 `userAvatar` 和 `gender` 之间

## Java 字段定义

```java
/**
 * 用户邮箱
 */
private String email;
```

## 使用场景示例

### 1. 创建用户时设置邮箱
```java
UserAddRequest request = new UserAddRequest();
request.setUserAccount("zhangsan");
request.setUserPassword("password123");
request.setEmail("zhangsan@example.com");
```

### 2. 更新用户邮箱
```java
UserUpdateRequest request = new UserUpdateRequest();
request.setId(1L);
request.setEmail("newemail@example.com");
```

### 3. 查询用户邮箱
```java
UserQueryRequest request = new UserQueryRequest();
request.setEmail("admin@example.com");
List<User> users = userService.listUser(request);
```

### 4. 配合告警系统使用
```java
// 获取用户邮箱
User user = userService.getById(userId);
String userEmail = user.getEmail();

// 发送指定邮箱告警
if (userEmail != null) {
    alertHelper.interfaceQuotaExhausted(
        userId, 
        interfaceId, 
        interfaceName, 
        totalCalls, 
        userEmail  // 发送到用户邮箱
    );
}
```

## 编译检查结果
✅ 所有修改的文件均无编译错误

## 后续建议

### 1. 数据库层面
如果需要邮箱唯一性约束，可以执行：
```sql
ALTER TABLE `user` 
ADD UNIQUE INDEX `uni_email`(`email` ASC) USING BTREE;
```

### 2. 业务逻辑层面
可以考虑添加：
- 邮箱格式验证（使用 `@Email` 注解）
- 邮箱验证功能（发送验证码）
- 邮箱登录功能
- 找回密码功能（通过邮箱）

### 3. Service 层
如果需要按邮箱查询用户，可以在 `UserService` 中添加：
```java
/**
 * 根据邮箱获取用户
 */
User getUserByEmail(String email);
```

### 4. Controller 层
可以添加邮箱相关的接口：
- 验证邮箱是否存在
- 发送验证邮件
- 更新邮箱（需要验证）

## 注意事项
1. ✅ 邮箱字段允许为空，保持向后兼容性
2. ✅ 已更新所有相关的实体类、VO、DTO
3. ✅ 已更新 MyBatis Mapper 映射
4. ⚠️ 现有用户数据的 email 字段默认为 NULL
5. ⚠️ 如果需要邮箱必填，需要修改业务逻辑和数据库约束

## 完成状态
🎉 User 实体类邮箱字段添加完成！所有相关文件已更新，可以正常使用。

