# 功能完成情况分析与Git协作策略

## 一、各成员功能完成情况

### 成员1：项目经理 & 用户权限模块负责人

#### ✅ 已完成功能
1. **用户注册/登录/退出** - `AuthServlet.java`
   - 登录功能 ✓
   - 注册功能 ✓
   - 退出功能 ✓
   - Session管理 ✓

2. **基础权限检查** - 各Servlet中已实现
   - AdminServlet: 运营商权限检查 ✓
   - ShopAdminServlet: 店铺权限检查 ✓
   - UserCenterServlet: 登录检查 ✓

#### ❌ 待完成功能
1. **RBAC权限过滤器（Filter）**
   - 需要创建：`PermissionFilter.java` 或 `AuthFilter.java`
   - 统一权限拦截，避免在每个Servlet中重复检查
   - 配置在 `web.xml` 中

2. **个人信息管理**
   - 用户信息修改（修改邮箱、手机号等）
   - 密码修改功能
   - 在 `UserCenterServlet` 或新建 `UserProfileServlet` 中实现

3. **店铺入驻申请功能**
   - 店铺注册申请页面
   - 店铺信息提交（名称、描述、logo等）
   - 在 `ShopService` 中添加 `applyShop()` 方法

4. **用户状态管理增强**
   - 用户封禁/解封功能（AdminService已有，但需要完善）

---

### 成员2：商品展示与搜索模块负责人

#### ✅ 已完成功能
1. **商品展示**
   - 商品列表 `ProductServlet.list()` ✓
   - 商品详情 `ProductServlet.showDetail()` ✓
   - 分类浏览 `ProductServlet.listByCategory()` ✓

2. **搜索功能**
   - 关键词搜索 ✓
   - 分类筛选 ✓
   - 价格区间搜索 ✓
   - `ProductService.advancedSearch()` ✓

3. **评价系统展示**
   - 商品评价列表展示 ✓
   - 评价详情显示 ✓

#### ❌ 待完成功能
1. **分页查询**
   - 商品列表分页（当前是全部加载）
   - 需要修改 `ProductDao.listOnSaleProducts()` 支持分页
   - 前端 `product_list.jsp` 添加分页控件

2. **搜索优化**
   - 搜索关键词高亮
   - 搜索结果排序（价格、销量、时间）
   - 搜索历史记录（可选）

3. **图片展示优化**
   - 图片懒加载
   - 图片轮播（商品详情页）

---

### 成员3：店铺与商品管理模块负责人

#### ✅ 已完成功能
1. **商品管理**
   - 商品创建 `ShopAdminServlet.createProduct()` ✓
   - 商品更新 `ShopAdminServlet.updateProduct()` ✓
   - 商品上架/下架（通过status字段）✓

2. **订单处理**
   - 订单查看 ✓
   - 订单发货 `ShopAdminServlet.shipOrder()` ✓

3. **图片上传**
   - `UploadServlet.java` ✓

#### ❌ 待完成功能
1. **店铺入驻申请**
   - 店铺注册页面（`shop_register.jsp`）
   - 店铺信息提交功能
   - 在 `ShopService` 中添加 `createShop()` 方法

2. **店铺信息管理**
   - 店铺信息修改（名称、描述、logo）
   - 在 `ShopAdminServlet` 中添加 `updateShop()` 方法
   - 店铺信息展示页面

3. **CKEditor富文本编辑器**
   - 商品描述使用富文本编辑器
   - 在 `shop_admin.jsp` 中集成CKEditor
   - 商品详情页展示富文本内容

4. **店铺统计报表**
   - 店铺订单统计
   - 店铺销售额统计
   - 热销商品统计
   - 在 `ShopService` 中添加统计方法

5. **商品库存管理**
   - 库存预警
   - 批量修改库存

6. **订单退款处理**
   - 退款申请查看
   - 退款审核功能

---

### 成员4：购物流程与订单模块负责人

#### ✅ 已完成功能
1. **购物车系统**
   - 添加商品 `CartServlet.add()` ✓
   - 删除商品 `CartServlet.remove()` ✓
   - 购物车展示 `CartServlet.showCart()` ✓
   - Session存储 ✓

2. **订单流程**
   - 创建订单 `OrderServlet.create()` ✓
   - 支付模拟 `OrderServlet.pay()` ✓
   - 确认收货 `OrderServlet.receive()` ✓

3. **物流信息**
   - 物流查看 `UserCenterServlet` ✓
   - 物流信息展示 ✓

4. **评价功能**
   - 评价提交 `EvaluationServlet` ✓

5. **个人订单管理**
   - 订单列表 `UserCenterServlet` ✓

#### ❌ 待完成功能
1. **购物车数量修改**
   - 修改购物车商品数量（当前只能添加和删除）
   - 在 `CartServlet` 中添加 `update()` 方法

2. **订单退款功能**
   - 退款申请提交
   - 退款状态查询
   - 在 `OrderService` 中添加退款相关方法

3. **支付流程优化**
   - 支付页面美化
   - 支付超时处理
   - 支付失败重试

