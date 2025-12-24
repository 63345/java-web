<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page import="com.taobao.model.User" %>
<%@ page import="com.taobao.model.Product" %>
<%@ page import="com.taobao.model.Shop" %>
<%@ page import="com.taobao.model.Category" %>
<%@ page import="java.util.List" %>
<%
    User currentUser = (User) session.getAttribute("currentUser");
    if (currentUser == null || !"ADMIN".equals(currentUser.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }

    // 获取所有用户（包括所有角色）
    List<User> allUsers = (List<User>) request.getAttribute("allUsers");
    List<Product> allProducts = (List<Product>) request.getAttribute("allProducts");
    List<Shop> allShops = (List<Shop>) request.getAttribute("shops");
    List<Category> allCategories = (List<Category>) request.getAttribute("allCategories");

    // 计算在线店铺数量（不使用 lambda 表达式）
    int onlineShopCount = 0;
    if (allShops != null) {
        for (Shop shop : allShops) {
            if ("NORMAL".equals(shop.getStatus())) {
                onlineShopCount++;
            }
        }
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>运营后台管理系统</title>
    <link rel="stylesheet" href="https://unpkg.com/bootstrap@5.3.0/dist/css/bootstrap.min.css"
          onerror="this.onerror=null; this.href='https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css'">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css">
    <style>
        .sidebar {
            min-height: calc(100vh - 56px);
            background: #f8f9fa;
            border-right: 1px solid #dee2e6;
        }
        .nav-link {
            color: #495057;
            padding: 10px 15px;
            border-radius: 5px;
            margin-bottom: 5px;
        }
        .nav-link:hover, .nav-link.active {
            background: #e9ecef;
            color: #0d6efd;
        }
        .stat-card {
            transition: transform 0.3s;
            border: none;
            box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        }
        .stat-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 4px 8px rgba(0,0,0,0.15);
        }
        .btn-action {
            margin: 0 2px;
            padding: 3px 8px;
            font-size: 0.875rem;
        }
        .modal-content {
            border-radius: 10px;
        }
        .table th {
            background: #f8f9fa;
            font-weight: 600;
        }
        .badge-status {
            font-size: 0.75rem;
            padding: 4px 8px;
        }
    </style>
</head>
<body>
<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <div class="container-fluid">
        <a class="navbar-brand" href="admin">
            <i class="bi bi-gear-fill"></i> 运营后台管理系统
        </a>
        <div class="d-flex align-items-center">
            <span class="navbar-text me-3 text-white">
                <i class="bi bi-person-circle"></i> <%= currentUser.getUsername() %>
            </span>
            <a href="index.jsp" class="btn btn-outline-light btn-sm me-2">
                <i class="bi bi-house-door"></i> 首页
            </a>
            <form method="post" action="auth" class="d-inline">
                <input type="hidden" name="action" value="logout">
                <button type="submit" class="btn btn-outline-danger btn-sm">
                    <i class="bi bi-box-arrow-right"></i> 退出
                </button>
            </form>
        </div>
    </div>
</nav>

<div class="container-fluid">
    <div class="row">
        <!-- 左侧菜单 -->
        <div class="col-md-2 sidebar p-0">
            <div class="p-3">
                <h6 class="text-muted mb-3">系统菜单</h6>
                <ul class="nav flex-column">
                    <li class="nav-item">
                        <a class="nav-link active" href="#dashboard" data-bs-toggle="tab">
                            <i class="bi bi-speedometer2"></i> 控制面板
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="#users" data-bs-toggle="tab">
                            <i class="bi bi-people"></i> 用户管理
                            <span class="badge bg-secondary float-end"><%= allUsers != null ? allUsers.size() : 0 %></span>
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="#shops" data-bs-toggle="tab">
                            <i class="bi bi-shop"></i> 店铺管理
                            <span class="badge bg-secondary float-end"><%= allShops != null ? allShops.size() : 0 %></span>
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="#products" data-bs-toggle="tab">
                            <i class="bi bi-box-seam"></i> 商品管理
                            <span class="badge bg-secondary float-end"><%= allProducts != null ? allProducts.size() : 0 %></span>
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="#categories" data-bs-toggle="tab">
                            <i class="bi bi-tags"></i> 分类管理
                            <span class="badge bg-secondary float-end"><%= allCategories != null ? allCategories.size() : 0 %></span>
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="#orders" data-bs-toggle="tab">
                            <i class="bi bi-receipt"></i> 订单管理
                            <span class="badge bg-secondary float-end">${stats.orderCount}</span>
                        </a>
                    </li>
                </ul>
            </div>
        </div>

        <!-- 右侧内容 -->
        <div class="col-md-10 p-4">
            <c:if test="${not empty param.msg}">
                <div class="alert alert-info alert-dismissible fade show" role="alert">
                        ${param.msg}
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            </c:if>

            <div class="tab-content">
                <!-- 仪表板 -->
                <div class="tab-pane fade show active" id="dashboard">
                    <h4 class="mb-4">控制面板</h4>

                    <div class="row mb-4">
                        <div class="col-md-3">
                            <div class="card stat-card bg-primary text-white">
                                <div class="card-body">
                                    <div class="d-flex justify-content-between align-items-center">
                                        <div>
                                            <h6 class="card-title">总订单数</h6>
                                            <h2 class="mb-0">${stats.orderCount}</h2>
                                        </div>
                                        <i class="bi bi-receipt display-6"></i>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-3">
                            <div class="card stat-card bg-success text-white">
                                <div class="card-body">
                                    <div class="d-flex justify-content-between align-items-center">
                                        <div>
                                            <h6 class="card-title">成交总额</h6>
                                            <h2 class="mb-0">￥${stats.totalAmount}</h2>
                                        </div>
                                        <i class="bi bi-currency-yen display-6"></i>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-3">
                            <div class="card stat-card bg-info text-white">
                                <div class="card-body">
                                    <div class="d-flex justify-content-between align-items-center">
                                        <div>
                                            <h6 class="card-title">注册用户</h6>
                                            <h2 class="mb-0"><%= allUsers != null ? allUsers.size() : 0 %></h2>
                                        </div>
                                        <i class="bi bi-people display-6"></i>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-3">
                            <div class="card stat-card bg-warning text-white">
                                <div class="card-body">
                                    <div class="d-flex justify-content-between align-items-center">
                                        <div>
                                            <h6 class="card-title">在线店铺</h6>
                                            <h2 class="mb-0">
                                                <%= onlineShopCount %>
                                            </h2>
                                        </div>
                                        <i class="bi bi-shop display-6"></i>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                    <!-- 热门商品图表 -->
                    <div class="card mb-4">
                        <div class="card-header">
                            <h5 class="mb-0">热门商品销量排行</h5>
                        </div>
                        <div class="card-body">
                            <div id="hotProductsChart" style="height: 300px;"></div>
                        </div>
                    </div>

                    <!-- 最近订单 -->
                    <div class="card">
                        <div class="card-header d-flex justify-content-between align-items-center">
                            <h5 class="mb-0">最近订单</h5>
                            <a href="#orders" class="btn btn-sm btn-outline-primary" data-bs-toggle="tab">
                                查看全部 <i class="bi bi-arrow-right"></i>
                            </a>
                        </div>
                        <div class="card-body">
                            <table class="table table-hover">
                                <thead>
                                <tr>
                                    <th>订单号</th>
                                    <th>金额</th>
                                    <th>状态</th>
                                    <th>时间</th>
                                    <th>操作</th>
                                </tr>
                                </thead>
                                <tbody>
                                <c:forEach var="order" items="${recentOrders}" begin="0" end="5">
                                    <tr>
                                        <td>${order.orderNo}</td>
                                        <td class="text-success">￥${order.totalAmount}</td>
                                        <td>
                                                <span class="badge bg-${order.status == 'PAID' ? 'success' :
                                                                       order.status == 'SHIPPED' ? 'info' :
                                                                       order.status == 'WAIT_PAY' ? 'warning' : 'secondary'}">
                                                        ${order.status}
                                                </span>
                                        </td>
                                        <td>${order.createTime}</td>
                                        <td>
                                            <button class="btn btn-sm btn-outline-info" onclick="viewOrder('${order.orderNo}')">
                                                查看
                                            </button>
                                        </td>
                                    </tr>
                                </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>

                <!-- 用户管理 -->
                <div class="tab-pane fade" id="users">
                    <div class="d-flex justify-content-between align-items-center mb-4">
                        <h4>用户管理</h4>
                        <button class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#addUserModal">
                            <i class="bi bi-person-plus"></i> 添加用户
                        </button>
                    </div>

                    <div class="card">
                        <div class="card-body">
                            <table class="table table-hover">
                                <thead>
                                <tr>
                                    <th>ID</th>
                                    <th>用户名</th>
                                    <th>邮箱</th>
                                    <th>角色</th>
                                    <th>状态</th>
                                    <th>注册时间</th>
                                    <th>操作</th>
                                </tr>
                                </thead>
                                <tbody>
                                <c:forEach var="user" items="${allUsers}">
                                    <tr>
                                        <td>${user.id}</td>
                                        <td>${user.username}</td>
                                        <td>${user.email}</td>
                                        <td>
                                                <span class="badge bg-${user.role == 'ADMIN' ? 'danger' :
                                                                       user.role == 'SHOP' ? 'warning' : 'primary'}">
                                                        ${user.role}
                                                </span>
                                        </td>
                                        <td>
                                                <span class="badge bg-${user.status == 1 ? 'success' : 'danger'}">
                                                        ${user.status == 1 ? '启用' : '禁用'}
                                                </span>
                                        </td>
                                        <td>${user.createTime}</td>
                                        <td>
                                            <button class="btn btn-sm btn-outline-primary btn-action"
                                                    onclick="editUser(${user.id})" title="编辑">
                                                <i class="bi bi-pencil"></i>
                                            </button>
                                            <form method="post" action="admin" class="d-inline">
                                                <input type="hidden" name="action" value="userStatus">
                                                <input type="hidden" name="userId" value="${user.id}">
                                                <input type="hidden" name="status" value="${user.status == 1 ? 0 : 1}">
                                                <button type="submit" class="btn btn-sm btn-${user.status == 1 ? 'warning' : 'success'} btn-action"
                                                        title="${user.status == 1 ? '禁用' : '启用'}">
                                                    <i class="bi bi-${user.status == 1 ? 'ban' : 'check-circle'}"></i>
                                                </button>
                                            </form>
                                            <button class="btn btn-sm btn-outline-danger btn-action"
                                                    onclick="deleteUser(${user.id}, '${user.username}')" title="删除">
                                                <i class="bi bi-trash"></i>
                                            </button>
                                        </td>
                                    </tr>
                                </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>

                <!-- 店铺管理 -->
                <div class="tab-pane fade" id="shops">
                    <div class="d-flex justify-content-between align-items-center mb-4">
                        <h4>店铺管理</h4>
                        <button class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#addShopModal">
                            <i class="bi bi-plus-circle"></i> 添加店铺
                        </button>
                    </div>

                    <div class="card">
                        <div class="card-body">
                            <table class="table table-hover">
                                <thead>
                                <tr>
                                    <th>ID</th>
                                    <th>店铺名</th>
                                    <th>店主</th>
                                    <th>描述</th>
                                    <th>状态</th>
                                    <th>创建时间</th>
                                    <th>操作</th>
                                </tr>
                                </thead>
                                <tbody>
                                <c:forEach var="shop" items="${shops}">
                                    <tr>
                                        <td>${shop.id}</td>
                                        <td>
                                            <c:if test="${not empty shop.logo}">
                                                <img src="${shop.logo}" class="rounded-circle me-2"
                                                     style="width: 30px; height: 30px; object-fit: cover;">
                                            </c:if>
                                                ${shop.name}
                                        </td>
                                        <td>
                                            <span class="badge bg-secondary">ID: ${shop.ownerId}</span>
                                        </td>
                                        <td>
                                            <small class="text-muted">${shop.description}</small>
                                        </td>
                                        <td>
                                                <span class="badge bg-${shop.status == 'NORMAL' ? 'success' :
                                                                       shop.status == 'PENDING' ? 'warning' :
                                                                       shop.status == 'CLOSED' ? 'danger' : 'secondary'}">
                                                        ${shop.status}
                                                </span>
                                        </td>
                                        <td>${shop.createTime}</td>
                                        <td>
                                            <button class="btn btn-sm btn-outline-info btn-action"
                                                    onclick="viewShop(${shop.id})" title="查看">
                                                <i class="bi bi-eye"></i>
                                            </button>
                                            <button class="btn btn-sm btn-outline-primary btn-action"
                                                    onclick="editShop(${shop.id})" title="编辑">
                                                <i class="bi bi-pencil"></i>
                                            </button>
                                            <form method="post" action="admin" class="d-inline">
                                                <input type="hidden" name="action" value="shopStatus">
                                                <input type="hidden" name="shopId" value="${shop.id}">
                                                <input type="hidden" name="status" value="NORMAL">
                                                <button type="submit" class="btn btn-sm btn-success btn-action"
                                                        title="通过审核">
                                                    <i class="bi bi-check-lg"></i>
                                                </button>
                                            </form>
                                            <button class="btn btn-sm btn-outline-danger btn-action"
                                                    onclick="deleteShop(${shop.id}, '${shop.name}')" title="删除">
                                                <i class="bi bi-trash"></i>
                                            </button>
                                        </td>
                                    </tr>
                                </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>

                <!-- 商品管理 -->
                <div class="tab-pane fade" id="products">
                    <div class="d-flex justify-content-between align-items-center mb-4">
                        <h4>商品管理</h4>
                        <button class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#addProductModal">
                            <i class="bi bi-plus-lg"></i> 添加商品
                        </button>
                    </div>

                    <div class="card">
                        <div class="card-body">
                            <div class="mb-3">
                                <input type="text" class="form-control" placeholder="搜索商品名称..."
                                       onkeyup="searchProducts(this.value)">
                            </div>
                            <table class="table table-hover">
                                <thead>
                                <tr>
                                    <th>ID</th>
                                    <th>商品图片</th>
                                    <th>商品名称</th>
                                    <th>价格</th>
                                    <th>库存</th>
                                    <th>销量</th>
                                    <th>状态</th>
                                    <th>操作</th>
                                </tr>
                                </thead>
                                <tbody id="productTableBody">
                                <c:forEach var="product" items="${allProducts}">
                                    <tr>
                                        <td>${product.id}</td>
                                        <td>
                                            <c:if test="${not empty product.mainImage}">
                                                <img src="${product.mainImage}"
                                                     style="width: 50px; height: 50px; object-fit: cover;"
                                                     class="rounded">
                                            </c:if>
                                        </td>
                                        <td>
                                            <strong>${product.name}</strong><br>
                                            <small class="text-muted">${product.description}</small>
                                        </td>
                                        <td class="text-danger">￥${product.price}</td>
                                        <td>
                                                <span class="badge bg-${product.stock > 10 ? 'success' :
                                                                       product.stock > 0 ? 'warning' : 'danger'}">
                                                        ${product.stock}
                                                </span>
                                        </td>
                                        <td>${product.salesVolume}</td>
                                        <td>
                                                <span class="badge bg-${product.status == 'ON_SALE' ? 'success' : 'secondary'}">
                                                        ${product.status == 'ON_SALE' ? '在售' : '下架'}
                                                </span>
                                        </td>
                                        <td>
                                            <button class="btn btn-sm btn-outline-info btn-action"
                                                    onclick="viewProduct(${product.id})" title="查看">
                                                <i class="bi bi-eye"></i>
                                            </button>
                                            <button class="btn btn-sm btn-outline-primary btn-action"
                                                    onclick="editProduct(${product.id})" title="编辑">
                                                <i class="bi bi-pencil"></i>
                                            </button>
                                            <form method="post" action="admin" class="d-inline">
                                                <input type="hidden" name="action" value="productStatus">
                                                <input type="hidden" name="productId" value="${product.id}">
                                                <input type="hidden" name="status" value="${product.status == 'ON_SALE' ? 'OFF_SALE' : 'ON_SALE'}">
                                                <button type="submit" class="btn btn-sm btn-${product.status == 'ON_SALE' ? 'warning' : 'success'} btn-action"
                                                        title="${product.status == 'ON_SALE' ? '下架' : '上架'}">
                                                    <i class="bi bi-${product.status == 'ON_SALE' ? 'arrow-down' : 'arrow-up'}"></i>
                                                </button>
                                            </form>
                                            <button class="btn btn-sm btn-outline-danger btn-action"
                                                    onclick="deleteProduct(${product.id}, '${product.name}')" title="删除">
                                                <i class="bi bi-trash"></i>
                                            </button>
                                        </td>
                                    </tr>
                                </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>

                <!-- 分类管理 -->
                <div class="tab-pane fade" id="categories">
                    <div class="row">
                        <div class="col-md-8">
                            <div class="d-flex justify-content-between align-items-center mb-4">
                                <h4>商品分类管理</h4>
                                <button class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#addCategoryModal">
                                    <i class="bi bi-plus-circle"></i> 添加分类
                                </button>
                            </div>

                            <div class="card">
                                <div class="card-body">
                                    <table class="table table-hover">
                                        <thead>
                                        <tr>
                                            <th>ID</th>
                                            <th>分类名称</th>
                                            <th>父分类</th>
                                            <th>商品数量</th>
                                            <th>操作</th>
                                        </tr>
                                        </thead>
                                        <tbody>
                                        <c:forEach var="category" items="${allCategories}">
                                            <tr>
                                                <td>${category.id}</td>
                                                <td>
                                                    <strong>${category.name}</strong>
                                                </td>
                                                <td>
                                                    <c:if test="${category.parentId != null}">
                                                        <span class="badge bg-secondary">父ID: ${category.parentId}</span>
                                                    </c:if>
                                                    <c:if test="${category.parentId == null}">
                                                        <span class="badge bg-success">顶级分类</span>
                                                    </c:if>
                                                </td>
                                                <td>
                                                        <span class="badge bg-info">
                                                                ${category.productCount != null ? category.productCount : 0}
                                                        </span>
                                                </td>
                                                <td>
                                                    <button class="btn btn-sm btn-outline-primary btn-action"
                                                            onclick="editCategory(${category.id})" title="编辑">
                                                        <i class="bi bi-pencil"></i>
                                                    </button>
                                                    <button class="btn btn-sm btn-outline-danger btn-action"
                                                            onclick="deleteCategory(${category.id}, '${category.name}')" title="删除">
                                                        <i class="bi bi-trash"></i>
                                                    </button>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                        </tbody>
                                    </table>
                                </div>
                            </div>
                        </div>

                        <div class="col-md-4">
                            <div class="card">
                                <div class="card-header">
                                    <h5 class="mb-0">分类树状图</h5>
                                </div>
                                <div class="card-body">
                                    <div id="categoryTree"></div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- 订单管理 -->
                <div class="tab-pane fade" id="orders">
                    <h4 class="mb-4">订单管理</h4>

                    <div class="card">
                        <div class="card-header">
                            <div class="row">
                                <div class="col-md-8">
                                    <div class="input-group">
                                        <input type="text" class="form-control" placeholder="搜索订单号..."
                                               id="searchOrderInput">
                                        <button class="btn btn-outline-secondary" type="button" onclick="searchOrders()">
                                            <i class="bi bi-search"></i>
                                        </button>
                                    </div>
                                </div>
                                <div class="col-md-4">
                                    <select class="form-select" id="orderStatusFilter" onchange="filterOrders()">
                                        <option value="">全部状态</option>
                                        <option value="WAIT_PAY">待支付</option>
                                        <option value="PAID">已支付</option>
                                        <option value="SHIPPED">已发货</option>
                                        <option value="RECEIVED">已收货</option>
                                        <option value="COMMENTED">已评价</option>
                                    </select>
                                </div>
                            </div>
                        </div>
                        <div class="card-body">
                            <table class="table table-hover">
                                <thead>
                                <tr>
                                    <th>订单号</th>
                                    <th>用户</th>
                                    <th>店铺</th>
                                    <th>金额</th>
                                    <th>状态</th>
                                    <th>创建时间</th>
                                    <th>操作</th>
                                </tr>
                                </thead>
                                <tbody id="orderTableBody">
                                <c:forEach var="order" items="${allOrders}">
                                    <tr>
                                        <td><strong>${order.orderNo}</strong></td>
                                        <td>用户ID: ${order.customerId}</td>
                                        <td>店铺ID: ${order.shopId}</td>
                                        <td class="text-success">￥${order.totalAmount}</td>
                                        <td>
                                                <span class="badge bg-${order.status == 'PAID' ? 'success' :
                                                                       order.status == 'SHIPPED' ? 'info' :
                                                                       order.status == 'WAIT_PAY' ? 'warning' :
                                                                       order.status == 'RECEIVED' ? 'primary' : 'secondary'}">
                                                        ${order.status}
                                                </span>
                                        </td>
                                        <td>${order.createTime}</td>
                                        <td>
                                            <button class="btn btn-sm btn-outline-info" onclick="viewOrderDetail('${order.orderNo}')">
                                                详情
                                            </button>
                                            <c:if test="${order.status == 'WAIT_PAY'}">
                                                <button class="btn btn-sm btn-outline-success" onclick="confirmOrder('${order.orderNo}')">
                                                    确认支付
                                                </button>
                                            </c:if>
                                        </td>
                                    </tr>
                                </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- 添加用户模态框 -->
