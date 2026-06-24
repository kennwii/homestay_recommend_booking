-- ============================================
-- 修复乱码：清空并重新插入种子数据
-- ============================================

SET FOREIGN_KEY_CHECKS = 0;

-- 清理数据
TRUNCATE TABLE homestay_amenity;
TRUNCATE TABLE homestay_images;
TRUNCATE TABLE homestay_availability;
TRUNCATE TABLE homestay_audit_logs;
TRUNCATE TABLE user_favorites;
TRUNCATE TABLE orders;
TRUNCATE TABLE reviews;
TRUNCATE TABLE review_images;
DELETE FROM homestays;
DELETE FROM users;

SET FOREIGN_KEY_CHECKS = 1;

-- ============================================
-- 插入用户（密码均为: 123456）
-- ============================================
INSERT INTO users (id, username, email, password, role, enabled, created_at, updated_at, verification_status, real_name)
VALUES
(1, 'host1', 'host1@test.com', '$2a$10$oMeaCXPR2aItuzgcxsCEhOE1GWjakAlO87xZyyTjmfzFaTrZpDsD6', 'ROLE_HOST', 1, NOW(), NOW(), 'VERIFIED', '房东一号'),
(2, 'host2', 'host2@test.com', '$2a$10$oMeaCXPR2aItuzgcxsCEhOE1GWjakAlO87xZyyTjmfzFaTrZpDsD6', 'ROLE_HOST', 1, NOW(), NOW(), 'VERIFIED', '房东二号'),
(3, 'user1', 'user1@test.com', '$2a$10$oMeaCXPR2aItuzgcxsCEhOE1GWjakAlO87xZyyTjmfzFaTrZpDsD6', 'ROLE_USER', 1, NOW(), NOW(), 'VERIFIED', '普通用户一号');

-- ============================================
-- 插入房源（5个基础 + 10个扩展）
-- ============================================
INSERT INTO homestays (id, title, type, price, status, max_guests, min_nights, province_code, city_code, district_code, address_detail, description, owner_id, auto_confirm, cover_image, featured, created_at, updated_at)
VALUES
(1, '杭州西湖·断桥残雪湖景房', '整套公寓', 688.00, 'ACTIVE', 2, 1, '330000', '330100', '330106', '西湖区北山街1号', '推窗即见西湖，步行可达断桥', 1, 1, 'https://images.unsplash.com/photo-1502672260266-1c1ef2d93688?w=800', 1, NOW(), NOW()),
(2, '成都太古里·繁华里Loft', '复式住宅', 458.00, 'ACTIVE', 4, 1, '510000', '510100', '510104', '锦江区中纱帽街', '现代简约风格，俯瞰太古里夜景', 2, 1, 'https://images.unsplash.com/photo-1493809842364-78817add7ffb?w=800', 1, NOW(), NOW()),
(3, '大理古城·苍山下小院', '家庭旅馆', 299.00, 'ACTIVE', 3, 2, '530000', '532900', '532901', '大理市古城南门', '阳光充足的小院，可以看苍山雪', 1, 1, 'https://images.unsplash.com/photo-1505691938895-1758d7dde511?w=800', 0, NOW(), NOW()),
(4, '上海武康路·老洋房露台房', '洋房', 888.00, 'ACTIVE', 2, 1, '310000', '310100', '310104', '徐汇区武康路100号', '体验旧上海的风情，带超大私家露台', 1, 1, 'https://images.unsplash.com/photo-1512917774080-9991f1c4c750?w=800', 1, NOW(), NOW()),
(5, '北京三里屯·潮流艺术公寓', '整套公寓', 750.00, 'ACTIVE', 2, 1, '110000', '110100', '110105', '朝阳区工体北路', '波普艺术装修，极速Wi-Fi', 2, 1, 'https://images.unsplash.com/photo-1536376074432-cd42da8544af?w=800', 0, NOW(), NOW());

INSERT INTO homestays (title, type, price, status, max_guests, min_nights, max_nights,
    province_text, city_text, district_text, address_detail, province_code, city_code, district_code,
    description, cover_image, owner_id, featured, auto_confirm, check_in_time, check_out_time,
    cancel_policy_type, house_rules, latitude, longitude, created_at, updated_at)
VALUES
('鼓浪屿海边别墅', '整套房子', 888.00, 'ACTIVE', 10, 2, 14,
 '福建省', '厦门市', '思明区', '鼓浪屿晃岩路66号', '350200', '350200', '350203',
 '独栋海边别墅，带花园和露台。步行5分钟到海边，听浪声入睡。',
 'https://picsum.photos/seed/homestay6/800/600', 1, true, true, '14:00', '12:00',
 2, '请勿在室内吸烟', 24.4461, 118.0630, NOW(), NOW()),