4. **订单状态流转完善**
   - 订单取消功能
   - 订单状态详细展示

---

## 二、Git协作策略

### 2.1 分支策略

```
main (主分支，稳定版本)
├── member1-auth (成员1的权限模块分支)
├── member2-product (成员2的商品展示分支)
├── member3-shop (成员3的店铺管理分支)
└── member4-order (成员4的购物流程分支)
```

### 2.2 文件分配方案（避免冲突）

#### 成员1（用户权限模块）专属文件
```
src/com.taobao/web/
  ├── AuthServlet.java          [成员1] - 登录注册
  ├── PermissionFilter.java     [成员1] - 新建，权限过滤器
  └── UserProfileServlet.java   [成员1] - 新建，个人信息管理

src/com.taobao/service/
  └── UserService.java          [成员1] - 用户服务

src/com.taobao/dao/
  └── UserDao.java              [成员1] - 用户数据访问

web/
  ├── login.jsp                 [成员1] - 登录页面
  ├── register.jsp              [成员1] - 注册页面
  └── user_profile.jsp          [成员1] - 新建，个人信息页面

web/WEB-INF/web.xml             [共享] - 需要协调添加Filter配置
```

#### 成员2（商品展示搜索）专属文件
```
src/com.taobao/web/
  └── ProductServlet.java       [成员2] - 商品展示和搜索

src/com.taobao/service/
  ├── ProductService.java       [成员2] - 商品服务
  └── CategoryService.java      [成员2] - 分类服务

src/com.taobao/dao/
  ├── ProductDao.java           [成员2] - 商品数据访问
  └── CategoryDao.java          [成员2] - 分类数据访问

web/
  ├── index.jsp                 [成员2] - 主页
  ├── product_list.jsp          [成员2] - 商品列表
  └── product_detail.jsp        [成员2] - 商品详情
```

#### 成员3（店铺管理）专属文件
```
src/com.taobao/web/
  ├── ShopAdminServlet.java     [成员3] - 店铺后台管理
  └── UploadServlet.java        [成员3] - 文件上传

src/com.taobao/service/
  └── ShopService.java          [成员3] - 店铺服务

src/com.taobao/dao/
  └── ShopDao.java              [成员3] - 店铺数据访问

web/
  ├── shop_admin.jsp            [成员3] - 店铺后台页面
  └── shop_register.jsp         [成员3] - 新建，店铺注册页面
```

#### 成员4（购物流程）专属文件
```
src/com.taobao/web/
  ├── CartServlet.java          [成员4] - 购物车
  ├── OrderServlet.java         [成员4] - 订单处理
  ├── EvaluationServlet.java    [成员4] - 评价
  └── UserCenterServlet.java   [成员4] - 个人中心

src/com.taobao/service/
  ├── OrderService.java         [成员4] - 订单服务
  └── EvaluationService.java    [成员4] - 评价服务

src/com.taobao/dao/
  ├── OrderDao.java             [成员4] - 订单数据访问
  ├── OrderItemDao.java         [成员4] - 订单项数据访问
  ├── LogisticsDao.java         [成员4] - 物流数据访问
  └── EvaluationDao.java        [成员4] - 评价数据访问

web/
  ├── cart.jsp                  [成员4] - 购物车页面
  ├── order_success.jsp         [成员4] - 订单成功页面
  ├── pay_result.jsp            [成员4] - 支付结果页面
  ├── receive_result.jsp        [成员4] - 收货结果页面
  └── user_center.jsp           [成员4] - 个人中心页面
```

#### 共享文件（需要协调）
```
src/com.taobao/common/
  ├── DBUtil.java               [共享] - 数据库工具类（一般不改）
  └── CharacterEncodingFilter.java [共享] - 编码过滤器（已完成）

src/com.taobao/model/            [共享] - 数据模型（需要协调修改）
  ├── User.java                  [成员1主要使用]
  ├── Product.java               [成员2主要使用]
  ├── Shop.java                  [成员3主要使用]
  ├── Order.java                 [成员4主要使用]
  └── ...其他模型

src/com.taobao/web/
  └── AdminServlet.java          [成员1] - 运营商后台（但可能用到其他模块数据）

web/WEB-INF/
  └── web.xml                    [共享] - 需要协调添加配置

pom.xml                          [共享] - 依赖管理（需要协调）
```

---

## 三、Git工作流程

### 3.1 初始化仓库（项目经理执行）

```bash
# 1. 初始化Git仓库
git init
git add .
git commit -m "初始项目代码"

# 2. 创建主分支
git branch -M main

# 3. 创建各成员分支
git checkout -b member1-auth
git checkout -b member2-product
git checkout -b member3-shop
git checkout -b member4-order

# 4. 推送到远程仓库（如果使用GitHub/Gitee）
git remote add origin <仓库地址>
git push -u origin main
git push -u origin member1-auth
git push -u origin member2-product
git push -u origin member3-shop
git push -u origin member4-order
```

### 3.2 日常开发流程

#### 每个成员的工作流程：