<div class="modal fade" id="addUserModal" tabindex="-1">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">添加用户</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <form method="post" action="admin">
                <input type="hidden" name="action" value="addUser">
                <div class="modal-body">
                    <div class="mb-3">
                        <label class="form-label">用户名</label>
                        <input type="text" name="username" class="form-control" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">密码</label>
                        <input type="password" name="password" class="form-control" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">邮箱</label>
                        <input type="email" name="email" class="form-control">
                    </div>
                    <div class="mb-3">
                        <label class="form-label">手机号</label>
                        <input type="text" name="phone" class="form-control">
                    </div>
                    <div class="mb-3">
                        <label class="form-label">角色</label>
                        <select name="role" class="form-select" required>
                            <option value="CUSTOMER">顾客</option>
                            <option value="SHOP">店铺</option>
                            <option value="ADMIN">管理员</option>
                        </select>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">取消</button>
                    <button type="submit" class="btn btn-primary">添加</button>
                </div>
            </form>
        </div>
    </div>
</div>

<!-- 添加店铺模态框 -->
<div class="modal fade" id="addShopModal" tabindex="-1">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">添加店铺</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <form method="post" action="admin">
                <input type="hidden" name="action" value="addShop">
                <div class="modal-body">
                    <div class="mb-3">
                        <label class="form-label">店铺名称</label>
                        <input type="text" name="name" class="form-control" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">店主用户名</label>
                        <input type="text" name="ownerUsername" class="form-control" required>
                        <small class="text-muted">请输入已注册的用户名</small>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">店铺描述</label>
                        <textarea name="description" class="form-control" rows="3"></textarea>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Logo URL</label>
                        <input type="text" name="logo" class="form-control" placeholder="可选">
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">取消</button>
                    <button type="submit" class="btn btn-primary">添加</button>
                </div>
            </form>
        </div>
    </div>
