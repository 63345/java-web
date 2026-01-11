-- 测试数据脚本
-- 注意：密码为明文存储（项目未实现密码加密）

USE taobao_simple;

-- 插入运营商（管理员）账号
INSERT INTO user (username, password, role, email, phone, status) VALUES
('admin', 'admin123', 'ADMIN', 'admin@taobao.com', '13800000001', 1);

-- 插入店铺账号
INSERT INTO user (username, password, role, email, phone, status) VALUES
('shop1', 'shop123', 'SHOP', 'shop1@taobao.com', '13800000002', 1),
('shop2', 'shop123', 'SHOP', 'shop2@taobao.com', '13800000003', 1);

-- 插入店铺信息（关联店铺账号）
INSERT INTO shop (owner_id, name, description, status) VALUES
(2, '测试店铺1', '这是一个测试店铺，主要销售电子产品', 'NORMAL'),
(3, '测试店铺2', '这是一个测试店铺，主要销售服装', 'NORMAL');

-- 插入顾客账号
INSERT INTO user (username, password, role, email, phone, status) VALUES
('customer1', '123456', 'CUSTOMER', 'customer1@test.com', '13800000004', 1),
('customer2', '123456', 'CUSTOMER', 'customer2@test.com', '13800000005', 1);

-- 插入商品分类
INSERT INTO category (name, parent_id) VALUES
('电子产品', NULL),
('服装', NULL),
('手机', 1),
('电脑', 1),
('男装', 2),
('女装', 2);

-- 插入测试商品
INSERT INTO product (shop_id, category_id, name, price, stock, description, main_image, status, sales_volume) VALUES
(1, 3, 'iPhone 15 Pro', 7999.00, 50, '最新款iPhone，性能强劲', 'https://via.placeholder.com/300x300?text=iPhone15', 'ON_SALE', 0),
(1, 4, 'MacBook Pro 14寸', 14999.00, 30, '专业级笔记本电脑', 'https://via.placeholder.com/300x300?text=MacBook', 'ON_SALE', 0),
(2, 5, '男士T恤', 99.00, 200, '纯棉材质，舒适透气', 'https://via.placeholder.com/300x300?text=T-Shirt', 'ON_SALE', 0),
(2, 6, '女士连衣裙', 299.00, 100, '时尚优雅，适合多种场合', 'https://via.placeholder.com/300x300?text=Dress', 'ON_SALE', 0);