```bash
# 1. 切换到自己的分支
git checkout member1-auth  # 成员1
# git checkout member2-product  # 成员2
# git checkout member3-shop     # 成员3
# git checkout member4-order     # 成员4

# 2. 拉取最新代码（每天开始工作前）
git pull origin main
git merge main  # 合并main分支的最新代码到自己的分支

# 3. 开发功能
# ... 编写代码 ...

# 4. 提交代码（频繁提交，小步快跑）
git add <自己的专属文件>
git commit -m "feat: 添加权限过滤器功能"

# 5. 推送到自己的分支
git push origin member1-auth

# 6. 功能完成后，合并到main分支
git checkout main
git pull origin main
git merge member1-auth
git push origin main
```

### 3.3 避免冲突的规则

#### ✅ 推荐做法：

1. **只修改自己的专属文件**
   - 成员1只修改 `AuthServlet.java`, `UserService.java` 等
   - 成员2只修改 `ProductServlet.java`, `ProductService.java` 等
   - 成员3只修改 `ShopAdminServlet.java`, `ShopService.java` 等
   - 成员4只修改 `CartServlet.java`, `OrderServlet.java` 等

2. **修改共享文件前先沟通**
   - 修改 `web.xml` 前在群里说明
   - 修改 `pom.xml` 前在群里说明
   - 修改 Model 类前先沟通

3. **使用功能分支**
   - 每个功能创建一个小的功能分支
   - 功能完成后合并到自己的主分支
   - 最后合并到 main

4. **频繁同步**
   - 每天开始工作前：`git pull origin main`
   - 每天结束工作前：提交并推送自己的代码

#### ❌ 避免的做法：

1. **不要直接修改 main 分支**
2. **不要修改其他成员的专属文件**
3. **不要在同一个文件中同时修改**
4. **不要长时间不提交代码**

### 3.4 处理冲突的方法

如果遇到冲突（虽然尽量避免）：

```bash
# 1. 拉取最新代码
git pull origin main

# 2. 如果有冲突，Git会提示
# 3. 打开冲突文件，手动解决冲突
# 冲突标记：
# <<<<<<< HEAD
# 你的代码
# =======
# 其他人的代码
# >>>>>>> main

# 4. 解决冲突后
git add <冲突文件>
git commit -m "fix: 解决合并冲突"
git push origin <你的分支>
```

---

## 四、具体任务分配

### 成员1任务清单
- [ ] 创建 `PermissionFilter.java` 权限过滤器
- [ ] 在 `web.xml` 中配置权限过滤器
- [ ] 创建 `UserProfileServlet.java` 个人信息管理
- [ ] 创建 `user_profile.jsp` 个人信息页面
- [ ] 实现密码修改功能
- [ ] 实现店铺入驻申请功能（与成员3协调）

### 成员2任务清单
- [ ] 实现商品列表分页功能
- [ ] 在 `ProductDao` 中添加分页查询方法
- [ ] 在 `product_list.jsp` 中添加分页控件
- [ ] 实现搜索关键词高亮
- [ ] 实现搜索结果排序功能
- [ ] 优化商品图片展示（懒加载）

### 成员3任务清单
- [ ] 创建店铺注册申请功能
- [ ] 创建 `shop_register.jsp` 页面
- [ ] 在 `ShopService` 中添加 `createShop()` 方法
- [ ] 实现店铺信息修改功能
- [ ] 在 `shop_admin.jsp` 中集成CKEditor
- [ ] 实现店铺统计报表功能
- [ ] 实现订单退款处理功能

### 成员4任务清单
- [ ] 实现购物车数量修改功能
- [ ] 在 `CartServlet` 中添加 `update()` 方法
- [ ] 实现订单退款申请功能
- [ ] 优化支付流程页面
- [ ] 实现订单取消功能
- [ ] 完善订单状态展示

---

## 五、代码提交规范

### 提交信息格式

```
<type>: <description>

[可选：详细说明]
```

**Type类型：**
- `feat`: 新功能
- `fix`: 修复bug
- `docs`: 文档更新
- `style`: 代码格式调整
- `refactor`: 代码重构
- `test`: 测试相关
- `chore`: 构建/工具相关

**示例：**
```bash
git commit -m "feat: 添加权限过滤器功能"
git commit -m "fix: 修复购物车数量更新问题"
git commit -m "docs: 更新README文档"
```

---

## 六、每日站会建议

建议每天开始工作前，在群里同步：
1. 昨天完成了什么
2. 今天计划做什么
3. 遇到了什么问题
4. 是否需要其他成员协助

---

## 七、紧急情况处理

如果某个成员需要紧急修改共享文件：
1. 在群里@所有人说明情况
2. 等待其他成员确认
3. 快速修改并提交
4. 通知其他成员拉取最新代码

---

## 八、总结

通过以上策略，可以最大程度避免文件冲突：
- ✅ 每个成员有明确的文件归属
- ✅ 共享文件修改前需要沟通
- ✅ 使用分支开发，定期合并
- ✅ 频繁同步代码

**记住：沟通是避免冲突的最好方法！**