</div>

<!-- 添加商品模态框 -->
<div class="modal fade" id="addProductModal" tabindex="-1">
    <div class="modal-dialog modal-lg">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">添加商品</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <form method="post" action="admin">
                <input type="hidden" name="action" value="addProduct">
                <div class="modal-body">
                    <div class="row">
                        <div class="col-md-6">
                            <div class="mb-3">
                                <label class="form-label">商品名称</label>
                                <input type="text" name="name" class="form-control" required>
                            </div>
                            <div class="mb-3">
                                <label class="form-label">价格</label>
                                <input type="number" name="price" step="0.01" class="form-control" required>
                            </div>
                            <div class="mb-3">
                                <label class="form-label">库存</label>
                                <input type="number" name="stock" class="form-control" required>
                            </div>
                            <div class="mb-3">
                                <label class="form-label">所属店铺</label>
                                <select name="shopId" class="form-select" required>
                                    <option value="">选择店铺</option>
                                    <c:forEach var="shop" items="${shops}">
                                        <c:if test="${shop.status == 'NORMAL'}">
                                            <option value="${shop.id}">${shop.name}</option>
                                        </c:if>
                                    </c:forEach>
                                </select>
                            </div>
                        </div>
                        <div class="col-md-6">
                            <div class="mb-3">
                                <label class="form-label">商品分类</label>
                                <select name="categoryId" class="form-select" required>
                                    <option value="">选择分类</option>
                                    <c:forEach var="category" items="${allCategories}">
                                        <option value="${category.id}">${category.name}</option>
                                    </c:forEach>
                                </select>
                            </div>
                            <div class="mb-3">
                                <label class="form-label">主图URL</label>
                                <input type="text" name="mainImage" class="form-control" placeholder="可选">
                            </div>
                            <div class="mb-3">
                                <label class="form-label">商品描述</label>
                                <textarea name="description" class="form-control" rows="3"></textarea>
                            </div>
                            <div class="mb-3">
                                <label class="form-label">状态</label>
                                <select name="status" class="form-select">
                                    <option value="ON_SALE">上架</option>
                                    <option value="OFF_SALE">下架</option>
                                </select>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">取消</button>
                    <button type="submit" class="btn btn-primary">添加</button>
                </div>
            </form>
        </div>
    </div>
