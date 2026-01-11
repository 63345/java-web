package com.taobao.web;

import com.taobao.model.Shop;
import com.taobao.model.User;
import com.taobao.service.AdminService;
import com.taobao.service.ShopService;
import com.taobao.service.UserService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.math.BigDecimal;
import java.util.List;
import java.util.Map;

@WebServlet("/admin")
public class AdminServlet extends HttpServlet {

    private final AdminService adminService = new AdminService();
    private final ShopService shopService = new ShopService();
    private final UserService userService = new UserService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        User currentUser = (User) session.getAttribute("currentUser");
        if (currentUser == null || !"ADMIN".equals(currentUser.getRole())) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        String action = req.getParameter("action");
        if (action == null) {
            action = "dashboard";
        }

        switch (action) {
            case "dashboard":
                showDashboard(req, resp);
                break;
            case "shops":
                showShops(req, resp);
                break;
            case "shopDetail":
                showShopDetail(req, resp);
                break;
            case "customers":
                showCustomers(req, resp);
                break;
            case "customerDetail":
                showCustomerDetail(req, resp);
                break;
            case "addCustomer":
                showAddCustomer(req, resp);
                break;
            case "addShop":
                showAddShop(req, resp);
                break;
            case "searchUsers":
                searchUsers(req, resp);
                break;
            case "updateShop":
                updateShop(req, resp);
                break;
            case "updateUser":
                updateUser(req, resp);
                break;
            default:
                showDashboard(req, resp);
        }
    }

    private void showDashboard(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        User currentUser = (User) session.getAttribute("currentUser");

        Map<String, Object> stats = adminService.loadStatistics();
        List<Shop> pendingShops = adminService.listPendingShops();

        req.setAttribute("stats", stats);
        req.setAttribute("pendingShops", pendingShops);
        req.setAttribute("currentUser", currentUser);
        req.setAttribute("title", "仪表盘");
        req.setAttribute("active", "dashboard");
        req.setAttribute("contentPage", "/admin_dashboard_content.jsp");
        req.getRequestDispatcher("/admin_layout.jsp").forward(req, resp);
    }

    private void showShops(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        User currentUser = (User) session.getAttribute("currentUser");

        String status = req.getParameter("status");
        String keyword = req.getParameter("keyword");

        // 分页参数
        int page = 1;
        int pageSize = 10;
        String pageStr = req.getParameter("page");
        if (pageStr != null && !pageStr.isEmpty()) {
            try {
                page = Integer.parseInt(pageStr);
                if (page < 1) page = 1;
            } catch (NumberFormatException e) {
                page = 1;
            }
        }

        // 获取店铺列表
        List<Shop> shops;
        if (keyword != null && !keyword.trim().isEmpty()) {
            shops = adminService.searchShops(keyword, status);
            req.setAttribute("keyword", keyword);
        } else {
            if ("pending".equals(status)) {
                shops = adminService.listPendingShops();
            } else if (status != null && !status.isEmpty()) {
                shops = adminService.listShopsByStatus(status.toUpperCase());
            } else {
                shops = adminService.listAllShops();
            }
        }

        // 为每个店铺添加店主信息
        for (Shop shop : shops) {
            Shop detailedShop = adminService.getShopWithOwner(shop.getId());
            if (detailedShop != null) {
                shop.setOwnerName(detailedShop.getOwnerName());
                shop.setOwnerEmail(detailedShop.getOwnerEmail());
                shop.setOwnerPhone(detailedShop.getOwnerPhone());
                shop.setRejectReason(detailedShop.getRejectReason());
            }
        }

        // 分页处理
        int totalCount = shops.size();
        int totalPages = (int) Math.ceil((double) totalCount / pageSize);
        int start = (page - 1) * pageSize;
        int end = Math.min(start + pageSize, totalCount);

        List<Shop> pagedShops;
        if (start < totalCount) {
            pagedShops = shops.subList(start, end);
        } else {
            pagedShops = shops;
        }

        Map<String, Object> stats = adminService.loadStatistics();

        req.setAttribute("shops", pagedShops);
        req.setAttribute("stats", stats);
        req.setAttribute("status", status);
        req.setAttribute("currentUser", currentUser);
        req.setAttribute("page", page);
        req.setAttribute("totalPages", totalPages);
        req.setAttribute("totalCount", totalCount);
        req.setAttribute("title", "店铺管理");
        req.setAttribute("active", "shops");
        req.setAttribute("contentPage", "/admin_shops_content.jsp");
        req.getRequestDispatcher("/admin_layout.jsp").forward(req, resp);
    }

    private void showCustomers(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        User currentUser = (User) session.getAttribute("currentUser");

        String status = req.getParameter("status");
        String keyword = req.getParameter("keyword");

        // 分页参数
        int page = 1;
        int pageSize = 10;
        String pageStr = req.getParameter("page");
        if (pageStr != null && !pageStr.isEmpty()) {
            try {
                page = Integer.parseInt(pageStr);
                if (page < 1) page = 1;
            } catch (NumberFormatException e) {
                page = 1;
            }
        }

        // 获取顾客列表 - 使用修正后的逻辑
        List<User> customers;
        if (keyword != null && !keyword.trim().isEmpty()) {
            customers = adminService.searchCustomers(keyword);
            req.setAttribute("keyword", keyword);
        } else {
            if ("active".equals(status)) {
                customers = adminService.listCustomersByStatus(1);
            } else if ("inactive".equals(status)) {
                customers = adminService.listCustomersByStatus(0);
            } else {
                customers = adminService.listCustomers();
            }
        }

        // 为每个顾客添加统计信息
        for (User customer : customers) {
            Map<String, Object> userStats = adminService.getUserStats(customer.getId());

            // 设置默认值
            customer.setOrderCount(0);
            customer.setTotalSpent(BigDecimal.ZERO);

            if (userStats != null) {
                Object orderCountObj = userStats.get("totalOrders");
                Object totalSpentObj = userStats.get("totalSpent");

                if (orderCountObj != null) {
                    try {
                        customer.setOrderCount((Integer) orderCountObj);
                    } catch (Exception e) {
                        customer.setOrderCount(0);
                    }
                }

                if (totalSpentObj != null) {
                    try {
                        if (totalSpentObj instanceof Number) {
                            customer.setTotalSpent(new BigDecimal(totalSpentObj.toString()));
                        } else if (totalSpentObj instanceof String) {
                            customer.setTotalSpent(new BigDecimal((String) totalSpentObj));
                        }
                    } catch (Exception e) {
                        customer.setTotalSpent(BigDecimal.ZERO);
                    }
                }
            }
        }

        // 分页处理
        int totalCount = customers.size();
        int totalPages = (int) Math.ceil((double) totalCount / pageSize);
        int start = (page - 1) * pageSize;
        int end = Math.min(start + pageSize, totalCount);

        List<User> pagedCustomers;
        if (start < totalCount) {
            pagedCustomers = customers.subList(start, end);
        } else {
            pagedCustomers = customers;
        }

        Map<String, Object> stats = adminService.loadStatistics();

        req.setAttribute("customers", pagedCustomers);
        req.setAttribute("stats", stats);
        req.setAttribute("status", status);
        req.setAttribute("currentUser", currentUser);
        req.setAttribute("page", page);
        req.setAttribute("totalPages", totalPages);
        req.setAttribute("totalCount", totalCount);
        req.setAttribute("title", "顾客管理");
        req.setAttribute("active", "customers");
        req.setAttribute("contentPage", "/admin_customers_content.jsp");
        req.getRequestDispatcher("/admin_layout.jsp").forward(req, resp);
    }

    private void showShopDetail(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String shopIdStr = req.getParameter("shopId");
        if (shopIdStr != null && !shopIdStr.trim().isEmpty()) {
            try {
                Long shopId = Long.parseLong(shopIdStr);
                Shop shop = adminService.getShopWithOwner(shopId);
                if (shop != null) {
                    Map<String, Object> shopStats = adminService.getShopStats(shopId);

                    // 生成HTML内容
                    StringBuilder html = new StringBuilder();
                    html.append("<div class='row'>");

                    // 编辑按钮
                    html.append("<div class='col-12 mb-3'>");
                    html.append("<div class='d-flex justify-content-end'>");
                    html.append("<button class='btn btn-primary me-2' onclick='editShopInfo(").append(shopId).append(")'>");
                    html.append("<i class='fas fa-edit me-1'></i>编辑店铺信息");
                    html.append("</button>");
                    html.append("</div>");
                    html.append("</div>");

                    // 左侧店铺信息
                    html.append("<div class='col-md-6'>");
                    html.append("<div class='card mb-3'>");
                    html.append("<div class='card-header'><h5 class='mb-0'>店铺信息</h5></div>");
                    html.append("<div class='card-body'>");

                    if (shop.getLogo() != null && !shop.getLogo().isEmpty()) {
                        html.append("<div class='text-center mb-3'>");
                        html.append("<img src='").append(shop.getLogo()).append("' class='img-fluid rounded' style='max-height: 200px;' alt='店铺Logo'>");
                        html.append("</div>");
                    }

                    html.append("<table class='table table-borderless'>");
                    html.append("<tr><th width='30%'>店铺名称:</th><td><span id='shopNameView'>").append(shop.getName()).append("</span>");
                    html.append("<input type='text' id='shopNameEdit' class='form-control form-control-sm d-none' value='").append(shop.getName()).append("'></td></tr>");
                    html.append("<tr><th>店铺ID:</th><td>").append(shop.getId()).append("</td></tr>");
                    html.append("<tr><th>状态:</th><td><span id='shopStatusView'>");

                    String statusClass = "";
                    switch (shop.getStatus()) {
                        case "PENDING": statusClass = "badge bg-warning"; break;
                        case "NORMAL": statusClass = "badge bg-success"; break;
                        case "CLOSED": statusClass = "badge bg-danger"; break;
                        case "REJECTED": statusClass = "badge bg-secondary"; break;
                        default: statusClass = "badge bg-light text-dark";
                    }
                    html.append("<span class='").append(statusClass).append("'>").append(shop.getStatus()).append("</span>");
                    html.append("</span>");
                    html.append("<select id='shopStatusEdit' class='form-select form-select-sm d-none'>");
                    html.append("<option value='PENDING'").append("PENDING".equals(shop.getStatus()) ? " selected" : "").append(">待审核</option>");
                    html.append("<option value='NORMAL'").append("NORMAL".equals(shop.getStatus()) ? " selected" : "").append(">正常</option>");
                    html.append("<option value='CLOSED'").append("CLOSED".equals(shop.getStatus()) ? " selected" : "").append(">已关闭</option>");
                    html.append("<option value='REJECTED'").append("REJECTED".equals(shop.getStatus()) ? " selected" : "").append(">已拒绝</option>");
                    html.append("</select></td></tr>");

                    if (shop.getRejectReason() != null && !shop.getRejectReason().isEmpty()) {
                        html.append("<tr><th>拒绝原因:</th><td><span id='shopRejectReasonView'>").append(shop.getRejectReason()).append("</span>");
                        html.append("<input type='text' id='shopRejectReasonEdit' class='form-control form-control-sm d-none' value='").append(shop.getRejectReason()).append("'></td></tr>");
                    }

                    html.append("<tr><th>创建时间:</th><td>").append(shop.getCreateTime()).append("</td></tr>");
                    html.append("<tr><th>分类:</th><td><span id='shopCategoryView'>").append(shop.getCategory() != null ? shop.getCategory() : "未设置").append("</span>");
                    html.append("<select id='shopCategoryEdit' class='form-select form-select-sm d-none'>");
                    html.append("<option value='fashion'>服装服饰</option>");
                    html.append("<option value='electronics'>电子产品</option>");
                    html.append("<option value='home'>家居用品</option>");
                    html.append("<option value='beauty'>美妆护肤</option>");
                    html.append("<option value='food'>食品饮料</option>");
                    html.append("<option value='sports'>运动户外</option>");
                    html.append("<option value='books'>图书音像</option>");
                    html.append("<option value='others'>其他</option>");
                    html.append("</select>");
                    if (shop.getCategory() != null) {
                        html.append("<script>document.getElementById('shopCategoryEdit').value='").append(shop.getCategory()).append("';</script>");
                    }
                    html.append("</td></tr>");
                    html.append("</table>");

                    if (shop.getDescription() != null && !shop.getDescription().isEmpty()) {
                        html.append("<div class='mt-3'>");
                        html.append("<h6>店铺描述</h6>");
                        html.append("<div class='border rounded p-3 bg-light' id='shopDescriptionView'>").append(shop.getDescription()).append("</div>");
                        html.append("<textarea id='shopDescriptionEdit' class='form-control d-none' rows='3'>").append(shop.getDescription()).append("</textarea>");
                        html.append("</div>");
                    }

                    html.append("</div></div></div>");

                    // 右侧店主信息
                    html.append("<div class='col-md-6'>");
                    html.append("<div class='card mb-3'>");
                    html.append("<div class='card-header'><h5 class='mb-0'>店主信息</h5></div>");
                    html.append("<div class='card-body'>");
                    html.append("<table class='table table-borderless'>");
                    html.append("<tr><th width='30%'>店主ID:</th><td>").append(shop.getOwnerId()).append("</td></tr>");
                    html.append("<tr><th>用户名:</th><td>").append(shop.getOwnerName()).append("</td></tr>");
                    if (shop.getOwnerEmail() != null) {
                        html.append("<tr><th>邮箱:</th><td>").append(shop.getOwnerEmail()).append("</td></tr>");
                    }
                    if (shop.getOwnerPhone() != null) {
                        html.append("<tr><th>手机:</th><td>").append(shop.getOwnerPhone()).append("</td></tr>");
                    }
                    html.append("</table>");
                    html.append("</div></div>");

                    // 店铺统计数据
                    html.append("<div class='card'>");
                    html.append("<div class='card-header'><h5 class='mb-0'>店铺统计</h5></div>");
                    html.append("<div class='card-body'>");
                    html.append("<div class='row'>");
                    html.append("<div class='col-md-6 mb-3'>");
                    html.append("<div class='border rounded p-3 text-center'>");
                    html.append("<h6 class='text-muted'>总订单</h6>");
                    html.append("<h3 class='mb-0'>").append(shopStats.get("totalOrders")).append("</h3>");
                    html.append("</div></div>");

                    html.append("<div class='col-md-6 mb-3'>");
                    html.append("<div class='border rounded p-3 text-center'>");
                    html.append("<h6 class='text-muted'>总销售额</h6>");
                    html.append("<h3 class='mb-0 text-success'>￥").append(shopStats.get("totalSales")).append("</h3>");
                    html.append("</div></div>");

                    html.append("<div class='col-md-6 mb-3'>");
                    html.append("<div class='border rounded p-3 text-center'>");
                    html.append("<h6 class='text-muted'>总商品数</h6>");
                    html.append("<h3 class='mb-0'>").append(shopStats.get("totalProducts")).append("</h3>");
                    html.append("</div></div>");

                    html.append("<div class='col-md-6 mb-3'>");
                    html.append("<div class='border rounded p-3 text-center'>");
                    html.append("<h6 class='text-muted'>在售商品</h6>");
                    html.append("<h3 class='mb-0'>").append(shopStats.get("onsaleProducts")).append("</h3>");
                    html.append("</div></div>");

                    html.append("</div></div></div></div></div>");

                    // 编辑控制按钮
                    html.append("<div class='row mt-3 d-none' id='editControls'>");
                    html.append("<div class='col-12'>");
                    html.append("<div class='d-flex justify-content-end gap-2'>");
                    html.append("<button class='btn btn-secondary' onclick='cancelShopEdit()'>取消</button>");
                    html.append("<button class='btn btn-success' onclick='saveShopInfo(").append(shopId).append(")'>保存更改</button>");
                    html.append("</div>");
                    html.append("</div>");
                    html.append("</div>");

                    // 移除所有JavaScript代码，函数已在JSP页面中定义
                    // 只保留必要的内联脚本
                    html.append("<script>");
                    html.append("// 确保分类选择框默认值正确设置");
                    html.append("if (document.getElementById('shopCategoryEdit') && '").append(shop.getCategory() != null ? shop.getCategory() : "").append("') {");
                    html.append("  document.getElementById('shopCategoryEdit').value = '").append(shop.getCategory() != null ? shop.getCategory() : "").append("';");
                    html.append("}");
                    html.append("</script>");

                    resp.setContentType("text/html");
                    resp.getWriter().write(html.toString());
                    return;
                }
            } catch (NumberFormatException e) {
                // 无效的shopId
            }
        }
        resp.setContentType("text/html");
        resp.getWriter().write("<div class='alert alert-danger'>店铺信息加载失败</div>");
    }
    private void showCustomerDetail(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String userIdStr = req.getParameter("userId");
        if (userIdStr != null && !userIdStr.trim().isEmpty()) {
            try {
                Long userId = Long.parseLong(userIdStr);
                List<User> allCustomers = adminService.listCustomers();
                User customer = null;

                // 从列表中查找指定用户
                for (User user : allCustomers) {
                    if (user.getId().equals(userId)) {
                        customer = user;
                        break;
                    }
                }

                if (customer != null) {
                    Map<String, Object> userStats = adminService.getUserStats(userId);

                    // 生成HTML内容
                    StringBuilder html = new StringBuilder();
                    html.append("<div class='row'>");

                    // 编辑按钮
                    html.append("<div class='col-12 mb-3'>");
                    html.append("<div class='d-flex justify-content-end'>");
                    html.append("<button class='btn btn-primary me-2' onclick='editCustomerInfo(").append(userId).append(")'>");
                    html.append("<i class='fas fa-edit me-1'></i>编辑用户信息");
                    html.append("</button>");
                    html.append("</div>");
                    html.append("</div>");

                    // 左侧用户信息
                    html.append("<div class='col-md-6'>");
                    html.append("<div class='card mb-3'>");
                    html.append("<div class='card-header'><h5 class='mb-0'>用户信息</h5></div>");
                    html.append("<div class='card-body'>");

                    html.append("<div class='text-center mb-3'>");
                    html.append("<div class='customer-avatar mx-auto' style='width: 80px; height: 80px; font-size: 32px;'>");
                    html.append(customer.getUsername().substring(0, 1).toUpperCase());
                    html.append("</div>");
                    html.append("<h4 class='mt-3'><span id='customerUsernameView'>").append(customer.getUsername()).append("</span>");
                    html.append("<input type='text' id='customerUsernameEdit' class='form-control d-none' value='").append(customer.getUsername()).append("'></h4>");
                    html.append("</div>");

                    html.append("<table class='table table-borderless'>");
                    html.append("<tr><th width='30%'>用户ID:</th><td>").append(customer.getId()).append("</td></tr>");
                    html.append("<tr><th>邮箱:</th><td><span id='customerEmailView'>").append(customer.getEmail()).append("</span>");
                    html.append("<input type='email' id='customerEmailEdit' class='form-control form-control-sm d-none' value='").append(customer.getEmail()).append("'></td></tr>");

                    html.append("<tr><th>手机号:</th><td><span id='customerPhoneView'>").append(customer.getPhone() != null ? customer.getPhone() : "未设置").append("</span>");
                    html.append("<input type='tel' id='customerPhoneEdit' class='form-control form-control-sm d-none' value='").append(customer.getPhone() != null ? customer.getPhone() : "").append("'></td></tr>");

                    html.append("<tr><th>状态:</th><td><span id='customerStatusView'>");
                    if (customer.getStatus() == 1) {
                        html.append("<span class='badge bg-success'>活跃</span>");
                    } else {
                        html.append("<span class='badge bg-danger'>禁用</span>");
                    }
                    html.append("</span>");
                    html.append("<select id='customerStatusEdit' class='form-select form-select-sm d-none'>");
                    html.append("<option value='1'").append(customer.getStatus() == 1 ? " selected" : "").append(">活跃</option>");
                    html.append("<option value='0'").append(customer.getStatus() == 0 ? " selected" : "").append(">禁用</option>");
                    html.append("</select></td></tr>");

                    html.append("<tr><th>角色:</th><td><span id='customerRoleView'>");
                    if (customer.getRole() == null || customer.getRole().isEmpty()) {
                        html.append("<span class='badge bg-secondary'>未设置</span>");
                    } else if ("CUSTOMER".equals(customer.getRole())) {
                        html.append("<span class='badge bg-primary'>顾客</span>");
                    } else if ("SHOP".equals(customer.getRole())) {
                        html.append("<span class='badge bg-success'>店主</span>");
                    } else {
                        html.append("<span class='badge bg-info'>").append(customer.getRole()).append("</span>");
                    }
                    html.append("</span>");
                    html.append("<select id='customerRoleEdit' class='form-select form-select-sm d-none'>");
                    html.append("<option value='CUSTOMER'").append("CUSTOMER".equals(customer.getRole()) ? " selected" : "").append(">顾客</option>");
                    html.append("<option value='SHOP'").append("SHOP".equals(customer.getRole()) ? " selected" : "").append(">店主</option>");
                    html.append("</select></td></tr>");

                    html.append("<tr><th>注册时间:</th><td>").append(customer.getCreateTime()).append("</td></tr>");
                    html.append("</table>");
                    html.append("</div></div></div>");

                    // 右侧消费统计
                    html.append("<div class='col-md-6'>");
                    html.append("<div class='card mb-3'>");
                    html.append("<div class='card-header'><h5 class='mb-0'>消费统计</h5></div>");
                    html.append("<div class='card-body'>");
                    html.append("<div class='row'>");

                    html.append("<div class='col-md-6 mb-3'>");
                    html.append("<div class='border rounded p-3 text-center'>");
                    html.append("<h6 class='text-muted'>总订单数</h6>");
                    html.append("<h3 class='mb-0'>").append(userStats.get("totalOrders")).append("</h3>");
                    html.append("</div></div>");

                    html.append("<div class='col-md-6 mb-3'>");
                    html.append("<div class='border rounded p-3 text-center'>");
                    html.append("<h6 class='text-muted'>总消费额</h6>");
                    html.append("<h3 class='mb-0 text-success'>￥").append(userStats.get("totalSpent")).append("</h3>");
                    html.append("</div></div>");

                    html.append("<div class='col-md-4 mb-3'>");
                    html.append("<div class='border rounded p-3 text-center'>");
                    html.append("<h6 class='text-muted'>已支付</h6>");
                    html.append("<h5 class='mb-0'>").append(userStats.get("paidOrders")).append("</h5>");
                    html.append("</div></div>");

                    html.append("<div class='col-md-4 mb-3'>");
                    html.append("<div class='border rounded p-3 text-center'>");
                    html.append("<h6 class='text-muted'>已发货</h6>");
                    html.append("<h5 class='mb-0'>").append(userStats.get("shippedOrders")).append("</h5>");
                    html.append("</div></div>");

                    html.append("<div class='col-md-4 mb-3'>");
                    html.append("<div class='border rounded p-3 text-center'>");
                    html.append("<h6 class='text-muted'>已收货</h6>");
                    html.append("<h5 class='mb-0'>").append(userStats.get("receivedOrders")).append("</h5>");
                    html.append("</div></div>");

                    html.append("</div>");

                    // 订单历史
                    if (customer.getOrderCount() != null && customer.getOrderCount() > 0) {
                        html.append("<div class='mt-4'>");
                        html.append("<h6>订单历史</h6>");
                        html.append("<div class='border rounded p-3 bg-light'>");
                        html.append("<p>总订单数: <strong>").append(customer.getOrderCount()).append("</strong></p>");
                        html.append("<p>总消费额: <strong class='text-success'>￥").append(customer.getTotalSpent()).append("</strong></p>");
                        html.append("<p>平均订单金额: <strong>￥");
                        if (customer.getOrderCount() > 0) {
                            html.append(customer.getTotalSpent().divide(new BigDecimal(customer.getOrderCount()), 2, BigDecimal.ROUND_HALF_UP));
                        } else {
                            html.append("0.00");
                        }
                        html.append("</strong></p>");
                        html.append("</div></div>");
                    }

                    html.append("</div></div></div></div>");

                    // 编辑控制按钮
                    html.append("<div class='row mt-3 d-none' id='editControls'>");
                    html.append("<div class='col-12'>");
                    html.append("<div class='d-flex justify-content-end gap-2'>");
                    html.append("<button class='btn btn-secondary' onclick='cancelCustomerEdit()'>取消</button>");
                    html.append("<button class='btn btn-success' onclick='saveCustomerInfo(").append(userId).append(")'>保存更改</button>");
                    html.append("</div>");
                    html.append("</div>");
                    html.append("</div>");

                    // 移除所有JavaScript代码，函数已在JSP页面中定义
                    resp.setContentType("text/html");
                    resp.getWriter().write(html.toString());
                    return;
                }
            } catch (NumberFormatException e) {
                // 无效的userId
            }
        }
        resp.setContentType("text/html");
        resp.getWriter().write("<div class='alert alert-danger'>用户信息加载失败</div>");
    }

    private void showAddCustomer(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        User currentUser = (User) session.getAttribute("currentUser");

        req.setAttribute("currentUser", currentUser);
        req.getRequestDispatcher("/admin_add_customer.jsp").forward(req, resp);
    }

    private void showAddShop(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        User currentUser = (User) session.getAttribute("currentUser");

        req.setAttribute("currentUser", currentUser);
        req.getRequestDispatcher("/admin_add_shop.jsp").forward(req, resp);
    }

    private void searchUsers(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String keyword = req.getParameter("keyword");
        List<User> users = adminService.searchCustomers(keyword);

        // 返回JSON格式的用户列表
        resp.setContentType("application/json");
        resp.setCharacterEncoding("UTF-8");

        StringBuilder json = new StringBuilder("[");
        for (int i = 0; i < users.size(); i++) {
            User user = users.get(i);
            if (i > 0) json.append(",");
            json.append("{");
            json.append("\"id\":").append(user.getId()).append(",");
            json.append("\"username\":\"").append(user.getUsername()).append("\",");
            json.append("\"email\":\"").append(user.getEmail()).append("\",");
            json.append("\"phone\":\"").append(user.getPhone() != null ? user.getPhone() : "").append("\",");
            json.append("\"role\":\"").append(user.getRole() != null ? user.getRole() : "").append("\"");
            json.append("}");
        }
        json.append("]");

        resp.getWriter().write(json.toString());
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        User currentUser = (User) session.getAttribute("currentUser");
        if (currentUser == null || !"ADMIN".equals(currentUser.getRole())) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        String action = req.getParameter("action");
        if ("shopStatus".equals(action)) {
            Long shopId = Long.parseLong(req.getParameter("shopId"));
            String status = req.getParameter("status");
            String rejectReason = req.getParameter("rejectReason");
            String redirect = req.getParameter("redirect");

            if ("REJECTED".equals(status) && rejectReason != null && !rejectReason.trim().isEmpty()) {
                adminService.rejectShop(shopId, rejectReason.trim());
            } else {
                adminService.changeShopStatus(shopId, status);
            }

            if (redirect != null && !redirect.isEmpty()) {
                resp.sendRedirect(req.getContextPath() + "/admin" + redirect);
            } else {
                resp.sendRedirect(req.getContextPath() + "/admin?action=shops");
            }
        } else if ("userStatus".equals(action)) {
            Long userId = Long.parseLong(req.getParameter("userId"));
            int status = Integer.parseInt(req.getParameter("status"));
            String redirect = req.getParameter("redirect");
            adminService.changeUserStatus(userId, status);

            if (redirect != null && !redirect.isEmpty()) {
                resp.sendRedirect(req.getContextPath() + "/admin" + redirect);
            } else {
                resp.sendRedirect(req.getContextPath() + "/admin?action=customers");
            }
        } else if ("deleteShop".equals(action)) {
            Long shopId = Long.parseLong(req.getParameter("shopId"));
            String redirect = req.getParameter("redirect");

            System.out.println("开始删除店铺，shopId: " + shopId);
            try {
                boolean success = adminService.deleteShop(shopId);
                if (success) {
                    System.out.println("店铺删除成功");
                    // 获取当前页面参数
                    String currentAction = "shops";
                    if (redirect != null && !redirect.isEmpty()) {
                        // 解析重定向参数
                        if (redirect.contains("action=")) {
                            int start = redirect.indexOf("action=") + 7;
                            int end = redirect.indexOf("&", start);
                            if (end == -1) end = redirect.length();
                            currentAction = redirect.substring(start, end);
                        }
                    }
                    resp.sendRedirect(req.getContextPath() + "/admin?action=" + currentAction + "&success=shop_deleted");
                } else {
                    System.out.println("店铺删除失败");
                    resp.sendRedirect(req.getContextPath() + "/admin?action=shops&error=shop_delete_failed");
                }
            } catch (Exception e) {
                System.err.println("删除店铺时发生异常:");
                e.printStackTrace();
                resp.sendRedirect(req.getContextPath() + "/admin?action=shops&error=system_error");
            }
        } else if ("deleteUser".equals(action)) {
            Long userId = Long.parseLong(req.getParameter("userId"));
            String redirect = req.getParameter("redirect");

            System.out.println("开始删除用户，userId: " + userId);
            try {
                boolean success = adminService.deleteUser(userId);
                if (success) {
                    System.out.println("用户删除成功");
                    // 获取当前页面参数
                    String currentAction = "customers";
                    if (redirect != null && !redirect.isEmpty()) {
                        // 解析重定向参数
                        if (redirect.contains("action=")) {
                            int start = redirect.indexOf("action=") + 7;
                            int end = redirect.indexOf("&", start);
                            if (end == -1) end = redirect.length();
                            currentAction = redirect.substring(start, end);
                        }
                    }
                    resp.sendRedirect(req.getContextPath() + "/admin?action=" + currentAction + "&success=user_deleted");
                } else {
                    System.out.println("用户删除失败");
                    resp.sendRedirect(req.getContextPath() + "/admin?action=customers&error=user_delete_failed");
                }
            } catch (Exception e) {
                System.err.println("删除用户时发生异常:");
                e.printStackTrace();
                resp.sendRedirect(req.getContextPath() + "/admin?action=customers&error=system_error");
            }
        } else if ("addCustomer".equals(action)) {
            addCustomer(req, resp);
        } else if ("addShop".equals(action)) {
            addShop(req, resp);
        } else if ("updateShop".equals(action)) {
            updateShop(req, resp);
        } else if ("updateUser".equals(action)) {
            updateUser(req, resp);
        }
    }

    // 新增：更新店铺信息
    private void updateShop(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        try {
            Long shopId = Long.parseLong(req.getParameter("shopId"));
            String shopName = req.getParameter("shopName");
            String shopStatus = req.getParameter("shopStatus");
            String shopCategory = req.getParameter("shopCategory");
            String shopDescription = req.getParameter("shopDescription");
            String rejectReason = req.getParameter("rejectReason");

            // 获取店铺
            Shop shop = adminService.getShopWithOwner(shopId);
            if (shop == null) {
                resp.setStatus(HttpServletResponse.SC_NOT_FOUND);
                return;
            }

            // 更新店铺信息
            shop.setName(shopName);
            shop.setStatus(shopStatus);
            shop.setCategory(shopCategory);
            shop.setDescription(shopDescription);

            // 如果是拒绝状态，需要设置拒绝原因
            if ("REJECTED".equals(shopStatus) && rejectReason != null && !rejectReason.trim().isEmpty()) {
                shop.setRejectReason(rejectReason);
                // 调用拒绝方法
                adminService.rejectShop(shopId, rejectReason);
            } else {
                // 调用状态更改方法
                adminService.changeShopStatus(shopId, shopStatus);
            }

            // 更新其他信息
            ShopService shopService = new ShopService();
            boolean success = shopService.updateShop(shop);

            if (success) {
                resp.setStatus(HttpServletResponse.SC_OK);
            } else {
                resp.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            }
        } catch (Exception e) {
            e.printStackTrace();
            resp.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
        }
    }

    // 新增：更新用户信息
    private void updateUser(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        try {
            Long userId = Long.parseLong(req.getParameter("userId"));
            String username = req.getParameter("username");
            String email = req.getParameter("email");
            String phone = req.getParameter("phone");
            int status = Integer.parseInt(req.getParameter("status"));
            String role = req.getParameter("role");

            // 获取用户
            User user = userService.getUserById(userId);
            if (user == null) {
                resp.setStatus(HttpServletResponse.SC_NOT_FOUND);
                return;
            }

            // 更新用户信息
            user.setUsername(username);
            user.setEmail(email);
            user.setPhone(phone);
            user.setStatus(status);
            user.setRole(role);

            boolean success = userService.updateUser(user);

            if (success) {
                resp.setStatus(HttpServletResponse.SC_OK);
            } else {
                resp.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            }
        } catch (Exception e) {
            e.printStackTrace();
            resp.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
        }
    }

    private void addCustomer(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        String username = req.getParameter("username");
        String password = req.getParameter("password");
        String email = req.getParameter("email");
        String phone = req.getParameter("phone");
        int status = Integer.parseInt(req.getParameter("status"));

        // 创建用户对象
        User user = new User();
        user.setUsername(username);
        user.setPassword(password); // 注意：实际项目中需要加密密码
        user.setEmail(email);
        user.setPhone(phone);
        user.setStatus(status);
        user.setRole("CUSTOMER"); // 明确设置角色为CUSTOMER

        // 调用UserService注册用户
        boolean success = userService.register(user);

        if (success) {
            resp.sendRedirect(req.getContextPath() + "/admin?action=customers&msg=customer_added");
        } else {
            resp.sendRedirect(req.getContextPath() + "/admin?action=addCustomer&error=customer_add_failed");
        }
    }

    private void addShop(HttpServletRequest req, HttpServletResponse resp) throws IOException, ServletException {
        HttpSession session = req.getSession();
        User currentUser = (User) session.getAttribute("currentUser");
        System.out.println("开始处理添加店铺请求...");

        try {
            // 获取表单数据
            String shopName = req.getParameter("shopName");
            String shopCategory = req.getParameter("shopCategory");
            String shopDescription = req.getParameter("shopDescription");
            String ownerEmail = req.getParameter("ownerEmail"); // 使用邮箱
            String shopStatus = req.getParameter("shopStatus");
            String rejectReason = req.getParameter("rejectReason");

            System.out.println("获取到的参数:");
            System.out.println("shopName: " + shopName);
            System.out.println("ownerEmail: " + ownerEmail);
            System.out.println("shopStatus: " + shopStatus);

            // 验证必填字段
            if (shopName == null || shopName.trim().isEmpty()) {
                System.out.println("店铺名称为空");
                resp.sendRedirect(req.getContextPath() + "/admin?action=addShop&error=shop_name_required");
                return;
            }

            if (ownerEmail == null || ownerEmail.trim().isEmpty()) {
                System.out.println("店主邮箱为空");
                resp.sendRedirect(req.getContextPath() + "/admin?action=addShop&error=owner_email_required");
                return;
            }

            // 通过邮箱查找店主
            User owner = userService.findUserByEmail(ownerEmail.trim());
            if (owner == null) {
                System.out.println("未找到邮箱为 " + ownerEmail + " 的用户");
                resp.sendRedirect(req.getContextPath() + "/admin?action=addShop&error=owner_not_found");
                return;
            }

            System.out.println("找到店主: ID=" + owner.getId() + ", Username=" + owner.getUsername());

            // 检查该用户是否已有店铺
            Shop existingShop = shopService.getShopByOwner(owner.getId());
            if (existingShop != null) {
                System.out.println("该用户已有店铺: " + existingShop.getName());
                resp.sendRedirect(req.getContextPath() + "/admin?action=addShop&error=owner_has_shop");
                return;
            }

            // 检查用户角色 - 不能是管理员
            if ("ADMIN".equals(owner.getRole())) {
                System.out.println("管理员不能拥有店铺");
                resp.sendRedirect(req.getContextPath() + "/admin?action=addShop&error=admin_cannot_own_shop");
                return;
            }

            // 创建店铺对象
            Shop shop = new Shop();
            shop.setName(shopName.trim());
            shop.setCategory(shopCategory != null ? shopCategory : "others");
            shop.setDescription(shopDescription != null ? shopDescription.trim() : "");
            shop.setOwnerId(owner.getId());
            shop.setStatus(shopStatus != null ? shopStatus : "PENDING");
            shop.setCreateTime(new java.util.Date());

            // 设置默认Logo
            shop.setLogo(""); // 可以设置为默认logo URL

            // 如果有拒绝原因
            if ("REJECTED".equals(shopStatus) && rejectReason != null && !rejectReason.trim().isEmpty()) {
                shop.setRejectReason(rejectReason.trim());
            }

            System.out.println("开始保存店铺...");
            // 保存店铺
            long shopId = shopService.createShop(shop);
            System.out.println("店铺保存结果，shopId: " + shopId);

            if (shopId > 0) {
                System.out.println("店铺保存成功，shopId: " + shopId);

                // 如果是直接通过，更新用户角色为SHOP
                if ("NORMAL".equals(shopStatus) && !"SHOP".equals(owner.getRole())) {
                    System.out.println("更新用户角色为SHOP");
                    owner.setRole("SHOP");
                    userService.updateUser(owner);
                }

                resp.sendRedirect(req.getContextPath() + "/admin?action=shops&msg=shop_added");
            } else {
                System.out.println("店铺保存失败");
                resp.sendRedirect(req.getContextPath() + "/admin?action=addShop&error=shop_add_failed");
            }
        } catch (Exception e) {
            System.err.println("添加店铺时发生异常:");
            e.printStackTrace();
            resp.sendRedirect(req.getContextPath() + "/admin?action=addShop&error=system_error");
        }
    }
}