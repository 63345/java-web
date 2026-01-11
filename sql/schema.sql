-- 淘宝简化版系统数据库结构（MySQL）
-- 建议数据库名称：taobao_simple

CREATE DATABASE IF NOT EXISTS taobao_simple
  DEFAULT CHARACTER SET utf8mb4
  COLLATE utf8mb4_general_ci;

USE taobao_simple;

-- 用户表：运营商 / 店铺用户 / 顾客
CREATE TABLE IF NOT EXISTS user (
  id           BIGINT PRIMARY KEY AUTO_INCREMENT,
  username     VARCHAR(50) NOT NULL UNIQUE,
  password     VARCHAR(100) NOT NULL,
  role         ENUM('ADMIN','SHOP','CUSTOMER') NOT NULL,
  email        VARCHAR(100),
  phone        VARCHAR(20),
  status       TINYINT NOT NULL DEFAULT 1, -- 1:正常,0:禁用
  create_time  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 顾客扩展信息
CREATE TABLE IF NOT EXISTS customer_info (
  user_id      BIGINT PRIMARY KEY,
  real_name    VARCHAR(50),
  gender       ENUM('M','F','U') DEFAULT 'U',
  address      VARCHAR(255),
  avatar       VARCHAR(255),
  CONSTRAINT fk_customer_user FOREIGN KEY (user_id) REFERENCES user(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 店铺表
CREATE TABLE IF NOT EXISTS shop (
  id           BIGINT PRIMARY KEY AUTO_INCREMENT,
  owner_id     BIGINT NOT NULL,
  name         VARCHAR(100) NOT NULL,
  description  TEXT,
  logo         VARCHAR(255),
  status       ENUM('PENDING','NORMAL','CLOSED') DEFAULT 'PENDING',
  create_time  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_shop_owner FOREIGN KEY (owner_id) REFERENCES user(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 商品分类
CREATE TABLE IF NOT EXISTS category (
  id           BIGINT PRIMARY KEY AUTO_INCREMENT,
  name         VARCHAR(100) NOT NULL,
  parent_id    BIGINT DEFAULT NULL,
  CONSTRAINT fk_category_parent FOREIGN KEY (parent_id) REFERENCES category(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 商品表
CREATE TABLE IF NOT EXISTS product (
  id            BIGINT PRIMARY KEY AUTO_INCREMENT,
  shop_id       BIGINT NOT NULL,
  category_id   BIGINT,
  name          VARCHAR(200) NOT NULL,
  price         DECIMAL(10,2) NOT NULL,
  stock         INT NOT NULL DEFAULT 0,
  description   TEXT,
  main_image    VARCHAR(255),
  status        ENUM('ON_SALE','OFF_SHELF') DEFAULT 'ON_SALE',
  sales_volume  INT NOT NULL DEFAULT 0,
  create_time   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_product_shop FOREIGN KEY (shop_id) REFERENCES shop(id),
  CONSTRAINT fk_product_category FOREIGN KEY (category_id) REFERENCES category(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 商品图片表
CREATE TABLE IF NOT EXISTS product_image (
  id           BIGINT PRIMARY KEY AUTO_INCREMENT,
  product_id   BIGINT NOT NULL,
  image_url    VARCHAR(255) NOT NULL,
  is_main      TINYINT NOT NULL DEFAULT 0,
  CONSTRAINT fk_product_image_product FOREIGN KEY (product_id) REFERENCES product(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 购物车表
CREATE TABLE IF NOT EXISTS cart_item (
  id           BIGINT PRIMARY KEY AUTO_INCREMENT,
  customer_id  BIGINT NOT NULL,
  product_id   BIGINT NOT NULL,
  quantity     INT NOT NULL DEFAULT 1,
  add_time     DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_cart_customer FOREIGN KEY (customer_id) REFERENCES user(id),
  CONSTRAINT fk_cart_product FOREIGN KEY (product_id) REFERENCES product(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 订单主表
CREATE TABLE IF NOT EXISTS `order` (
  id            BIGINT PRIMARY KEY AUTO_INCREMENT,
  order_no      VARCHAR(50) NOT NULL UNIQUE,
  customer_id   BIGINT NOT NULL,
  shop_id       BIGINT NOT NULL,
  total_amount  DECIMAL(10,2) NOT NULL,
  status        ENUM('WAIT_PAY','PAID','SHIPPED','RECEIVED','CANCELLED','COMMENTED') NOT NULL DEFAULT 'WAIT_PAY',
  address       VARCHAR(255) NOT NULL,
  pay_type      ENUM('ALIPAY','WECHAT','BALANCE') DEFAULT 'ALIPAY',
  create_time   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  pay_time      DATETIME,
  ship_time     DATETIME,
  receive_time  DATETIME,
  CONSTRAINT fk_order_customer FOREIGN KEY (customer_id) REFERENCES user(id),
  CONSTRAINT fk_order_shop FOREIGN KEY (shop_id) REFERENCES shop(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 订单明细
CREATE TABLE IF NOT EXISTS order_item (
  id             BIGINT PRIMARY KEY AUTO_INCREMENT,
  order_id       BIGINT NOT NULL,
  product_id     BIGINT NOT NULL,
  product_name   VARCHAR(200) NOT NULL,
  product_price  DECIMAL(10,2) NOT NULL,
  quantity       INT NOT NULL,
  subtotal       DECIMAL(10,2) NOT NULL,
  CONSTRAINT fk_order_item_order FOREIGN KEY (order_id) REFERENCES `order`(id),
  CONSTRAINT fk_order_item_product FOREIGN KEY (product_id) REFERENCES product(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 评价表
CREATE TABLE IF NOT EXISTS evaluation (
  id           BIGINT PRIMARY KEY AUTO_INCREMENT,
  order_id     BIGINT NOT NULL,
  product_id   BIGINT NOT NULL,
  customer_id  BIGINT NOT NULL,
  stars        INT NOT NULL,
  content      TEXT,
  create_time  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_eval_order FOREIGN KEY (order_id) REFERENCES `order`(id),
  CONSTRAINT fk_eval_product FOREIGN KEY (product_id) REFERENCES product(id),
  CONSTRAINT fk_eval_customer FOREIGN KEY (customer_id) REFERENCES user(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 物流信息表
CREATE TABLE IF NOT EXISTS logistics (
  id           BIGINT PRIMARY KEY AUTO_INCREMENT,
  order_id     BIGINT NOT NULL,
  company      VARCHAR(100),
  tracking_no  VARCHAR(100),
  status       ENUM('IN_TRANSIT','SIGNED') DEFAULT 'IN_TRANSIT',
  update_time  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_logistics_order FOREIGN KEY (order_id) REFERENCES `order`(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 简单访问日志（可选，用于统计）
CREATE TABLE IF NOT EXISTS visit_log (
  id           BIGINT PRIMARY KEY AUTO_INCREMENT,
  user_id      BIGINT,
  product_id   BIGINT,
  visit_time   DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_visit_user FOREIGN KEY (user_id) REFERENCES user(id),
  CONSTRAINT fk_visit_product FOREIGN KEY (product_id) REFERENCES product(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;