</div>

<!-- 添加分类模态框 -->
<div class="modal fade" id="addCategoryModal" tabindex="-1">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">添加分类</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <form method="post" action="admin">
                <input type="hidden" name="action" value="addCategory">
                <div class="modal-body">
                    <div class="mb-3">
                        <label class="form-label">分类名称</label>
                        <input type="text" name="name" class="form-control" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">父分类</label>
                        <select name="parentId" class="form-select">
                            <option value="">无父分类（顶级分类）</option>
                            <c:forEach var="category" items="${allCategories}">
                                <c:if test="${category.parentId == null}">
                                    <option value="${category.id}">${category.name}</option>
                                </c:if>
                            </c:forEach>
                        </select>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">取消</button>
                    <button type="submit" class="btn btn-primary">添加</button>
                </div>
            </form>
        </div>
    </div>
</div>

<!-- 查看订单详情模态框 -->
<div class="modal fade" id="orderDetailModal" tabindex="-1">
    <div class="modal-dialog modal-lg">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">订单详情</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body" id="orderDetailContent">
                <!-- 动态加载内容 -->
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script src="https://cdn.jsdelivr.net/npm/echarts@5.4.2/dist/echarts.min.js"></script>
<script>
    // 初始化Bootstrap Tab
    document.addEventListener('DOMContentLoaded', function() {
        var triggerTabList = [].slice.call(document.querySelectorAll('.nav-link[data-bs-toggle="tab"]'))
        triggerTabList.forEach(function (triggerEl) {
            var tabTrigger = new bootstrap.Tab(triggerEl)
            triggerEl.addEventListener('click', function (event) {
                event.preventDefault()
                tabTrigger.show()
            })
        })

        // 初始化图表
        initCharts();
    });

    // 初始化图表
    function initCharts() {
        const chartDom = document.getElementById('hotProductsChart');
        if (!chartDom) return;

        const chart = echarts.init(chartDom);

        const names = [];
        const values = [];
        <c:forEach var="hp" items="${stats.hotProducts}">
        names.push('商品${hp.productId}');
        values.push(${hp.quantity});
        </c:forEach>

        chart.setOption({
            title: {
                text: '热门商品销量排行',
                left: 'center'
            },
            tooltip: {
                trigger: 'axis',
                axisPointer: {
                    type: 'shadow'
                }
            },
            xAxis: {
                type: 'category',
                data: names,
                axisLabel: {
                    rotate: 45
                }
            },
            yAxis: {
                type: 'value',
                name: '销量'
            },
            series: [{
                name: '销量',
                type: 'bar',
                data: values,
                itemStyle: {
                    color: '#1890ff'
                }
            }]
        });

        window.addEventListener('resize', function() {
            chart.resize();
        });
    }

    // 用户管理功能
    function editUser(userId) {
        // 打开编辑模态框
        alert('编辑用户功能开发中，用户ID: ' + userId);
    }

    function deleteUser(userId, username) {
        if (confirm('确定要删除用户 "' + username + '" 吗？')) {
            const form = document.createElement('form');
            form.method = 'POST';
            form.action = 'admin';

            const actionInput = document.createElement('input');
            actionInput.type = 'hidden';
            actionInput.name = 'action';
            actionInput.value = 'deleteUser';

            const userIdInput = document.createElement('input');
            userIdInput.type = 'hidden';
            userIdInput.name = 'userId';
            userIdInput.value = userId;

            form.appendChild(actionInput);
            form.appendChild(userIdInput);
            document.body.appendChild(form);
            form.submit();
        }
    }

    // 店铺管理功能
    function viewShop(shopId) {
        window.location.href = 'shop-admin?shopId=' + shopId;
    }

    function editShop(shopId) {
        alert('编辑店铺功能开发中，店铺ID: ' + shopId);
    }

    function deleteShop(shopId, shopName) {
        if (confirm('确定要删除店铺 "' + shopName + '" 吗？')) {
            const form = document.createElement('form');
            form.method = 'POST';
            form.action = 'admin';

            const actionInput = document.createElement('input');
            actionInput.type = 'hidden';
            actionInput.name = 'action';
            actionInput.value = 'deleteShop';

            const shopIdInput = document.createElement('input');
            shopIdInput.type = 'hidden';
            shopIdInput.name = 'shopId';
            shopIdInput.value = shopId;

            form.appendChild(actionInput);
            form.appendChild(shopIdInput);
            document.body.appendChild(form);
            form.submit();
        }
    }

    // 商品管理功能
    function searchProducts(keyword) {
        const rows = document.querySelectorAll('#productTableBody tr');
        rows.forEach(row => {
            const productName = row.cells[2].textContent.toLowerCase();
            if (productName.includes(keyword.toLowerCase())) {
                row.style.display = '';
            } else {
                row.style.display = 'none';
            }
        });
    }

    function viewProduct(productId) {
        window.open('product?action=detail&id=' + productId, '_blank');
    }

    function editProduct(productId) {
        alert('编辑商品功能开发中，商品ID: ' + productId);
    }

    function deleteProduct(productId, productName) {
        if (confirm('确定要删除商品 "' + productName + '" 吗？')) {
            const form = document.createElement('form');
            form.method = 'POST';
            form.action = 'admin';

            const actionInput = document.createElement('input');
            actionInput.type = 'hidden';
            actionInput.name = 'action';
            actionInput.value = 'deleteProduct';

            const productIdInput = document.createElement('input');
            productIdInput.type = 'hidden';
            productIdInput.name = 'productId';
            productIdInput.value = productId;

            form.appendChild(actionInput);
            form.appendChild(productIdInput);
            document.body.appendChild(form);
            form.submit();
        }
    }

    // 分类管理功能
    function editCategory(categoryId) {
        alert('编辑分类功能开发中，分类ID: ' + categoryId);
    }

    function deleteCategory(categoryId, categoryName) {
        if (confirm('确定要删除分类 "' + categoryName + '" 吗？')) {
            const form = document.createElement('form');
            form.method = 'POST';
            form.action = 'admin';

            const actionInput = document.createElement('input');
            actionInput.type = 'hidden';
            actionInput.name = 'action';
            actionInput.value = 'deleteCategory';

            const categoryIdInput = document.createElement('input');
            categoryIdInput.type = 'hidden';
            categoryIdInput.name = 'categoryId';
            categoryIdInput.value = categoryId;

            form.appendChild(actionInput);
            form.appendChild(categoryIdInput);
            document.body.appendChild(form);
            form.submit();
        }
    }

    // 订单管理功能
    function searchOrders() {
        const keyword = document.getElementById('searchOrderInput').value;
        const rows = document.querySelectorAll('#orderTableBody tr');
        rows.forEach(row => {
            const orderNo = row.cells[0].textContent.toLowerCase();
            if (orderNo.includes(keyword.toLowerCase())) {
                row.style.display = '';
            } else {
                row.style.display = 'none';
            }
        });
    }

    function filterOrders() {
        const status = document.getElementById('orderStatusFilter').value;
        const rows = document.querySelectorAll('#orderTableBody tr');
        rows.forEach(row => {
            const orderStatusCell = row.cells[4];
            if (orderStatusCell) {
                const orderStatusText = orderStatusCell.textContent.trim();
                const badgeText = orderStatusCell.querySelector('.badge').textContent.trim();
                const statusMap = {
                    '待支付': 'WAIT_PAY',
                    '已支付': 'PAID',
                    '已发货': 'SHIPPED',
                    '已收货': 'RECEIVED',
                    '已评价': 'COMMENTED'
                };
                const orderStatus = statusMap[badgeText] || badgeText;

                if (!status || orderStatus === status) {
                    row.style.display = '';
                } else {
                    row.style.display = 'none';
                }
            }
        });
    }

    function viewOrderDetail(orderNo) {
        // 简单显示订单信息
        alert('订单详情：' + orderNo + '\n完整功能开发中');
    }

    function confirmOrder(orderNo) {
        if (confirm('确认该订单已支付？')) {
            const form = document.createElement('form');
            form.method = 'POST';
            form.action = 'admin';

            const actionInput = document.createElement('input');
            actionInput.type = 'hidden';
            actionInput.name = 'action';
            actionInput.value = 'confirmOrder';

            const orderNoInput = document.createElement('input');
            orderNoInput.type = 'hidden';
            orderNoInput.name = 'orderNo';
            orderNoInput.value = orderNo;

            form.appendChild(actionInput);
            form.appendChild(orderNoInput);
            document.body.appendChild(form);
            form.submit();
        }
    }
</script>
</body>
</html>