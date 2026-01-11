## 淘宝简化版课程设计（JSP + Servlet）

本项目完整实现课程要求的“四层 Web 结构”电商系统，覆盖运营商/店铺/顾客/浏览者等多角色场景，串起“搜索 → 购物车 → 下单 → 第三方支付 → 店铺发货（含物流） → 顾客收货 → 评价”的全流程，并提供富文本编辑、图片上传、ECharts 统计等辅助功能。

### 1. 技术栈与分层
- **表示层（View）**：JSP + HTML + CSS + Bootstrap + JSTL + CKEditor + ECharts
- **控制层（Controller）**：基于 `@WebServlet` 的 Servlet（Auth/Product/Cart/Order/Evaluation/UserCenter/ShopAdmin/Admin/Upload）
- **业务层（Service）**：`UserService / ProductService / OrderService / ShopService / AdminService / EvaluationService`
- **持久层（DAO + DB）**：JDBC + DAO 类 + MySQL（`sql/schema.sql`）

### 2. 目录结构
```text
大作业/
  README.md
  docs/
    course-doc-outline.md      # 课程文档与UML编写指南
  sql/
    schema.sql                 # 建库建表脚本
  src/com.taobao/
    common/DBUtil.java
    model/                     # User, Shop, Product, Order, OrderItem, CartItem, Evaluation, Logistics, Category
    dao/                       # UserDao, ProductDao, OrderDao, OrderItemDao, ShopDao, EvaluationDao, LogisticsDao
    service/                   # UserService, ProductService, OrderService, ShopService, AdminService, EvaluationService
    web/                       # 各角色 Servlet + 上传/统计接口
  web/
    index.jsp                  # 主页 + 搜索 + 入口导航
    login.jsp / register.jsp
    product_list.jsp / product_detail.jsp
    cart.jsp / order_success.jsp / pay_result.jsp / receive_result.jsp
    user_center.jsp            # 顾客订单、物流、评价
    shop_admin.jsp             # 店铺后台（CKEditor + 图片上传）
    admin_dashboard.jsp        # 运营商后台（ECharts 统计）
    WEB-INF/web.xml
```

### 3. 功能一览
| 角色 | 功能 |
| --- | --- |
| 一般浏览者 | 主页/搜索/商品详情浏览 |
| 顾客 | 注册登录、购物车、下单、模拟第三方支付、查看物流、确认收货、评价、个人中心 |
| 店铺 | 店铺资料、商品上/下架（富文本、图片上传）、订单查看与发货（录入物流） |
| 运营商 | 店铺/顾客管理（审核、封禁）、ECharts 报表（订单总量、成交额、热销榜） |

### 4. 快速运行
1. **导入数据库**：在 MySQL 执行 `sql/schema.sql`，默认库名 `taobao_simple`。  
2. **配置数据库连接**：修改 `src/com.taobao/common/DBUtil.java` 中的 URL/用户名/密码。  
3. **导入项目**：以 Dynamic Web Project 或 Maven Web 项目导入 IDEA/Eclipse，添加依赖：Servlet API、JSTL、mysql-connector-j。  
4. **部署**：配置 Tomcat（9+），设置 `web/` 为 WebContent，启动后访问 `http://localhost:8080/项目名/index.jsp`。  
5. **体验**：  
   - 管理后台：手动在 `user` 表插入 `role='ADMIN'` 用户；店铺用户 `role='SHOP'` 并在 `shop` 表关联。  
   - 顾客：注册/登录 → 浏览商品 → 加入购物车 → 提交订单 → 模拟支付 → 查看物流/评价。  
   - 店铺：`/shop-admin` 进行商品管理、发货；运营商：`/admin` 管理与统计。

### 5. 课程文档与UML
`docs/course-doc-outline.md` 给出了需求分析、概要/详细设计、测试、总结等章节模板，并列出了用例图/类图/时序图/ER 图的绘制建议，可直接照此撰写课程报告。


