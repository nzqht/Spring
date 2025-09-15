# Postman接口测试指南

## 环境准备

### 1. 启动应用
```bash
# 在Spring目录下执行
cd Spring
mvn spring-boot:run
```

应用启动后访问：`http://localhost:8080`

### 2. 安装Postman
- 下载Postman客户端
- 或使用Postman Web版本

## 接口测试集合

### 基础配置
- **Base URL**: `http://localhost:8080`
- **Content-Type**: `application/json`

## 1. 认证相关接口

### 1.1 用户注册
**POST** `/api/auth/register`

**请求体**:
```json
{
    "username": "testuser",
    "password": "123456",
    "nickname": "测试用户"
}
```

**预期响应**:
```json
{
    "code": 0,
    "message": "OK",
    "data": 5
}
```

### 1.2 用户登录
**POST** `/api/auth/login`

**请求体**:
```json
{
    "username": "testuser",
    "password": "123456"
}
```

**预期响应**:
```json
{
    "code": 0,
    "message": "OK",
    "data": {
        "token": "eyJhbGciOiJIUzI1NiJ9..."
    }
}
```

**保存Token**: 将返回的token保存到环境变量中，后续请求需要在Header中添加：
```
Authorization: Bearer {token}
```

## 2. 目的地相关接口

### 2.1 获取目的地列表
**GET** `/api/destinations?page=0&size=10`

**预期响应**:
```json
{
    "code": 0,
    "message": "OK",
    "data": {
        "items": [
            {
                "id": 1,
                "name": "北京",
                "country": "中国",
                "type": "CITY",
                "cover": "https://example.com/beijing.jpg"
            }
        ]
    }
}
```

### 2.2 获取目的地详情
**GET** `/api/destinations/1`

## 3. 攻略相关接口

### 3.1 获取攻略列表
**GET** `/api/guides?page=0&size=10`

### 3.2 获取攻略详情
**GET** `/api/guides/1`

### 3.3 创建攻略
**POST** `/api/guides`

**请求体**:
```json
{
    "title": "我的旅游攻略",
    "content": "这是一篇详细的旅游攻略...",
    "destinationId": 1,
    "tags": "北京,故宫,攻略"
}
```

### 3.4 更新攻略
**PUT** `/api/guides/1`

### 3.5 删除攻略
**DELETE** `/api/guides/1`

## 4. 社交相关接口

### 4.1 获取动态列表
**GET** `/api/posts?page=0&size=10`

### 4.2 获取动态详情
**GET** `/api/posts/1`

### 4.3 发布动态
**POST** `/api/posts`

**请求体**:
```json
{
    "content": "今天去了一个很美的地方！",
    "images": "https://example.com/image1.jpg,https://example.com/image2.jpg"
}
```

### 4.4 删除动态
**DELETE** `/api/posts/1`

### 4.5 点赞动态
**POST** `/api/posts/1/like?userId=1`

### 4.6 获取评论列表
**GET** `/api/posts/1/comments`

### 4.7 发表评论
**POST** `/api/posts/1/comments`

**请求体**:
```json
{
    "content": "这个地方真的很美！"
}
```

## 5. 酒店相关接口

### 5.1 获取酒店列表
**GET** `/api/hotels?page=0&size=10`

### 5.2 获取酒店详情
**GET** `/api/hotels/1`

### 5.3 获取房型列表
**GET** `/api/hotels/1/rooms`

### 5.4 创建酒店预订
**POST** `/api/hotel-bookings`

**请求体**:
```json
{
    "hotelId": 1,
    "roomId": 1,
    "checkinDate": "2024-02-01",
    "checkoutDate": "2024-02-03"
}
```

### 5.5 查询酒店预订
**GET** `/api/hotel-bookings/{orderNo}`

### 5.6 取消酒店预订
**POST** `/api/hotel-bookings/{orderNo}/cancel`

## 6. 机票相关接口

### 6.1 搜索航班
**GET** `/api/flights?departCity=北京&arriveCity=上海&page=0&size=10`

### 6.2 获取航班详情
**GET** `/api/flights/1`

### 6.3 创建机票预订
**POST** `/api/flight-bookings`