('珠江新城现代公寓', '整套房子', 458.00, 'ACTIVE', 3, 1, 30,
 '广东省', '广州市', '天河区', '珠江东路128号', '440000', '440100', '440106',
 '广州CBD核心位置，地铁上盖。夜景超美，购物娱乐便利。',
 'https://picsum.photos/seed/homestay7/800/600', 1, false, true, '15:00', '11:00',
 1, NULL, 23.1195, 113.3213, NOW(), NOW()),

('园林旁古色古香宅院', '整套房子', 428.00, 'ACTIVE', 6, 1, 7,
 '江苏省', '苏州市', '姑苏区', '平江路108号', '320500', '320500', '320508',
 '紧邻拙政园，苏式园林风格。感受江南水乡的诗意生活。',
 'https://picsum.photos/seed/homestay8/800/600', 1, true, true, '14:00', '12:00',
 2, '请勿在室内大声喧哗', 31.3236, 120.6253, NOW(), NOW()),

('秦淮河畔夜景公寓', '整套房子', 358.00, 'ACTIVE', 4, 1, 10,
 '江苏省', '南京市', '秦淮区', '秦淮河畔小区', '320100', '320100', '320104',
 '窗外就是秦淮河夜景，步行可达夫子庙。房间温馨舒适。',
 'https://picsum.photos/seed/homestay9/800/600', 1, false, true, '14:00', '12:00',
 1, NULL, 32.0415, 118.7881, NOW(), NOW()),

('青岛金沙滩度假屋', '整套房子', 498.00, 'ACTIVE', 8, 3, 14,
 '山东省', '青岛市', '黄岛区', '金沙滩路288号', '370200', '370200', '370211',
 '距离金沙滩步行3分钟，适合家庭度假。厨房可做饭，提供海鲜加工服务。',
 'https://picsum.photos/seed/homestay10/800/600', 1, true, true, '15:00', '10:00',
 2, '禁止在室内吸烟', 35.8966, 120.0913, NOW(), NOW()),

('洪崖洞江景房', '整套房子', 378.00, 'ACTIVE', 4, 1, 7,
 '重庆市', '重庆市', '渝中区', '嘉滨路199号', '500000', '500100', '500103',
 '正对洪崖洞，夜景绝佳。楼下多条地铁线，交通四通八达。',
 'https://picsum.photos/seed/homestay11/800/600', 1, false, true, '14:00', '12:00',
 1, '山城爬坡较多，请注意安全', 29.5583, 106.5786, NOW(), NOW()),

('海棠湾独栋海景别墅', '整套房子', 1288.00, 'ACTIVE', 12, 3, 30,
 '海南省', '三亚市', '海棠区', '海棠湾度假区', '460000', '460200', '460203',
 '独栋海景别墅，带私人泳池。距离免税店5分钟车程。',
 'https://picsum.photos/seed/homestay12/800/600', 1, true, true, '15:00', '11:00',
 2, '请勿在泳池使用沐浴露等', 18.3958, 109.7457, NOW(), NOW()),

('大唐不夜城旁雅居', '整套房子', 298.00, 'ACTIVE', 5, 1, 7,
 '陕西省', '西安市', '雁塔区', '大唐不夜城小区', '610000', '610100', '610113',
 '紧邻大唐不夜城，步行可达大雁塔。房间古风装修，文化氛围浓厚。',
 'https://picsum.photos/seed/homestay13/800/600', 1, false, true, '14:00', '12:00',
 1, NULL, 34.2059, 108.9402, NOW(), NOW()),

('橘子洲头江景房', '整套房子', 328.00, 'ACTIVE', 4, 1, 7,
 '湖南省', '长沙市', '岳麓区', '橘子洲头小区', '430000', '430100', '430104',
 '俯瞰湘江，橘子洲头就在眼前。夜晚灯光秀美不胜收。',
 'https://picsum.photos/seed/homestay14/800/600', 1, false, true, '14:00', '12:00',
 1, NULL, 28.2283, 112.9388, NOW(), NOW()),

('东湖边温馨小屋', '整套房子', 268.00, 'ACTIVE', 4, 1, 14,
 '湖北省', '武汉市', '武昌区', '东湖路168号', '420000', '420100', '420106',
 '紧邻东湖绿道，空气清新。适合骑行、慢跑、赏湖景。',
 'https://picsum.photos/seed/homestay15/800/600', 1, false, true, '14:00', '12:00',
 1, NULL, 30.5489, 114.3671, NOW(), NOW());

-- ============================================
-- 插入房源图片
-- ============================================
INSERT INTO homestay_images (homestay_id, image_url)
VALUES
(1, 'https://images.unsplash.com/photo-1502672260266-1c1ef2d93688?w=800'),
(2, 'https://images.unsplash.com/photo-1493809842364-78817add7ffb?w=800'),
(3, 'https://images.unsplash.com/photo-1505691938895-1758d7dde511?w=800'),
(4, 'https://images.unsplash.com/photo-1512917774080-9991f1c4c750?w=800'),
(5, 'https://images.unsplash.com/photo-1536376074432-cd42da8544af?w=800');
