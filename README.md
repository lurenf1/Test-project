# Spring Boot + MyBatis + MySQL CRUD Demo

这是一个简单的 Spring Boot CRUD 项目，使用了 MyBatis 作为持久层框架，并连接 MySQL 数据库。

## 技术栈
- Spring Boot 3.2.4
- MyBatis
- MySQL Connector
- Lombok

## 快速开始

### 1. 准备工作
- 安装 Java 17+
- 安装 Maven
- 安装 MySQL 并创建一个名为 `demo_db` 的数据库

### 2. 配置数据库
在 `src/main/resources/application.yml` 中修改你的数据库用户名和密码：

```yaml
spring:
  datasource:
    url: jdbc:mysql://localhost:3306/demo_db?useUnicode=true&characterEncoding=UTF-8&serverTimezone=Asia/Shanghai
    username: root
    password: your_password
```

### 3. 运行项目
在项目根目录下运行：
```bash
mvn spring-boot:run
```

### 4. API 接口
- **获取所有用户**: `GET /api/users`
- **获取指定用户**: `GET /api/users/{id}`
- **创建用户**: `POST /api/users` (JSON body: `{"username": "test", "email": "test@example.com"}`)
- **更新用户**: `PUT /api/users/{id}` (JSON body: `{"username": "new_name", "email": "new_email@example.com"}`)
- **删除用户**: `DELETE /api/users/{id}`

## 数据库表结构
项目启动时会自动运行 `src/main/resources/schema.sql` 来创建 `users` 表。
