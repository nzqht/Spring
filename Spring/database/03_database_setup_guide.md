# 数据库设置指南

## 环境要求
- MySQL 8.0 或更高版本
- Java 17 或更高版本
- Maven 3.6 或更高版本

## 数据库设置步骤

### 1. 安装MySQL
确保MySQL已安装并运行在本地3306端口。

### 2. 创建数据库
```sql
-- 登录MySQL
mysql -u root -p

-- 创建数据库
CREATE DATABASE IF NOT EXISTS travel_db 
CHARACTER SET utf8mb4 
COLLATE utf8mb4_unicode_ci;

-- 创建用户（可选）
CREATE USER 'travel_user'@'localhost' IDENTIFIED BY 'travel_password';
GRANT ALL PRIVILEGES ON travel_db.* TO 'travel_user'@'localhost';
FLUSH PRIVILEGES;
```

### 3. 执行建表脚本
```bash
# 在项目根目录执行
mysql -u root -p travel_db < database/01_create_database.sql
```

### 4. 插入初始数据
```bash
# 在项目根目录执行
mysql -u root -p travel_db < database/02_init_data.sql
```

### 5. 配置应用
修改 `src/main/resources/application.yml` 中的数据库连接信息：

```yaml
spring:
  datasource:
    url: jdbc:mysql://localhost:3306/travel_db?useUnicode=true&characterEncoding=utf8mb4&useSSL=false&serverTimezone=Asia/Shanghai&allowPublicKeyRetrieval=true
    driver-class-name: com.mysql.cj.jdbc.Driver
    username: root  # 修改为你的MySQL用户名
    password: 123456  # 修改为你的MySQL密码
```

### 6. 启动应用
```bash
# 在Spring目录下执行
mvn spring-boot:run
```

## 数据库配置说明

### 连接参数
- `useUnicode=true`: 使用Unicode字符集
- `characterEncoding=utf8mb4`: 字符编码为utf8mb4
- `useSSL=false`: 禁用SSL（开发环境）
- `serverTimezone=Asia/Shanghai`: 设置时区为上海
- `allowPublicKeyRetrieval=true`: 允许公钥检索

### 表结构特点
1. **字符集**: 使用utf8mb4支持emoji和特殊字符
2. **存储引擎**: 使用InnoDB支持事务和外键
3. **主键策略**: 统一使用BIGINT自增主键
4. **时间字段**: 使用DATETIME支持时区
5. **金额存储**: 使用INT存储分，避免浮点数精度问题

### 索引设计
- 为常用查询字段建立索引
- 为外键字段建立索引
- 为状态字段建立索引
- 为时间字段建立索引

## 测试数据说明

### 用户数据
- 管理员账户: admin/123456
- 普通用户: zhangsan/123456, lisi/123456, wangwu/123456

### 业务数据
- 目的地: 北京、上海、杭州等
- 攻略: 包含北京、上海、杭州的旅游攻略
- 酒店: 北京饭店、上海和平饭店、杭州西湖国宾馆
- 航班: 北京-上海、上海-北京、北京-杭州、杭州-北京
- 景点: 故宫、外滩、西湖等

## 常见问题

### 1. 连接失败
- 检查MySQL服务是否启动
- 检查用户名密码是否正确
- 检查数据库是否存在

### 2. 字符编码问题
- 确保数据库字符集为utf8mb4
- 检查连接URL中的字符编码参数

### 3. 时区问题
- 在连接URL中设置serverTimezone参数
- 确保应用服务器时区设置正确

### 4. 权限问题
- 确保数据库用户有足够的权限
- 检查防火墙设置

## 性能优化建议

### 1. 索引优化
- 根据查询模式调整索引
- 定期分析慢查询日志
- 避免过多索引影响写入性能

### 2. 连接池配置
```yaml
spring:
  datasource:
    hikari:
      maximum-pool-size: 20
      minimum-idle: 5
      connection-timeout: 30000
      idle-timeout: 600000
      max-lifetime: 1800000
```

### 3. JPA配置
```yaml
spring:
  jpa:
    properties:
      hibernate:
        jdbc:
          batch_size: 20
        order_inserts: true
        order_updates: true
```

## 备份与恢复

### 备份数据库
```bash
mysqldump -u root -p travel_db > travel_db_backup.sql
```

### 恢复数据库
```bash
mysql -u root -p travel_db < travel_db_backup.sql
```

## 监控与维护

### 1. 监控指标
- 连接数
- 查询性能
- 磁盘使用量
- 内存使用量

### 2. 定期维护
- 定期清理日志文件
- 定期优化表结构
- 定期备份数据
- 定期检查索引使用情况