**请求体**:
```json
{
    "flightId": 1,
    "passengerName": "张三",
    "idCard": "110101199001011234"
}
```

### 6.4 查询机票预订
**GET** `/api/flight-bookings/{orderNo}`

### 6.5 取消机票预订
**POST** `/api/flight-bookings/{orderNo}/cancel`

## 7. 景点门票相关接口

### 7.1 获取景点列表
**GET** `/api/attractions?page=0&size=10`

### 7.2 获取景点详情
**GET** `/api/attractions/1`

### 7.3 获取票种列表
**GET** `/api/attractions/1/tickets`

### 7.4 创建门票预订
**POST** `/api/ticket-bookings`

**请求体**:
```json
{
    "attractionId": 1,
    "ticketTypeId": 1,
    "quantity": 2
}
```

### 7.5 查询门票预订
**GET** `/api/ticket-bookings/{orderNo}`

### 7.6 取消门票预订
**POST** `/api/ticket-bookings/{orderNo}/cancel`

## 8. 支付相关接口

### 8.1 预支付
**POST** `/api/payments/{orderNo}/prepare`

### 8.2 查询支付状态
**GET** `/api/payments/{orderNo}`

### 8.3 支付回调（模拟）
**POST** `/api/payments/notify?orderNo={orderNo}`

## 9. 搜索和推荐接口

### 9.1 全局搜索
**GET** `/api/search?q=北京`

### 9.2 首页推荐
**GET** `/api/recommend/home`

### 9.3 个性化推荐
**GET** `/api/recommend/for-you`

## 10. 管理端接口

### 10.1 添加目的地
**POST** `/api/admin/destinations`

**请求体**:
```json
{
    "name": "深圳",
    "country": "中国",
    "province": "广东省",
    "city": "深圳市",
    "type": "CITY",
    "description": "现代化城市"
}
```

### 10.2 更新目的地
**PUT** `/api/admin/destinations/1`

### 10.3 审核攻略
**POST** `/api/admin/guides/1/audit?status=1`

### 10.4 添加酒店
**POST** `/api/admin/hotels`

## 测试流程建议

### 1. 基础功能测试
1. 用户注册 → 用户登录 → 获取Token
2. 获取目的地列表 → 获取目的地详情
3. 创建攻略 → 获取攻略列表 → 获取攻略详情
4. 发布动态 → 获取动态列表 → 点赞动态 → 发表评论

### 2. 预订功能测试
1. 获取酒店列表 → 获取房型 → 创建酒店预订
2. 搜索航班 → 创建机票预订
3. 获取景点列表 → 获取票种 → 创建门票预订

### 3. 支付功能测试
1. 预支付 → 查询支付状态 → 模拟支付回调

### 4. 搜索推荐测试
1. 全局搜索 → 首页推荐 → 个性化推荐

## 环境变量设置

在Postman中创建环境变量：
- `base_url`: `http://localhost:8080`
- `token`: `{从登录接口获取的token}`

## 常见问题

### 1. 401未授权
- 检查Token是否正确设置
- 检查Token是否过期
- 确认请求头格式：`Authorization: Bearer {token}`

### 2. 400请求错误
- 检查请求体JSON格式
- 检查必填字段是否完整
- 检查字段类型是否正确

### 3. 500服务器错误
- 检查应用是否正常启动
- 检查数据库连接是否正常
- 查看应用日志获取详细错误信息

### 4. 404接口不存在
- 检查URL路径是否正确
- 检查HTTP方法是否正确
- 确认接口是否已实现

## 测试数据

### 测试用户
- 用户名: `testuser`
- 密码: `123456`

### 测试订单号
- 酒店预订: 从创建酒店预订接口获取
- 机票预订: 从创建机票预订接口获取
- 门票预订: 从创建门票预订接口获取

## 性能测试建议

### 1. 并发测试
- 使用Postman Runner进行批量测试
- 测试高并发场景下的接口响应

### 2. 压力测试
- 逐步增加请求数量
- 监控响应时间和错误率

### 3. 数据量测试
- 测试大量数据的分页查询
- 测试复杂查询的性能
