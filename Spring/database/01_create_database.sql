-- 创建旅游应用数据库
-- 数据库名称：travel_db
-- 字符集：utf8mb4
-- 排序规则：utf8mb4_unicode_ci

CREATE DATABASE IF NOT EXISTS travel_db 
CHARACTER SET utf8mb4 
COLLATE utf8mb4_unicode_ci;

USE travel_db;

-- 1. 用户表
CREATE TABLE t_user (
    id BIGINT NOT NULL AUTO_INCREMENT COMMENT '主键',
    username VARCHAR(50) NOT NULL COMMENT '用户名',
    password VARCHAR(255) NOT NULL COMMENT '密码(加密)',
    nickname VARCHAR(100) DEFAULT NULL COMMENT '昵称',
    avatar VARCHAR(500) DEFAULT NULL COMMENT '头像URL',
    email VARCHAR(100) DEFAULT NULL COMMENT '邮箱',
    phone VARCHAR(20) DEFAULT NULL COMMENT '手机号',
    gender TINYINT(1) DEFAULT 0 COMMENT '性别(0-未知,1-男,2-女)',
    birthday DATE DEFAULT NULL COMMENT '生日',
    role VARCHAR(20) NOT NULL DEFAULT 'USER' COMMENT '角色(USER/ADMIN)',
    status TINYINT(1) NOT NULL DEFAULT 1 COMMENT '状态(0-禁用,1-正常)',
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (id),
    UNIQUE KEY uk_username (username),
    UNIQUE KEY uk_email (email),
    KEY idx_phone (phone),
    KEY idx_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='用户表';

-- 2. 用户关注表
CREATE TABLE t_user_follow (
    id BIGINT NOT NULL AUTO_INCREMENT COMMENT '主键',
    follower_id BIGINT NOT NULL COMMENT '关注者ID',
    following_id BIGINT NOT NULL COMMENT '被关注者ID',
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '关注时间',
    PRIMARY KEY (id),
    UNIQUE KEY uk_follow (follower_id, following_id),
    KEY idx_follower (follower_id),
    KEY idx_following (following_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='用户关注表';

-- 3. 目的地表
CREATE TABLE t_destination (
    id BIGINT NOT NULL AUTO_INCREMENT COMMENT '主键',
    name VARCHAR(100) NOT NULL COMMENT '目的地名称',
    country VARCHAR(50) NOT NULL COMMENT '国家',
    province VARCHAR(50) DEFAULT NULL COMMENT '省份/州',
    city VARCHAR(50) DEFAULT NULL COMMENT '城市',
    type VARCHAR(20) NOT NULL COMMENT '类型(CITY/SCENIC/COUNTRY)',
    cover VARCHAR(500) DEFAULT NULL COMMENT '封面图片',
    description TEXT DEFAULT NULL COMMENT '描述',
    latitude DECIMAL(10,8) DEFAULT NULL COMMENT '纬度',
    longitude DECIMAL(11,8) DEFAULT NULL COMMENT '经度',
    status TINYINT(1) NOT NULL DEFAULT 1 COMMENT '状态(0-禁用,1-正常)',
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (id),
    KEY idx_country (country),
    KEY idx_type (type),
    KEY idx_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='目的地表';

-- 4. 攻略表
CREATE TABLE t_guide (
    id BIGINT NOT NULL AUTO_INCREMENT COMMENT '主键',
    author_id BIGINT NOT NULL COMMENT '作者ID',
    destination_id BIGINT DEFAULT NULL COMMENT '目的地ID',
    title VARCHAR(200) NOT NULL COMMENT '标题',
    summary VARCHAR(500) DEFAULT NULL COMMENT '摘要',
    content LONGTEXT NOT NULL COMMENT '内容',
    cover VARCHAR(500) DEFAULT NULL COMMENT '封面图片',
    tags VARCHAR(500) DEFAULT NULL COMMENT '标签(逗号分隔)',
    view_count INT NOT NULL DEFAULT 0 COMMENT '浏览次数',
    like_count INT NOT NULL DEFAULT 0 COMMENT '点赞数',
    comment_count INT NOT NULL DEFAULT 0 COMMENT '评论数',
    status TINYINT(1) NOT NULL DEFAULT 0 COMMENT '状态(0-草稿,1-发布,2-下架)',
    is_featured TINYINT(1) NOT NULL DEFAULT 0 COMMENT '是否精选(0-否,1-是)',
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (id),
    KEY idx_author (author_id),
    KEY idx_destination (destination_id),
    KEY idx_status (status),
    KEY idx_featured (is_featured),
    KEY idx_created (created_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='攻略表';

-- 5. 攻略标签表
CREATE TABLE t_guide_tag (
    id BIGINT NOT NULL AUTO_INCREMENT COMMENT '主键',
    guide_id BIGINT NOT NULL COMMENT '攻略ID',
    tag_name VARCHAR(50) NOT NULL COMMENT '标签名称',
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    PRIMARY KEY (id),
    KEY idx_guide (guide_id),
    KEY idx_tag (tag_name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='攻略标签表';

-- 6. 动态表
CREATE TABLE t_post (
    id BIGINT NOT NULL AUTO_INCREMENT COMMENT '主键',
    author_id BIGINT NOT NULL COMMENT '作者ID',
    content TEXT NOT NULL COMMENT '内容',
    images TEXT DEFAULT NULL COMMENT '图片URLs(JSON数组)',
    location VARCHAR(100) DEFAULT NULL COMMENT '位置',
    like_count INT NOT NULL DEFAULT 0 COMMENT '点赞数',
    comment_count INT NOT NULL DEFAULT 0 COMMENT '评论数',
    share_count INT NOT NULL DEFAULT 0 COMMENT '分享数',
    status TINYINT(1) NOT NULL DEFAULT 1 COMMENT '状态(0-删除,1-正常)',
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (id),
    KEY idx_author (author_id),
    KEY idx_status (status),
    KEY idx_created (created_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='动态表';

-- 7. 评论表
CREATE TABLE t_comment (
    id BIGINT NOT NULL AUTO_INCREMENT COMMENT '主键',
    post_id BIGINT NOT NULL COMMENT '动态ID',
    author_id BIGINT NOT NULL COMMENT '评论者ID',
    parent_id BIGINT DEFAULT NULL COMMENT '父评论ID(回复)',
    content TEXT NOT NULL COMMENT '评论内容',
    like_count INT NOT NULL DEFAULT 0 COMMENT '点赞数',
    status TINYINT(1) NOT NULL DEFAULT 1 COMMENT '状态(0-删除,1-正常)',
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (id),
    KEY idx_post (post_id),
    KEY idx_author (author_id),
    KEY idx_parent (parent_id),
    KEY idx_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='评论表';

-- 8. 点赞记录表
CREATE TABLE t_like_record (
    id BIGINT NOT NULL AUTO_INCREMENT COMMENT '主键',
    user_id BIGINT NOT NULL COMMENT '用户ID',
    target_type VARCHAR(20) NOT NULL COMMENT '目标类型(POST/GUIDE/COMMENT)',
    target_id BIGINT NOT NULL COMMENT '目标ID',
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    PRIMARY KEY (id),
    UNIQUE KEY uk_like (user_id, target_type, target_id),
    KEY idx_target (target_type, target_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='点赞记录表';

-- 9. 酒店表
CREATE TABLE t_hotel (
    id BIGINT NOT NULL AUTO_INCREMENT COMMENT '主键',
    name VARCHAR(200) NOT NULL COMMENT '酒店名称',
    city VARCHAR(50) NOT NULL COMMENT '城市',
    address VARCHAR(500) NOT NULL COMMENT '详细地址',
    latitude DECIMAL(10,8) DEFAULT NULL COMMENT '纬度',
    longitude DECIMAL(11,8) DEFAULT NULL COMMENT '经度',
    star_level TINYINT(1) DEFAULT NULL COMMENT '星级(1-5)',
    rating DECIMAL(3,2) DEFAULT NULL COMMENT '评分(0-5)',
    review_count INT NOT NULL DEFAULT 0 COMMENT '评价数',
    phone VARCHAR(20) DEFAULT NULL COMMENT '联系电话',
    description TEXT DEFAULT NULL COMMENT '酒店描述',
    facilities TEXT DEFAULT NULL COMMENT '设施(JSON数组)',
    images TEXT DEFAULT NULL COMMENT '图片URLs(JSON数组)',
    status TINYINT(1) NOT NULL DEFAULT 1 COMMENT '状态(0-下架,1-上架)',
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (id),
    KEY idx_city (city),
    KEY idx_status (status),
    KEY idx_rating (rating)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='酒店表';

-- 10. 房型表
CREATE TABLE t_room (
    id BIGINT NOT NULL AUTO_INCREMENT COMMENT '主键',
    hotel_id BIGINT NOT NULL COMMENT '酒店ID',
    room_type VARCHAR(100) NOT NULL COMMENT '房型名称',
    room_size INT DEFAULT NULL COMMENT '房间面积(平方米)',
    capacity INT NOT NULL DEFAULT 1 COMMENT '可住人数',
    bed_type VARCHAR(50) DEFAULT NULL COMMENT '床型',
    facilities TEXT DEFAULT NULL COMMENT '房间设施(JSON数组)',
    images TEXT DEFAULT NULL COMMENT '房间图片(JSON数组)',
    base_price INT NOT NULL COMMENT '基础价格(分)',
    status TINYINT(1) NOT NULL DEFAULT 1 COMMENT '状态(0-下架,1-上架)',
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (id),
    KEY idx_hotel (hotel_id),
    KEY idx_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='房型表';

-- 11. 酒店预订表
CREATE TABLE t_hotel_booking (
    id BIGINT NOT NULL AUTO_INCREMENT COMMENT '主键',
    order_no VARCHAR(32) NOT NULL COMMENT '订单号',
    user_id BIGINT NOT NULL COMMENT '用户ID',
    hotel_id BIGINT NOT NULL COMMENT '酒店ID',
    room_id BIGINT NOT NULL COMMENT '房型ID',
    checkin_date DATE NOT NULL COMMENT '入住日期',
    checkout_date DATE NOT NULL COMMENT '退房日期',
    nights INT NOT NULL COMMENT '住宿夜数',
    guest_name VARCHAR(100) NOT NULL COMMENT '入住人姓名',
    guest_phone VARCHAR(20) NOT NULL COMMENT '入住人电话',
    total_amount INT NOT NULL COMMENT '总金额(分)',
    status TINYINT(1) NOT NULL DEFAULT 0 COMMENT '状态(0-待支付,1-已支付,2-已取消,3-已退款)',
    payment_time DATETIME DEFAULT NULL COMMENT '支付时间',
    cancel_time DATETIME DEFAULT NULL COMMENT '取消时间',
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (id),
    UNIQUE KEY uk_order_no (order_no),
    KEY idx_user (user_id),
    KEY idx_hotel (hotel_id),
    KEY idx_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='酒店预订表';

-- 12. 航班表
CREATE TABLE t_flight (
    id BIGINT NOT NULL AUTO_INCREMENT COMMENT '主键',
    flight_no VARCHAR(20) NOT NULL COMMENT '航班号',
    airline VARCHAR(50) NOT NULL COMMENT '航空公司',
    depart_city VARCHAR(50) NOT NULL COMMENT '出发城市',
    arrive_city VARCHAR(50) NOT NULL COMMENT '到达城市',
    depart_airport VARCHAR(100) NOT NULL COMMENT '出发机场',
    arrive_airport VARCHAR(100) NOT NULL COMMENT '到达机场',
    depart_time DATETIME NOT NULL COMMENT '出发时间',
    arrive_time DATETIME NOT NULL COMMENT '到达时间',
    duration INT NOT NULL COMMENT '飞行时长(分钟)',
    aircraft_type VARCHAR(50) DEFAULT NULL COMMENT '机型',
    status TINYINT(1) NOT NULL DEFAULT 1 COMMENT '状态(0-取消,1-正常)',
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (id),
    KEY idx_flight_no (flight_no),
    KEY idx_depart_city (depart_city),
    KEY idx_arrive_city (arrive_city),
    KEY idx_depart_time (depart_time)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='航班表';

-- 13. 舱位表
CREATE TABLE t_cabin (
    id BIGINT NOT NULL AUTO_INCREMENT COMMENT '主键',
    flight_id BIGINT NOT NULL COMMENT '航班ID',
    cabin_class VARCHAR(20) NOT NULL COMMENT '舱位等级(Y/P/C/F)',
    cabin_name VARCHAR(50) NOT NULL COMMENT '舱位名称',
    price INT NOT NULL COMMENT '价格(分)',
    stock INT NOT NULL COMMENT '库存',
    baggage_allowance VARCHAR(100) DEFAULT NULL COMMENT '行李额度',
    refund_rule TEXT DEFAULT NULL COMMENT '退改规则',
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (id),
    KEY idx_flight (flight_id),
    KEY idx_cabin_class (cabin_class)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='舱位表';

-- 14. 机票预订表
CREATE TABLE t_flight_booking (
    id BIGINT NOT NULL AUTO_INCREMENT COMMENT '主键',
    order_no VARCHAR(32) NOT NULL COMMENT '订单号',
    user_id BIGINT NOT NULL COMMENT '用户ID',
    flight_id BIGINT NOT NULL COMMENT '航班ID',
    cabin_id BIGINT NOT NULL COMMENT '舱位ID',
    passenger_name VARCHAR(100) NOT NULL COMMENT '乘客姓名',
    id_card VARCHAR(20) NOT NULL COMMENT '身份证号',
    phone VARCHAR(20) NOT NULL COMMENT '联系电话',
    seat_no VARCHAR(10) DEFAULT NULL COMMENT '座位号',
    total_amount INT NOT NULL COMMENT '总金额(分)',
    status TINYINT(1) NOT NULL DEFAULT 0 COMMENT '状态(0-待支付,1-已支付,2-已取消,3-已退款)',
    payment_time DATETIME DEFAULT NULL COMMENT '支付时间',
    cancel_time DATETIME DEFAULT NULL COMMENT '取消时间',
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (id),
    UNIQUE KEY uk_order_no (order_no),
    KEY idx_user (user_id),
    KEY idx_flight (flight_id),
    KEY idx_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='机票预订表';

-- 15. 景点表
CREATE TABLE t_attraction (
    id BIGINT NOT NULL AUTO_INCREMENT COMMENT '主键',
    name VARCHAR(200) NOT NULL COMMENT '景点名称',
    city VARCHAR(50) NOT NULL COMMENT '城市',
    address VARCHAR(500) NOT NULL COMMENT '详细地址',
    latitude DECIMAL(10,8) DEFAULT NULL COMMENT '纬度',
    longitude DECIMAL(11,8) DEFAULT NULL COMMENT '经度',
    category VARCHAR(50) DEFAULT NULL COMMENT '景点类别',
    rating DECIMAL(3,2) DEFAULT NULL COMMENT '评分(0-5)',
    review_count INT NOT NULL DEFAULT 0 COMMENT '评价数',
    description TEXT DEFAULT NULL COMMENT '景点描述',
    opening_hours VARCHAR(200) DEFAULT NULL COMMENT '开放时间',
    facilities TEXT DEFAULT NULL COMMENT '设施(JSON数组)',
    images TEXT DEFAULT NULL COMMENT '图片URLs(JSON数组)',
    status TINYINT(1) NOT NULL DEFAULT 1 COMMENT '状态(0-下架,1-上架)',
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (id),
    KEY idx_city (city),
    KEY idx_category (category),
    KEY idx_status (status),
    KEY idx_rating (rating)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='景点表';

-- 16. 票种表
CREATE TABLE t_ticket_type (
    id BIGINT NOT NULL AUTO_INCREMENT COMMENT '主键',
    attraction_id BIGINT NOT NULL COMMENT '景点ID',
    name VARCHAR(100) NOT NULL COMMENT '票种名称',
    description VARCHAR(500) DEFAULT NULL COMMENT '票种描述',
    price INT NOT NULL COMMENT '价格(分)',
    original_price INT DEFAULT NULL COMMENT '原价(分)',
    stock INT NOT NULL COMMENT '库存',
    valid_days INT NOT NULL DEFAULT 1 COMMENT '有效天数',
    min_advance_hours INT NOT NULL DEFAULT 0 COMMENT '最少提前预订小时数',
    refund_rule TEXT DEFAULT NULL COMMENT '退改规则',
    status TINYINT(1) NOT NULL DEFAULT 1 COMMENT '状态(0-下架,1-上架)',
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (id),
    KEY idx_attraction (attraction_id),
    KEY idx_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='票种表';

-- 17. 门票预订表
CREATE TABLE t_ticket_booking (
    id BIGINT NOT NULL AUTO_INCREMENT COMMENT '主键',
    order_no VARCHAR(32) NOT NULL COMMENT '订单号',
    user_id BIGINT NOT NULL COMMENT '用户ID',
    attraction_id BIGINT NOT NULL COMMENT '景点ID',
    ticket_type_id BIGINT NOT NULL COMMENT '票种ID',
    quantity INT NOT NULL DEFAULT 1 COMMENT '购买数量',
    visit_date DATE NOT NULL COMMENT '游览日期',
    visitor_name VARCHAR(100) NOT NULL COMMENT '游客姓名',
    visitor_phone VARCHAR(20) NOT NULL COMMENT '游客电话',
    visitor_id_card VARCHAR(20) DEFAULT NULL COMMENT '游客身份证',
    total_amount INT NOT NULL COMMENT '总金额(分)',
    status TINYINT(1) NOT NULL DEFAULT 0 COMMENT '状态(0-待支付,1-已支付,2-已取消,3-已退款)',
    payment_time DATETIME DEFAULT NULL COMMENT '支付时间',
    cancel_time DATETIME DEFAULT NULL COMMENT '取消时间',
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (id),
    UNIQUE KEY uk_order_no (order_no),
    KEY idx_user (user_id),
    KEY idx_attraction (attraction_id),
    KEY idx_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='门票预订表';

-- 18. 支付记录表
CREATE TABLE t_payment (
    id BIGINT NOT NULL AUTO_INCREMENT COMMENT '主键',
    order_no VARCHAR(32) NOT NULL COMMENT '订单号',
    user_id BIGINT NOT NULL COMMENT '用户ID',
    order_type VARCHAR(20) NOT NULL COMMENT '订单类型(HOTEL/FLIGHT/TICKET)',
    amount INT NOT NULL COMMENT '支付金额(分)',
    payment_method VARCHAR(20) NOT NULL COMMENT '支付方式(ALIPAY/WECHAT/UNION)',
    payment_channel VARCHAR(50) DEFAULT NULL COMMENT '支付渠道',
    transaction_id VARCHAR(100) DEFAULT NULL COMMENT '第三方交易号',
    status TINYINT(1) NOT NULL DEFAULT 0 COMMENT '状态(0-待支付,1-支付成功,2-支付失败,3-已退款)',
    paid_at DATETIME DEFAULT NULL COMMENT '支付时间',
    refund_at DATETIME DEFAULT NULL COMMENT '退款时间',
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (id),
    UNIQUE KEY uk_order_no (order_no),
    KEY idx_user (user_id),
    KEY idx_status (status),
    KEY idx_transaction (transaction_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='支付记录表';

-- 19. 系统配置表
CREATE TABLE t_system_config (
    id BIGINT NOT NULL AUTO_INCREMENT COMMENT '主键',
    config_key VARCHAR(100) NOT NULL COMMENT '配置键',
    config_value TEXT DEFAULT NULL COMMENT '配置值',
    description VARCHAR(500) DEFAULT NULL COMMENT '配置描述',
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '创建时间',
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP COMMENT '更新时间',
    PRIMARY KEY (id),
    UNIQUE KEY uk_config_key (config_key)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci COMMENT='系统配置表';

-- 创建视图：用户统计信息
CREATE VIEW v_user_stats AS
SELECT 
    u.id,
    u.username,
    u.nickname,
    u.avatar,
    COUNT(DISTINCT g.id) as guide_count,
    COUNT(DISTINCT p.id) as post_count,
    COUNT(DISTINCT f1.follower_id) as follower_count,
    COUNT(DISTINCT f2.following_id) as following_count
FROM t_user u
LEFT JOIN t_guide g ON u.id = g.author_id AND g.status = 1
LEFT JOIN t_post p ON u.id = p.author_id AND p.status = 1
LEFT JOIN t_user_follow f1 ON u.id = f1.following_id
LEFT JOIN t_user_follow f2 ON u.id = f2.follower_id
WHERE u.status = 1
GROUP BY u.id, u.username, u.nickname, u.avatar;

-- 创建视图：热门攻略
CREATE VIEW v_hot_guides AS
SELECT 
    g.id,
    g.title,
    g.summary,
    g.cover,
    g.view_count,
    g.like_count,
    g.comment_count,
    u.nickname as author_name,
    u.avatar as author_avatar,
    d.name as destination_name,
    g.created_at
FROM t_guide g
LEFT JOIN t_user u ON g.author_id = u.id
LEFT JOIN t_destination d ON g.destination_id = d.id
WHERE g.status = 1
ORDER BY (g.view_count * 0.3 + g.like_count * 0.4 + g.comment_count * 0.3) DESC;

-- 创建视图：热门动态
CREATE VIEW v_hot_posts AS
SELECT 
    p.id,
    p.content,
    p.images,
    p.location,
    p.like_count,
    p.comment_count,
    p.share_count,
    u.nickname as author_name,
    u.avatar as author_avatar,
    p.created_at
FROM t_post p
LEFT JOIN t_user u ON p.author_id = u.id
WHERE p.status = 1
ORDER BY (p.like_count * 0.4 + p.comment_count * 0.3 + p.share_count * 0.3) DESC;
