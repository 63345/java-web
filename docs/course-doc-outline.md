# 课程文档与UML说明

本项目需要按照课程模板提交完整的软件工程文档，可参考以下结构：

## 1. 需求分析
- **项目背景与目标**：构建多角色的淘宝简化版电商系统。
- **用户角色与权限**：运营商、店铺、顾客、一般浏览者；描述各角色的用例。
- **功能需求**：按角色逐项列出功能，并配合用例图。
- **非功能需求**：性能、安全、可扩展性、易用性、可维护性。

## 2. 概要设计
- **系统架构**：四层结构（表示层、控制层、业务层、持久层）示意图。
- **模块划分**：前台模块（商品、购物车、订单、评价）、店铺后台模块、运营商后台模块。
- **主要业务流程**：货物买卖流程、店铺发货流程、评价流程（可用活动图/顺序描述）。

## 3. 详细设计
- **类图**：主要领域类（User、Shop、Product、Order、OrderItem、CartItem、Evaluation、Logistics）、Service/DAO 类之间的关系。
- **时序图**：建议绘制
  1. 顾客下单与支付；
  2. 店铺发货；
  3. 顾客确认收货与评价；
  4. 运营商查看统计报表。
- **数据库设计**：ER 图包含 user、shop、product、order/order_item、evaluation、logistics 等表；并提供字段说明表。
- **关键算法/接口**：订单状态流转、库存扣减策略、统计报表 SQL 说明、上传接口说明。

## 4. 系统实现
- **开发环境**：JDK 8+/Tomcat 9+/MySQL 8、JSP/Servlet、Bootstrap、JSTL、ECharts、CKEditor。
- **核心功能截图**：主页/搜索、商品详情、购物车、下单支付、店铺后台、运营商后台。
- **部署步骤**：导入 SQL、配置 `DBUtil`、部署到 Tomcat。

## 5. 测试
- **测试环境**：列出硬件/软件版本。
- **功能测试用例**：按模块列出测试用例表（编号、场景、输入、期望、结果）。
- **性能与安全测试**：如并发下单、异常输入、权限控制测试。

## 6. 总结与展望
- 完成情况、难点与解决方案。
- 可拓展方向：接入真实支付、引入微服务、增加推荐系统等。

---

### UML 建议说明
- **用例图**：
  - *运营商*：管理店铺、管理顾客、查看统计。
  - *店铺*：维护店铺信息、商品上/下架、订单发货、查看评价。
  - *顾客*：注册/登录、搜索浏览、购物车、下单、支付、确认收货、评价、查看物流。
  - *浏览者*：浏览、搜索。
- **类图**：可分层展示：
  - 领域实体：User、Shop、Product、Order、OrderItem、CartItem、Evaluation、Logistics。
  - 业务服务：UserService、ProductService、OrderService、ShopService、AdminService、EvaluationService。
  - 数据访问：UserDao、ProductDao、OrderDao、ShopDao、EvaluationDao、LogisticsDao。
- **时序图**：按照“顾客下单→支付→店铺发货→顾客收货→评价”分阶段绘制。
- **ER 图**：标明各表主键、外键关系及 1:N、1:1 关系。

> 可以使用 StarUML、PowerDesigner、Visual Paradigm 或 draw.io 绘制上述图，并将图片插入课程文档。



