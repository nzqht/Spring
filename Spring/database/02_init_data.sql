-- 初始化数据脚本
-- 为旅游应用数据库插入测试数据

USE travel_db;

-- 1. 插入用户数据
INSERT INTO t_user (username, password, nickname, avatar, email, phone, gender, role, status) VALUES
('admin', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iKTVEFDi', '管理员', 'https://example.com/avatar/admin.jpg', 'admin@travel.com', '13800138000', 1, 'ADMIN', 1),
('zhangsan', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iKTVEFDi', '张三', 'https://example.com/avatar/zhangsan.jpg', 'zhangsan@travel.com', '13800138001', 1, 'USER', 1),
('lisi', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iKTVEFDi', '李四', 'https://example.com/avatar/lisi.jpg', 'lisi@travel.com', '13800138002', 2, 'USER', 1),
('wangwu', '$2a$10$N.zmdr9k7uOCQb376NoUnuTJ8iAt6Z5EHsM8lE9lBOsl7iKTVEFDi', '王五', 'https://example.com/avatar/wangwu.jpg', 'wangwu@travel.com', '13800138003', 1, 'USER', 1);

-- 2. 插入目的地数据
INSERT INTO t_destination (name, country, province, city, type, cover, description, latitude, longitude, status) VALUES
('北京', '中国', '北京市', '北京市', 'CITY', 'https://example.com/beijing.jpg', '首都北京，历史文化名城', 39.9042, 116.4074, 1),
('上海', '中国', '上海市', '上海市', 'CITY', 'https://example.com/shanghai.jpg', '魔都上海，现代化国际大都市', 31.2304, 121.4737, 1),
('杭州', '中国', '浙江省', '杭州市', 'CITY', 'https://example.com/hangzhou.jpg', '人间天堂，西湖美景', 30.2741, 120.1551, 1),
('西湖', '中国', '浙江省', '杭州市', 'SCENIC', 'https://example.com/xihu.jpg', '杭州西湖，世界文化遗产', 30.2741, 120.1551, 1),
('故宫', '中国', '北京市', '北京市', 'SCENIC', 'https://example.com/gugong.jpg', '北京故宫，明清两代皇宫', 39.9163, 116.3972, 1),
('外滩', '中国', '上海市', '上海市', 'SCENIC', 'https://example.com/waitan.jpg', '上海外滩，万国建筑博览群', 31.2397, 121.4998, 1);

-- 3. 插入攻略数据
INSERT INTO t_guide (author_id, destination_id, title, summary, content, cover, tags, view_count, like_count, comment_count, status, is_featured) VALUES
(2, 1, '北京三日游攻略', '深度游览北京必去景点', '第一天：天安门广场-故宫-景山公园...', 'https://example.com/guide1.jpg', '北京,故宫,天安门,三日游', 1250, 89, 23, 1, 1),
(3, 2, '上海美食攻略', '魔都美食地图全攻略', '上海作为国际化大都市，汇聚了世界各地的美食...', 'https://example.com/guide2.jpg', '上海,美食,攻略', 980, 67, 15, 1, 1),
(4, 3, '杭州西湖一日游', '西湖十景一日游完', '西湖十景是杭州西湖的经典景观...', 'https://example.com/guide3.jpg', '杭州,西湖,一日游', 1560, 112, 34, 1, 1),
(2, 4, '西湖深度游', '西湖周边深度游览指南', '除了著名的西湖十景，西湖周边还有很多值得游览的地方...', 'https://example.com/guide4.jpg', '西湖,深度游,周边', 890, 45, 12, 1, 0);

-- 4. 插入动态数据
INSERT INTO t_post (author_id, content, images, location, like_count, comment_count, share_count, status) VALUES
(2, '今天去了故宫，太震撼了！红墙黄瓦，古色古香，每一砖每一瓦都诉说着历史的故事。', '["https://example.com/post1_1.jpg", "https://example.com/post1_2.jpg"]', '北京故宫', 45, 12, 8, 1),
(3, '上海外滩的夜景真的太美了！黄浦江两岸灯火辉煌，不愧是魔都！', '["https://example.com/post2_1.jpg"]', '上海外滩', 67, 18, 15, 1),
(4, '西湖的荷花开了，接天莲叶无穷碧，映日荷花别样红。', '["https://example.com/post3_1.jpg", "https://example.com/post3_2.jpg"]', '杭州西湖', 89, 25, 22, 1),
(2, '北京烤鸭真的名不虚传，皮脆肉嫩，配上甜面酱和黄瓜丝，绝了！', '["https://example.com/post4_1.jpg"]', '北京全聚德', 34, 9, 6, 1);

-- 5. 插入酒店数据
INSERT INTO t_hotel (name, city, address, latitude, longitude, star_level, rating, review_count, phone, description, facilities, images, status) VALUES
('北京饭店', '北京', '东城区东长安街33号', 39.9042, 116.4074, 5, 4.5, 1250, '010-65137766', '北京饭店是北京历史最悠久的豪华酒店之一', '["WiFi", "健身房", "游泳池", "商务中心", "停车场"]', '["https://example.com/hotel1_1.jpg", "https://example.com/hotel1_2.jpg"]', 1),
('上海和平饭店', '上海', '黄浦区南京东路20号', 31.2397, 121.4998, 5, 4.7, 980, '021-63216888', '上海和平饭店是外滩的标志性建筑', '["WiFi", "健身房", "游泳池", "商务中心", "停车场", "SPA"]', '["https://example.com/hotel2_1.jpg", "https://example.com/hotel2_2.jpg"]', 1),
('杭州西湖国宾馆', '杭州', '西湖区杨公堤18号', 30.2741, 120.1551, 5, 4.6, 756, '0571-87977988', '杭州西湖国宾馆坐落在西湖边，环境优美', '["WiFi", "健身房", "游泳池", "商务中心", "停车场", "SPA", "高尔夫"]', '["https://example.com/hotel3_1.jpg"]', 1);

-- 6. 插入房型数据
INSERT INTO t_room (hotel_id, room_type, room_size, capacity, bed_type, facilities, images, base_price, status) VALUES
(1, '豪华大床房', 45, 2, '大床', '["WiFi", "空调", "电视", "迷你吧", "保险箱"]', '["https://example.com/room1_1.jpg"]', 80000, 1),
(1, '豪华双床房', 50, 2, '双床', '["WiFi", "空调", "电视", "迷你吧", "保险箱"]', '["https://example.com/room1_2.jpg"]', 85000, 1),
(1, '总统套房', 120, 4, '大床+沙发床', '["WiFi", "空调", "电视", "迷你吧", "保险箱", "客厅", "厨房"]', '["https://example.com/room1_3.jpg"]', 200000, 1),
(2, '江景大床房', 40, 2, '大床', '["WiFi", "空调", "电视", "迷你吧", "保险箱", "江景"]', '["https://example.com/room2_1.jpg"]', 90000, 1),
(2, '江景双床房', 45, 2, '双床', '["WiFi", "空调", "电视", "迷你吧", "保险箱", "江景"]', '["https://example.com/room2_2.jpg"]', 95000, 1),
(3, '湖景大床房', 35, 2, '大床', '["WiFi", "空调", "电视", "迷你吧", "保险箱", "湖景"]', '["https://example.com/room3_1.jpg"]', 70000, 1),
(3, '湖景双床房', 40, 2, '双床', '["WiFi", "空调", "电视", "迷你吧", "保险箱", "湖景"]', '["https://example.com/room3_2.jpg"]', 75000, 1);

-- 7. 插入航班数据
INSERT INTO t_flight (flight_no, airline, depart_city, arrive_city, depart_airport, arrive_airport, depart_time, arrive_time, duration, aircraft_type, status) VALUES
('CA1801', '中国国际航空', '北京', '上海', '北京首都国际机场', '上海虹桥国际机场', '2024-01-15 08:00:00', '2024-01-15 10:30:00', 150, 'A320', 1),
('MU5102', '中国东方航空', '上海', '北京', '上海虹桥国际机场', '北京首都国际机场', '2024-01-15 14:00:00', '2024-01-15 16:30:00', 150, 'A321', 1),
('CA1803', '中国国际航空', '北京', '杭州', '北京首都国际机场', '杭州萧山国际机场', '2024-01-15 09:00:00', '2024-01-15 11:30:00', 150, 'A320', 1),
('MU5104', '中国东方航空', '杭州', '北京', '杭州萧山国际机场', '北京首都国际机场', '2024-01-15 15:00:00', '2024-01-15 17:30:00', 150, 'A321', 1);

-- 8. 插入舱位数据
INSERT INTO t_cabin (flight_id, cabin_class, cabin_name, price, stock, baggage_allowance, refund_rule) VALUES
(1, 'Y', '经济舱', 80000, 50, '20KG', '起飞前2小时可免费退改'),
(1, 'C', '商务舱', 200000, 10, '30KG', '起飞前24小时可免费退改'),
(1, 'F', '头等舱', 400000, 4, '40KG', '起飞前24小时可免费退改'),
(2, 'Y', '经济舱', 85000, 50, '20KG', '起飞前2小时可免费退改'),
(2, 'C', '商务舱', 210000, 10, '30KG', '起飞前24小时可免费退改'),
(3, 'Y', '经济舱', 75000, 50, '20KG', '起飞前2小时可免费退改'),
(3, 'C', '商务舱', 190000, 10, '30KG', '起飞前24小时可免费退改'),
(4, 'Y', '经济舱', 80000, 50, '20KG', '起飞前2小时可免费退改'),
(4, 'C', '商务舱', 200000, 10, '30KG', '起飞前24小时可免费退改');

-- 9. 插入景点数据
INSERT INTO t_attraction (name, city, address, latitude, longitude, category, rating, review_count, description, opening_hours, facilities, images, status) VALUES
('故宫博物院', '北京', '东城区景山前街4号', 39.9163, 116.3972, '历史文化', 4.8, 2560, '明清两代皇宫，世界文化遗产', '08:30-17:00', '["讲解器", "休息区", "商店", "餐厅"]', '["https://example.com/attraction1_1.jpg"]', 1),
('外滩', '上海', '黄浦区中山东一路', 31.2397, 121.4998, '城市景观', 4.6, 1890, '上海标志性景观，万国建筑博览群', '全天开放', '["观景台", "商店", "餐厅"]', '["https://example.com/attraction2_1.jpg"]', 1),
('西湖', '杭州', '西湖区龙井路1号', 30.2741, 120.1551, '自然风光', 4.7, 3240, '杭州西湖，世界文化遗产', '全天开放', '["游船", "自行车租赁", "商店", "餐厅"]', '["https://example.com/attraction3_1.jpg"]', 1);

-- 10. 插入票种数据
INSERT INTO t_ticket_type (attraction_id, name, description, price, original_price, stock, valid_days, min_advance_hours, refund_rule, status) VALUES
(1, '成人票', '故宫博物院成人门票', 6000, 6000, 1000, 1, 2, '不可退改', 1),
(1, '学生票', '故宫博物院学生门票（需学生证）', 3000, 6000, 500, 1, 2, '不可退改', 1),
(1, '老人票', '故宫博物院老人门票（60岁以上）', 3000, 6000, 300, 1, 2, '不可退改', 1),
(2, '外滩观光票', '外滩观光平台门票', 0, 0, 9999, 1, 0, '免费', 1),
(3, '西湖游船票', '西湖游船成人票', 5000, 5000, 200, 1, 1, '可退改', 1),
(3, '西湖自行车票', '西湖自行车租赁票', 2000, 2000, 100, 1, 0, '可退改', 1);

-- 11. 插入系统配置数据
INSERT INTO t_system_config (config_key, config_value, description) VALUES
('site_name', '旅游攻略平台', '网站名称'),
('site_description', '专业的旅游攻略分享平台', '网站描述'),
('max_upload_size', '10485760', '最大上传文件大小（字节）'),
('allowed_image_types', 'jpg,jpeg,png,gif', '允许的图片格式'),
('jwt_secret', 'travel_jwt_secret_key_2024', 'JWT密钥'),
('jwt_expire_hours', '720', 'JWT过期时间（小时）'),
('payment_timeout_minutes', '30', '支付超时时间（分钟）'),
('refund_deadline_hours', '24', '退款截止时间（小时）');
