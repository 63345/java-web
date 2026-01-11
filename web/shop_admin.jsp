<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ page import="com.taobao.model.User" %>
<%@ page import="com.taobao.service.CategoryService" %>
<%@ page import="com.taobao.model.Category" %>
<%
    User currentUser = (User) session.getAttribute("currentUser");
    if (currentUser == null || !"SHOP".equals(currentUser.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }
    CategoryService categoryService = new CategoryService();
    java.util.List<Category> categories = categoryService.listAll();
    request.setAttribute("categories", categories);
%>
<!DOCTYPE html>
<html>
<head>
    <title>店铺后台</title>
    <link rel="stylesheet" href="https://unpkg.com/bootstrap@5.3.0/dist/css/bootstrap.min.css"
          onerror="this.onerror=null; this.href='https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css'">
    <script>
        function loadCKEditorFallback() {
            var script = document.createElement('script');
            script.src = 'https://cdn.ckeditor.com/4.17.1/standard/ckeditor.js';
            script.onerror = function() {
                console.warn('CKEditor加载失败，将使用普通textarea');
            };
            document.head.appendChild(script);
        }
    </script>
    <script src="https://cdn.jsdelivr.net/npm/ckeditor4@4.17.1/standard/ckeditor.js"
            onerror="loadCKEditorFallback()"></script>
    <style>
        :root {
            --primary-color: #4361ee;
            --secondary-color: #3a0ca3;
            --success-color: #2ec4b6;
            --warning-color: #ff9e00;
            --danger-color: #e71d36;
            --light-color: #f8f9fa;
            --dark-color: #212529;
            --card-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            --transition: all 0.3s ease;
        }

        body {
            background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
            min-height: 100vh;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        .navbar {
            background: linear-gradient(90deg, var(--primary-color), var(--secondary-color)) !important;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
        }

        .navbar-brand, .navbar-text {
            color: white !important;
            font-weight: 600;
        }

        .navbar .btn-outline-secondary, .navbar .btn-outline-danger {
            color: white;
            border-color: white;
        }

        .navbar .btn-outline-secondary:hover, .navbar .btn-outline-danger:hover {
            background: white;
            color: var(--primary-color);
        }

        .container {
            padding: 20px;
            max-width: 1400px;
        }

        .card {
            border: none;
            border-radius: 15px;
            box-shadow: var(--card-shadow);
            margin-bottom: 25px;
            transition: var(--transition);
            background: white;
            overflow: hidden;
        }

        .card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.15);
        }

        .card-header {
            background: linear-gradient(90deg, var(--primary-color), var(--secondary-color));
            color: white;
            border: none;
            padding: 20px 25px;
            border-radius: 15px 15px 0 0 !important;
        }

        .card-header h5 {
            margin: 0;
            font-weight: 600;
            font-size: 1.25rem;
        }

        .card-body {
            padding: 25px;
        }

        .stat-card {
            background: white;
            border-radius: 15px;
            padding: 20px;
            margin-bottom: 20px;
            box-shadow: var(--card-shadow);
            border-left: 5px solid var(--primary-color);
            transition: var(--transition);
            height: 100%;
        }

        .stat-card:hover {
            transform: translateY(-3px);
            box-shadow: 0 6px 15px rgba(0, 0, 0, 0.12);
        }

        .stat-value {
            font-size: 28px;
            font-weight: 700;
            color: var(--primary-color);
            margin: 10px 0 5px 0;
        }

        .stat-card .text-muted {
            font-size: 14px;
            text-transform: uppercase;
            letter-spacing: 1px;
            color: #6c757d !important;
        }

        .nav-tabs {
            border-bottom: 2px solid #e9ecef;
            margin-bottom: 25px;
        }

        .nav-tabs .nav-link {
            border: none;
            color: #6c757d;
            font-weight: 500;
            padding: 12px 25px;
            margin-right: 5px;
            border-radius: 10px 10px 0 0;
            transition: var(--transition);
        }

        .nav-tabs .nav-link:hover {
            color: var(--primary-color);
            background: rgba(67, 97, 238, 0.1);
        }

        .nav-tabs .nav-link.active {
            color: var(--primary-color);
            background: white;
            border-bottom: 3px solid var(--primary-color);
            font-weight: 600;
        }

        .form-control, .form-select {
            border: 2px solid #e9ecef;
            border-radius: 10px;
            padding: 10px 15px;
            transition: var(--transition);
        }

        .form-control:focus, .form-select:focus {
            border-color: var(--primary-color);
            box-shadow: 0 0 0 0.25rem rgba(67, 97, 238, 0.25);
        }

        .btn {
            border-radius: 10px;
            padding: 10px 25px;
            font-weight: 600;
            transition: var(--transition);
            border: none;
        }

        .btn-primary {
            background: linear-gradient(90deg, var(--primary-color), var(--secondary-color));
            border: none;
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(67, 97, 238, 0.4);
        }

        .btn-success {
            background: linear-gradient(90deg, #2ec4b6, #20a997);
        }

        .btn-warning {
            background: linear-gradient(90deg, #ff9e00, #ff9100);
        }

        .btn-danger {
            background: linear-gradient(90deg, #e71d36, #d90429);
        }

        .btn-group-sm .btn {
            padding: 5px 15px;
            font-size: 0.875rem;
        }

        .table {
            background: white;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
        }

        .table thead th {
            background: linear-gradient(90deg, var(--primary-color), var(--secondary-color));
            color: white;
            border: none;
            padding: 15px;
            font-weight: 600;
        }

        .table tbody tr {
            transition: var(--transition);
        }

        .table tbody tr:hover {
            background-color: rgba(67, 97, 238, 0.05);
        }

        .table td {
            padding: 15px;
            vertical-align: middle;
            border-color: #f1f3f4;
        }

        .badge {
            padding: 8px 15px;
            border-radius: 20px;
            font-weight: 600;
            font-size: 0.85rem;
        }

        .badge.bg-success {
            background: linear-gradient(90deg, #2ec4b6, #20a997) !important;
        }

        .badge.bg-warning {
            background: linear-gradient(90deg, #ff9e00, #ff9100) !important;
        }

        .badge.bg-danger {
            background: linear-gradient(90deg, #e71d36, #d90429) !important;
        }

        .badge.bg-secondary {
            background: linear-gradient(90deg, #6c757d, #5a6268) !important;
        }

        .img-thumbnail {
            border-radius: 10px;
            border: 2px solid #e9ecef;
            transition: var(--transition);
        }

        .img-thumbnail:hover {
            transform: scale(1.05);
        }

        .alert {
            border-radius: 10px;
            border: none;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }

        .alert-success {
            background: linear-gradient(90deg, #d4edda, #c3e6cb);
            color: #155724;
        }

        .alert-danger {
            background: linear-gradient(90deg, #f8d7da, #f5c6cb);
            color: #721c24;
        }

        .modal-content {
            border-radius: 15px;
            border: none;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
        }

        .modal-header {
            background: linear-gradient(90deg, var(--primary-color), var(--secondary-color));
            color: white;
            border-radius: 15px 15px 0 0;
            border: none;
        }

        .pagination .page-link {
            border: none;
            color: var(--primary-color);
            margin: 0 5px;
            border-radius: 8px;
            transition: var(--transition);
        }

        .pagination .page-link:hover {
            background: rgba(67, 97, 238, 0.1);
            color: var(--primary-color);
        }

        .pagination .page-item.active .page-link {
            background: linear-gradient(90deg, var(--primary-color), var(--secondary-color));
            color: white;
        }

        .input-group .btn-outline-secondary {
            border: 2px solid #e9ecef;
            color: #6c757d;
        }

        .input-group .btn-outline-secondary:hover {
            background: var(--primary-color);
            border-color: var(--primary-color);
            color: white;
        }

        .border.rounded {
            border-radius: 10px !important;
            border: 2px solid #f1f3f4 !important;
            transition: var(--transition);
        }

        .border.rounded:hover {
            border-color: var(--primary-color) !important;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
        }

        h3 {
            color: var(--dark-color);
            font-weight: 700;
            margin-bottom: 25px;
            padding-bottom: 15px;
            border-bottom: 3px solid var(--primary-color);
            display: inline-block;
        }

        /* CKEditor样式优化 */
        .cke_textarea_inline {
            border-radius: 10px;
            border: 2px solid #e9ecef !important;
            padding: 15px !important;
        }

        /* 动画效果 */
        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .card, .stat-card, .alert {
            animation: fadeIn 0.5s ease-out;
        }

        /* 响应式调整 */
        @media (max-width: 768px) {
            .card-body {
                padding: 15px;
            }

            .stat-card {
                padding: 15px;
            }

            .stat-value {
                font-size: 24px;
            }

            .btn {
                padding: 8px 20px;
            }
        }
    </style>
</head>
<body>
<nav class="navbar navbar-expand-lg navbar-light">
    <div class="container-fluid">
        <a class="navbar-brand" href="shop-admin">店铺管理</a>
        <div class="d-flex">
            <span class="navbar-text me-3">欢迎，<%= currentUser.getUsername() %></span>
            <a href="index.jsp" class="btn btn-outline-secondary me-2">返回首页</a>
            <form method="post" action="auth" class="d-inline">
                <input type="hidden" name="action" value="logout">
                <button type="submit" class="btn btn-outline-danger">退出</button>
            </form>
        </div>
    </div>
</nav>
<div class="container mt-4">
    <h3>店铺后台 - ${shop.name}</h3>
    <!-- 修改店铺状态显示为中文 -->
    <p>状态：
        <span class="badge
            ${shop.status == 'NORMAL' ? 'bg-success' : ''}
            ${shop.status == 'PENDING' ? 'bg-warning' : ''}
            ${shop.status == 'REJECTED' ? 'bg-danger' : ''}
            ${shop.status == 'CLOSED' ? 'bg-secondary' : ''}">
            <c:choose>
                <c:when test="${shop.status == 'NORMAL'}">正常营业</c:when>
                <c:when test="${shop.status == 'PENDING'}">待审核</c:when>
                <c:when test="${shop.status == 'REJECTED'}">已拒绝</c:when>
                <c:when test="${shop.status == 'CLOSED'}">已关闭</c:when>
                <c:otherwise>${shop.status}</c:otherwise>
            </c:choose>
        </span>
    </p>

    <!-- 统计报表 -->
    <c:if test="${not empty statistics}">
        <div class="row mb-4">
            <div class="col-md-3">
                <div class="stat-card">
                    <div class="text-muted">总销售额</div>
                    <div class="stat-value">￥${statistics.totalSales}</div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="stat-card">
                    <div class="text-muted">订单总数</div>
                    <div class="stat-value">${statistics.totalOrders}</div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="stat-card">
                    <div class="text-muted">商品总数</div>
                    <div class="stat-value">${statistics.totalProducts}</div>
                </div>
            </div>
            <div class="col-md-3">
                <div class="stat-card">
                    <div class="text-muted">待处理订单</div>
                    <div class="stat-value">${statistics.pendingOrders}</div>
                </div>
            </div>
        </div>
        <div class="row mb-4">
            <div class="col-md-6">
                <div class="stat-card">
                    <div class="text-muted">在售商品</div>
                    <div class="stat-value">${statistics.onSaleProducts}</div>
                </div>
            </div>
            <div class="col-md-6">
                <div class="stat-card">
                    <div class="text-muted">近30天销售额</div>
                    <div class="stat-value">￥${statistics.recent30DaysSales}</div>
                </div>
            </div>
        </div>
    </c:if>

    <!-- 店铺信息管理 -->
    <c:if test="${not empty param.error}">
        <div class="alert alert-danger alert-dismissible fade show" role="alert">
            <c:choose>
                <c:when test="${param.error == 'update_failed'}">店铺信息更新失败，请重试</c:when>
                <c:when test="${param.error == 'create_failed'}">商品创建失败，请重试</c:when>
                <c:when test="${param.error == 'status_update_failed'}">商品状态更新失败，请重试</c:when>
                <c:when test="${param.error == 'stock_update_failed'}">库存更新失败，请重试</c:when>
                <c:when test="${param.error == 'product_not_found'}">商品不存在或不属于您的店铺</c:when>
                <c:when test="${param.error == 'invalid_stock'}">库存数量无效</c:when>
                <c:otherwise>操作失败，请重试</c:otherwise>
            </c:choose>
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>
    <c:if test="${not empty param.msg}">
        <div class="alert alert-success alert-dismissible fade show" role="alert">
            <c:choose>
                <c:when test="${param.msg == 'shop_updated'}">店铺信息更新成功</c:when>
                <c:when test="${param.msg == 'status_updated'}">商品状态更新成功</c:when>
                <c:when test="${param.msg == 'stock_updated'}">库存更新成功</c:when>
                <c:otherwise>操作成功</c:otherwise>
            </c:choose>
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>
    <div class="card mb-4" id="shop-info">
        <div class="card-header">
            <h5>店铺信息管理</h5>
        </div>
        <div class="card-body">
            <form method="post" action="shop-admin" id="updateShopForm">
                <input type="hidden" name="action" value="updateShop">
                <input type="hidden" name="tab" value="shop">
                <div class="row">
                    <div class="col-md-6">
                        <div class="mb-3">
                            <label class="form-label">店铺名称</label>
                            <input type="text" name="name" class="form-control" value="${shop.name}" required>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">店铺描述</label>
                            <textarea name="description" class="form-control" rows="5" required>${shop.description}</textarea>
                        </div>
                    </div>
                    <div class="col-md-6">
                        <div class="mb-3">
                            <label class="form-label">店铺Logo</label>
                            <div class="input-group">
                                <input type="text" name="logo" id="logoUrl" class="form-control" value="${shop.logo}" placeholder="Logo URL">
                                <input type="file" id="logoFile" class="form-control" accept="image/*">
                                <button class="btn btn-outline-secondary" type="button" onclick="uploadLogo()">上传Logo</button>
                            </div>
                            <c:if test="${not empty shop.logo}">
                                <c:set var="logoUrl" value="${shop.logo}"/>
                                <c:if test="${fn:contains(logoUrl, 'via.placeholder.com') or fn:contains(logoUrl, 'placeholder')}">
                                    <div class="text-muted mt-2">请上传店铺Logo</div>
                                </c:if>
                                <c:if test="${not fn:contains(logoUrl, 'via.placeholder.com') and not fn:contains(logoUrl, 'placeholder')}">
                                    <img src="${shop.logo}" alt="Logo" class="img-thumbnail mt-2" style="max-width: 150px;"
                                         onerror="this.style.display='none'; this.nextElementSibling.style.display='block';">
                                    <div style="display:none;" class="text-danger mt-2">图片加载失败，请检查URL</div>
                                </c:if>
                            </c:if>
                        </div>
                    </div>
                </div>
                <button type="submit" class="btn btn-primary" onclick="return submitShopForm(event)">更新店铺信息</button>
            </form>
        </div>
    </div>

    <!-- 商品管理 -->
    <div class="card mb-4">
        <div class="card-header">
            <h5>商品管理</h5>
        </div>
        <div class="card-body">
            <ul class="nav nav-tabs" id="productTab" role="tablist">
                <li class="nav-item" role="presentation">
                    <button class="nav-link ${param.tab != 'products' ? 'active' : ''}" id="add-product-tab" data-bs-toggle="tab" data-bs-target="#add-product" type="button">新增商品</button>
                </li>
                <li class="nav-item" role="presentation">
                    <button class="nav-link ${param.tab == 'products' ? 'active' : ''}" id="list-product-tab" data-bs-toggle="tab" data-bs-target="#list-product" type="button">商品列表</button>
                </li>
            </ul>
            <div class="tab-content" id="productTabContent">
                <!-- 新增商品 -->
                <div class="tab-pane fade ${param.tab != 'products' ? 'show active' : ''}" id="add-product" role="tabpanel">
                    <form method="post" action="shop-admin" class="mt-3" id="createProductForm">
                        <input type="hidden" name="action" value="createProduct">
                        <div class="row">
                            <div class="col-md-6">
                                <div class="mb-3">
                                    <label class="form-label">商品名称 <span class="text-danger">*</span></label>
                                    <input type="text" name="name" class="form-control" required>
                                </div>
                                <div class="mb-3">
                                    <label class="form-label">商品分类</label>
                                    <select name="categoryId" class="form-select">
                                        <option value="0">未分类</option>
                                        <c:forEach var="cat" items="${categories}">
                                            <option value="${cat.id}">${cat.name}</option>
                                        </c:forEach>
                                    </select>
                                </div>
                                <div class="mb-3">
                                    <label class="form-label">价格 <span class="text-danger">*</span></label>
                                    <input type="number" name="price" step="0.01" class="form-control" required min="0">
                                </div>
                                <div class="mb-3">
                                    <label class="form-label">库存 <span class="text-danger">*</span></label>
                                    <input type="number" name="stock" class="form-control" required min="0">
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="mb-3">
                                    <label class="form-label">主图</label>
                                    <div class="input-group">
                                        <input type="text" name="mainImage" id="mainImage" class="form-control" placeholder="图片URL">
                                        <input type="file" id="imageFile" class="form-control" accept="image/*">
                                        <button class="btn btn-outline-secondary" type="button" onclick="uploadImage()">上传图片</button>
                                    </div>
                                    <div id="imagePreview" class="mt-2"></div>
                                </div>
                                <div class="mb-3">
                                    <label class="form-label">商品描述</label>
                                    <textarea name="description" id="descEditor" class="form-control" rows="8"></textarea>
                                </div>
                            </div>
                        </div>
                        <button type="submit" class="btn btn-primary" onclick="return validateProductForm()">上架商品</button>
                    </form>
                </div>
                <!-- 商品列表 -->
                <div class="tab-pane fade ${param.tab == 'products' ? 'show active' : ''}" id="list-product" role="tabpanel">
                    <div class="table-responsive mt-3">
                        <table class="table table-striped">
                            <thead>
                            <tr>
                                <th>ID</th>
                                <th>商品名称</th>
                                <th>图片</th>
                                <th>价格</th>
                                <th>库存</th>
                                <th>状态</th>
                                <th>操作</th>
                            </tr>
                            </thead>
                            <tbody>
                            <c:if test="${empty products}">
                                <tr>
                                    <td colspan="7" class="text-center text-muted">暂无商品</td>
                                </tr>
                            </c:if>
                            <c:forEach var="p" items="${products}">
                                <tr>
                                    <td>${p.id}</td>
                                    <td>${p.name}</td>
                                    <td>
                                        <c:if test="${not empty p.mainImage}">
                                            <c:set var="imageUrl" value="${p.mainImage}"/>
                                            <c:if test="${fn:contains(imageUrl, 'via.placeholder.com') or fn:contains(imageUrl, 'placeholder')}">
                                                <span class="text-muted">占位图</span>
                                            </c:if>
                                            <c:if test="${not fn:contains(imageUrl, 'via.placeholder.com') and not fn:contains(imageUrl, 'placeholder')}">
                                                <img src="${p.mainImage}" alt="${p.name}" class="img-thumbnail" style="max-width: 60px; max-height: 60px;"
                                                     onerror="this.style.display='none'; this.nextElementSibling.style.display='inline';">
                                                <span style="display:none;" class="text-muted">加载失败</span>
                                            </c:if>
                                        </c:if>
                                        <c:if test="${empty p.mainImage}">
                                            <span class="text-muted">无图片</span>
                                        </c:if>
                                    </td>
                                    <td>￥${p.price}</td>
                                    <td>
                                        <form method="post" action="shop-admin" class="d-inline">
                                            <input type="hidden" name="action" value="updateStock">
                                            <input type="hidden" name="productId" value="${p.id}">
                                            <div class="input-group input-group-sm" style="width: 120px;">
                                                <input type="number" name="stock" class="form-control" value="${p.stock}" min="0" required>
                                                <button type="submit" class="btn btn-outline-secondary btn-sm">更新</button>
                                            </div>
                                        </form>
                                    </td>
                                    <td>
                                            <span class="badge ${p.status == 'ON_SALE' ? 'bg-success' : 'bg-secondary'}">
                                                <c:choose>
                                                    <c:when test="${p.status == 'ON_SALE'}">在售</c:when>
                                                    <c:when test="${p.status == 'OFF_SHELF'}">下架</c:when>
                                                    <c:when test="${p.status == 'DELETED'}">已删除</c:when>
                                                    <c:otherwise>${p.status}</c:otherwise>
                                                </c:choose>
                                            </span>
                                    </td>
                                    <td>
                                        <div class="btn-group btn-group-sm">
                                            <form method="post" action="shop-admin" class="d-inline">
                                                <input type="hidden" name="action" value="changeProductStatus">
                                                <input type="hidden" name="productId" value="${p.id}">
                                                <input type="hidden" name="status" value="${p.status == 'ON_SALE' ? 'OFF_SHELF' : 'ON_SALE'}">
                                                <c:set var="statusText" value="${p.status == 'ON_SALE' ? '下架' : '上架'}"/>
                                                <c:set var="statusClass" value="${p.status == 'ON_SALE' ? 'warning' : 'success'}"/>
                                                <button type="submit" class="btn btn-${statusClass} btn-sm" onclick="return confirm('确定要${statusText}该商品吗？')">
                                                        ${statusText}
                                                </button>
                                            </form>
                                            <button type="button" class="btn btn-primary btn-sm"
                                                    data-product-id="${p.id}"
                                                    data-product-name="${fn:escapeXml(p.name)}"
                                                    data-product-price="${p.price}"
                                                    data-product-stock="${p.stock}"
                                                    data-product-description="${fn:escapeXml(p.description)}"
                                                    data-product-image="${fn:escapeXml(p.mainImage)}"
                                                    data-product-status="${p.status}"
                                                    data-product-category="${p.categoryId != null ? p.categoryId : 0}"
                                                    onclick="editProductFromButton(this)">编辑</button>
                                        </div>
                                    </td>
                                </tr>
                            </c:forEach>
                            </tbody>
                        </table>
                    </div>
                    <!-- 分页 -->
                    <c:if test="${totalPages > 1}">
                        <nav aria-label="商品列表分页">
                            <ul class="pagination justify-content-center mt-3">
                                <li class="page-item ${currentPage == 1 ? 'disabled' : ''}">
                                    <a class="page-link" href="shop-admin?tab=products&page=${currentPage - 1}">上一页</a>
                                </li>
                                <c:forEach var="i" begin="1" end="${totalPages}">
                                    <c:if test="${i == 1 || i == totalPages || (i >= currentPage - 2 && i <= currentPage + 2)}">
                                        <li class="page-item ${i == currentPage ? 'active' : ''}">
                                            <a class="page-link" href="shop-admin?tab=products&page=${i}">${i}</a>
                                        </li>
                                    </c:if>
                                    <c:if test="${i == currentPage - 3 || i == currentPage + 3}">
                                        <li class="page-item disabled">
                                            <span class="page-link">...</span>
                                        </li>
                                    </c:if>
                                </c:forEach>
                                <li class="page-item ${currentPage == totalPages ? 'disabled' : ''}">
                                    <a class="page-link" href="shop-admin?tab=products&page=${currentPage + 1}">下一页</a>
                                </li>
                            </ul>
                        </nav>
                        <div class="text-center text-muted">
                            共 ${totalProducts} 条记录，第 ${currentPage}/${totalPages} 页
                        </div>
                    </c:if>
                </div>
            </div>
        </div>
    </div>

    <!-- 商品编辑模态框 -->
    <div class="modal fade" id="editProductModal" tabindex="-1">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title">编辑商品</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <form method="post" action="shop-admin">
                    <input type="hidden" name="action" value="updateProduct">
                    <input type="hidden" name="productId" id="editProductId">
                    <div class="modal-body">
                        <div class="row">
                            <div class="col-md-6">
                                <div class="mb-3">
                                    <label class="form-label">商品名称</label>
                                    <input type="text" name="name" id="editProductName" class="form-control" required>
                                </div>
                                <div class="mb-3">
                                    <label class="form-label">商品分类</label>
                                    <select name="categoryId" id="editCategoryId" class="form-select">
                                        <option value="0">未分类</option>
                                        <c:forEach var="cat" items="${categories}">
                                            <option value="${cat.id}">${cat.name}</option>
                                        </c:forEach>
                                    </select>
                                </div>
                                <div class="mb-3">
                                    <label class="form-label">价格</label>
                                    <input type="number" name="price" id="editProductPrice" step="0.01" class="form-control" required min="0">
                                </div>
                                <div class="mb-3">
                                    <label class="form-label">库存</label>
                                    <input type="number" name="stock" id="editProductStock" class="form-control" required min="0">
                                </div>
                                <div class="mb-3">
                                    <label class="form-label">状态</label>
                                    <select name="status" id="editProductStatus" class="form-select">
                                        <option value="ON_SALE">在售</option>
                                        <option value="OFF_SHELF">下架</option>
                                    </select>
                                </div>
                            </div>
                            <div class="col-md-6">
                                <div class="mb-3">
                                    <label class="form-label">主图</label>
                                    <div class="input-group">
                                        <input type="text" name="mainImage" id="editMainImage" class="form-control">
                                        <input type="file" id="editImageFile" class="form-control" accept="image/*">
                                        <button class="btn btn-outline-secondary" type="button" onclick="uploadEditImage()">上传</button>
                                    </div>
                                    <div id="editImagePreview" class="mt-2"></div>
                                </div>
                                <div class="mb-3">
                                    <label class="form-label">商品描述</label>
                                    <textarea name="description" id="editDescEditor" class="form-control" rows="8"></textarea>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">取消</button>
                        <button type="submit" class="btn btn-primary">保存修改</button>
                    </div>
                </form>
            </div>
        </div>
    </div>

    <!-- 订单管理 -->
    <!-- 订单管理 -->
    <div class="card mb-4">
        <div class="card-header d-flex justify-content-between align-items-center">
            <h5 class="mb-0">订单管理</h5>
            <form method="get" action="shop-admin" class="d-flex" style="max-width: 500px;" id="orderSearchForm">
                <input type="hidden" name="tab" value="orders">
                <input type="hidden" name="scrollTo" value="orders-section">
                <div class="input-group input-group-sm">
                    <input type="text" name="orderKeyword" class="form-control" placeholder="订单号/地址/商品名称"
                           value="${param.orderKeyword}" id="orderSearchInput">
                    <select name="orderStatus" class="form-select" style="max-width: 130px;">
                        <option value="">所有状态</option>
                        <option value="WAIT_PAY" ${param.orderStatus == 'WAIT_PAY' ? 'selected' : ''}>待付款</option>
                        <option value="PAID" ${param.orderStatus == 'PAID' ? 'selected' : ''}>已付款</option>
                        <option value="SHIPPED" ${param.orderStatus == 'SHIPPED' ? 'selected' : ''}>已发货</option>
                        <option value="RECEIVED" ${param.orderStatus == 'RECEIVED' ? 'selected' : ''}>已收货</option>
                        <option value="CANCELLED" ${param.orderStatus == 'CANCELLED' ? 'selected' : ''}>已取消</option>
                        <option value="COMMENTED" ${param.orderStatus == 'COMMENTED' ? 'selected' : ''}>已评价</option>
                    </select>
                    <button type="submit" class="btn btn-primary">查询</button>
                    <c:if test="${not empty param.orderKeyword or not empty param.orderStatus}">
                        <a href="shop-admin?tab=orders" class="btn btn-outline-secondary">重置</a>
                    </c:if>
                </div>
            </form>
        </div>
        <div class="card-body" id="orders-section">
            <!-- 查询结果提示 -->
            <c:if test="${not empty orderSearchMessage}">
                <div class="alert alert-info alert-dismissible fade show mb-3" role="alert">
                    <div class="d-flex justify-content-between align-items-center">
                        <div>
                                ${orderSearchMessage}
                            <c:if test="${not empty param.orderKeyword}">
                                <span class="ms-2">关键词: "${param.orderKeyword}"</span>
                            </c:if>
                            <c:if test="${not empty param.orderStatus}">
                        <span class="ms-2">状态:
                            <c:choose>
                                <c:when test="${param.orderStatus == 'WAIT_PAY'}">待付款</c:when>
                                <c:when test="${param.orderStatus == 'PAID'}">已付款</c:when>
                                <c:when test="${param.orderStatus == 'SHIPPED'}">已发货</c:when>
                                <c:when test="${param.orderStatus == 'RECEIVED'}">已收货</c:when>
                                <c:when test="${param.orderStatus == 'CANCELLED'}">已取消</c:when>
                                <c:when test="${param.orderStatus == 'COMMENTED'}">已评价</c:when>
                            </c:choose>
                        </span>
                            </c:if>
                        </div>
                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                </div>
            </c:if>

            <c:if test="${empty orders}">
                <div class="text-center py-5">
                    <i class="bi bi-inbox fs-1 text-muted"></i>
                    <p class="text-muted mt-3">
                        <c:choose>
                            <c:when test="${not empty param.orderKeyword or not empty param.orderStatus}">
                                未找到符合条件的订单
                            </c:when>
                            <c:otherwise>
                                暂无订单
                            </c:otherwise>
                        </c:choose>
                    </p>
                </div>
            </c:if>

            <c:forEach var="order" items="${orders}">
                <div class="border rounded p-3 mb-3">
                    <div class="row">
                        <div class="col-md-7">
                            <div class="mb-2">
                                <strong>订单号：</strong>
                                <span class="text-primary fw-bold">${order.orderNo}</span>
                                <small class="text-muted ms-2">
                                    <i class="bi bi-calendar"></i>
                                    <fmt:formatDate value="${order.createTime}" pattern="yyyy-MM-dd HH:mm:ss"/>
                                </small>
                            </div>
                            <div class="row">
                                <div class="col-md-6">
                                    <div class="mb-2">
                                        <strong>总金额：</strong>
                                        <span class="fw-bold text-danger">￥${order.totalAmount}</span>
                                    </div>
                                    <div class="mb-2">
                                        <strong>状态：</strong>
                                        <span class="badge
                                        ${order.status == 'WAIT_PAY' ? 'bg-secondary' : ''}
                                        ${order.status == 'PAID' ? 'bg-primary' : ''}
                                        ${order.status == 'SHIPPED' ? 'bg-info' : ''}
                                        ${order.status == 'RECEIVED' ? 'bg-success' : ''}
                                        ${order.status == 'CANCELLED' ? 'bg-danger' : ''}
                                        ${order.status == 'COMMENTED' ? 'bg-success' : ''}">
                                        <c:choose>
                                            <c:when test="${order.status == 'WAIT_PAY'}">待付款</c:when>
                                            <c:when test="${order.status == 'PAID'}">已付款</c:when>
                                            <c:when test="${order.status == 'SHIPPED'}">已发货</c:when>
                                            <c:when test="${order.status == 'RECEIVED'}">已收货</c:when>
                                            <c:when test="${order.status == 'CANCELLED'}">已取消</c:when>
                                            <c:when test="${order.status == 'COMMENTED'}">已评价</c:when>
                                            <c:otherwise>${order.status}</c:otherwise>
                                        </c:choose>
                                    </span>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="mb-2">
                                        <strong>地址：</strong>
                                        <span>${order.address}</span>
                                    </div>
                                    <div class="mb-2">
                                        <strong>支付方式：</strong>
                                        <span>
                                        <c:choose>
                                            <c:when test="${order.payType == 'ALIPAY'}">支付宝</c:when>
                                            <c:when test="${order.payType == 'WECHAT'}">微信支付</c:when>
                                            <c:when test="${order.payType == 'BALANCE'}">余额支付</c:when>
                                            <c:otherwise>${order.payType}</c:otherwise>
                                        </c:choose>
                                    </span>
                                    </div>
                                </div>
                            </div>

                            <!-- 订单商品列表 -->
                            <!-- 订单商品列表 - 修改这部分，确保始终显示 -->
                            <c:set var="orderItemsKey" value="orderItems_${order.id}"/>
                            <c:if test="${not empty requestScope[orderItemsKey]}">
                                <div class="mt-3">
                                    <strong>商品清单：</strong>
                                    <div class="mt-2">
                                        <c:forEach var="item" items="${requestScope[orderItemsKey]}" varStatus="vs">
                                            <div class="d-flex align-items-center mb-2 p-2 bg-light rounded">
                                                <c:if test="${not empty item[4]}">
                                                    <img src="${item[4]}" alt="${item[0]}"
                                                         class="img-thumbnail me-2" style="width: 50px; height: 50px; object-fit: cover;"
                                                         onerror="this.src='https://via.placeholder.com/50x50?text=商品'">
                                                </c:if>
                                                <c:if test="${empty item[4]}">
                                                    <div class="me-2" style="width: 50px; height: 50px; background: #f8f9fa; display: flex; align-items: center; justify-content: center;">
                                                        <i class="bi bi-box text-muted"></i>
                                                    </div>
                                                </c:if>
                                                <div class="flex-grow-1">
                                                    <div class="fw-medium">${item[0]}</div>
                                                    <div class="text-muted small">
                                                        单价: ￥${item[1]} × 数量: ${item[2]}
                                                        <span class="ms-2 fw-medium">小计: ￥${item[3]}</span>
                                                    </div>
                                                </div>
                                            </div>
                                        </c:forEach>
                                    </div>
                                </div>
                            </c:if>
                        </div>
                        <div class="col-md-5">
                            <!-- 操作按钮区域 -->
                            <div class="d-flex flex-column h-100">
                                <div class="mb-3">
                                    <strong>订单操作：</strong>
                                </div>

                                <c:if test="${order.status == 'PAID'}">
                                    <form method="post" action="shop-admin" class="mb-2">
                                        <input type="hidden" name="action" value="ship">
                                        <input type="hidden" name="orderNo" value="${order.orderNo}">
                                        <div class="row g-2">
                                            <div class="col-md-5">
                                                <input type="text" name="company" class="form-control form-control-sm"
                                                       placeholder="物流公司" required value="顺丰">
                                            </div>
                                            <div class="col-md-5">
                                                <input type="text" name="trackingNo" class="form-control form-control-sm"
                                                       placeholder="运单号" required>
                                            </div>
                                            <div class="col-md-2">
                                                <button type="submit" class="btn btn-success btn-sm w-100">
                                                    <i class="bi bi-truck"></i> 发货
                                                </button>
                                            </div>
                                        </div>
                                        <small class="text-muted mt-1">常用物流：顺丰、中通、圆通</small>
                                    </form>
                                </c:if>

                                <div class="mt-auto">
                                    <div class="d-flex gap-2 flex-wrap">
                                        <c:if test="${order.status == 'PAID' || order.status == 'SHIPPED'}">
                                            <form method="post" action="shop-admin" class="d-inline">
                                                <input type="hidden" name="action" value="refund">
                                                <input type="hidden" name="orderNo" value="${order.orderNo}">
                                                <button type="submit" class="btn btn-danger btn-sm"
                                                        onclick="return confirm('确定要退款给顾客吗？退款将无法撤销！')">
                                                    <i class="bi bi-arrow-counterclockwise"></i> 退款
                                                </button>
                                            </form>
                                        </c:if>

                                        <c:if test="${order.status == 'SHIPPED'}">
                                            <button type="button" class="btn btn-info btn-sm"
                                                    onclick="showTrackingInfo('${order.orderNo}', '顺丰', 'SF123456789')">
                                                <i class="bi bi-truck"></i> 物流跟踪
                                            </button>
                                        </c:if>

<%--                                        <button type="button" class="btn btn-outline-primary btn-sm"--%>
<%--                                                onclick="viewOrderDetail('${order.orderNo}')">--%>
<%--                                            <i class="bi bi-eye"></i> 查看详情--%>
<%--                                        </button>--%>

                                        <!-- 快捷状态标签 -->
                                        <c:if test="${order.status == 'PAID'}">
                                            <span class="badge bg-warning">待发货</span>
                                        </c:if>
                                        <c:if test="${order.status == 'SHIPPED'}">
                                            <span class="badge bg-info">运输中</span>
                                        </c:if>
                                        <c:if test="${order.status == 'WAIT_PAY'}">
                                            <span class="badge bg-secondary">等待买家付款</span>
                                        </c:if>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>

                </div>
            </c:forEach>
        </div>
    </div>

    <!-- 物流信息模态框 -->
    <div class="modal fade" id="trackingModal" tabindex="-1">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title">物流信息</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <div class="mb-3">
                        <label class="form-label fw-medium">订单号</label>
                        <div id="modalOrderNo" class="text-primary fw-bold"></div>
                    </div>
                    <div class="mb-3">
                        <label class="form-label fw-medium">物流公司</label>
                        <div id="modalCompany" class="text-success fw-medium"></div>
                    </div>
                    <div class="mb-3">
                        <label class="form-label fw-medium">运单号</label>
                        <div id="modalTrackingNo" class="text-primary fw-medium"></div>
                    </div>
                    <div class="mb-3">
                        <label class="form-label fw-medium">物流状态</label>
                        <div>
                            <span class="badge bg-info">运输中</span>
                            <span class="text-muted ms-2 small">预计1-3天送达</span>
                        </div>
                    </div>
                    <div class="mt-4">
                        <a id="trackingLink" href="#" target="_blank" class="btn btn-outline-primary btn-sm">
                            <i class="bi bi-box-arrow-up-right"></i> 官方物流查询
                        </a>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">关闭</button>
                </div>
            </div>
        </div>
    </div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
    // 初始化CKEditor - 延迟加载，确保CKEditor已加载
    let descEditor, shopDescEditor, editDescEditor;

    function initCKEditor() {
        if (typeof CKEDITOR !== 'undefined') {
            try {
                // 确保DOM元素存在后再初始化
                const descEditorEl = document.getElementById('descEditor');
                const shopDescEditorEl = document.getElementById('shopDescEditor');

                if (descEditorEl && !descEditor) {
                    try {
                        descEditor = CKEDITOR.replace('descEditor');
                    } catch (e) {
                        console.warn('descEditor初始化失败:', e);
                    }
                }
                if (shopDescEditorEl && !shopDescEditor) {
                    try {
                        shopDescEditor = CKEDITOR.replace('shopDescEditor');
                    } catch (e) {
                        console.warn('shopDescEditor初始化失败:', e);
                    }
                }
            } catch (e) {
                console.warn('CKEditor初始化失败，将使用普通textarea:', e);
            }
        } else {
            // 如果CKEditor未加载，延迟重试（最多重试20次，即2秒）
            if (typeof initCKEditor.retryCount === 'undefined') {
                initCKEditor.retryCount = 0;
            }
            if (initCKEditor.retryCount < 20) {
                initCKEditor.retryCount++;
                setTimeout(initCKEditor, 100);
            } else {
                console.warn('CKEditor加载超时，将使用普通textarea');
            }
        }
    }

    // 等待CKEditor脚本加载完成后再初始化
    function waitForCKEditor() {
        if (typeof CKEDITOR !== 'undefined') {
            // CKEditor已加载，等待DOM准备就绪
            if (document.readyState === 'loading') {
                document.addEventListener('DOMContentLoaded', function() {
                    setTimeout(initCKEditor, 100);
                });
            } else {
                setTimeout(initCKEditor, 100);
            }
        } else {
            // CKEditor未加载，继续等待
            setTimeout(waitForCKEditor, 100);
        }
    }

    // 页面加载时开始等待CKEditor
    waitForCKEditor();

    // 上传Logo
    function uploadLogo() {
        const fileInput = document.getElementById('logoFile');
        if (!fileInput.files.length) {
            alert('请选择文件');
            return;
        }

        const file = fileInput.files[0];

        // 验证文件类型
        const allowedTypes = ['image/jpeg', 'image/jpg', 'image/png', 'image/gif', 'image/bmp', 'image/webp'];
        if (!allowedTypes.includes(file.type)) {
            alert('请选择图片文件（支持jpg, png, gif, bmp, webp格式）');
            return;
        }

        // 验证文件大小（限制为5MB）
        if (file.size > 5 * 1024 * 1024) {
            alert('图片大小不能超过5MB');
            return;
        }

        const formData = new FormData();
        formData.append('file', file);

        // 显示上传中提示
        const originalBtnText = document.querySelector('#shop-info button[onclick="uploadLogo()"]').textContent;
        document.querySelector('#shop-info button[onclick="uploadLogo()"]').textContent = '上传中...';
        document.querySelector('#shop-info button[onclick="uploadLogo()"]').disabled = true;

        fetch('upload', {
            method: 'POST',
            body: formData
        })
            .then(res => {
                if (!res.ok) {
                    throw new Error('上传失败: ' + res.status);
                }
                return res.text();
            })
            .then(url => {
                if (url && url !== 'fail') {
                    document.getElementById('logoUrl').value = url;
                    // 显示预览
                    const imgPreview = document.querySelector('#shop-info img.img-thumbnail');
                    if (imgPreview) {
                        imgPreview.src = url;
                        imgPreview.style.display = 'block';
                    } else {
                        // 创建新的预览图片
                        const logoDiv = document.querySelector('#shop-info .mb-3:has(#logoUrl)');
                        if (logoDiv) {
                            const img = document.createElement('img');
                            img.src = url;
                            img.className = 'img-thumbnail mt-2';
                            img.style.maxWidth = '150px';
                            img.alt = '店铺Logo';
                            img.onerror = function() {
                                this.style.display = 'none';
                                const errorDiv = document.createElement('div');
                                errorDiv.className = 'text-danger mt-2';
                                errorDiv.textContent = '图片加载失败，请检查URL';
                                this.parentNode.insertBefore(errorDiv, this.nextSibling);
                            };
                            logoDiv.appendChild(img);
                        }
                    }
                    alert('上传成功');
                } else {
                    alert('上传失败');
                }
            })
            .catch(err => {
                console.error('上传错误:', err);
                alert('上传失败: ' + err.message);
            })
            .finally(() => {
                // 恢复按钮状态
                document.querySelector('#shop-info button[onclick="uploadLogo()"]').textContent = originalBtnText;
                document.querySelector('#shop-info button[onclick="uploadLogo()"]').disabled = false;
                // 清空文件选择
                fileInput.value = '';
            });
    }

    // 上传商品图片
    function uploadImage() {
        const fileInput = document.getElementById('imageFile');
        if (!fileInput.files.length) {
            alert('请选择文件');
            return;
        }
        const formData = new FormData();
        formData.append('file', fileInput.files[0]);
        fetch('upload', {
            method: 'POST',
            body: formData
        })
            .then(res => {
                if (!res.ok) {
                    throw new Error('上传失败');
                }
                return res.text();
            })
            .then(url => {
                if (url && url !== 'fail') {
                    document.getElementById('mainImage').value = url;
                    const preview = document.getElementById('imagePreview');
                    if (preview) {
                        preview.innerHTML = '<img src="' + url + '" class="img-thumbnail" style="max-width: 200px;" onerror="this.style.display=\'none\'">';
                    }
                    alert('上传成功');
                } else {
                    alert('上传失败');
                }
            })
            .catch(err => {
                console.error(err);
                alert('上传失败：' + err.message);
            });
    }

    // 验证商品表单
    function validateProductForm() {
        const name = document.querySelector('#createProductForm input[name="name"]').value;
        const price = document.querySelector('#createProductForm input[name="price"]').value;
        const stock = document.querySelector('#createProductForm input[name="stock"]').value;
        if (!name || !price || !stock) {
            alert('请填写完整的商品信息');
            return false;
        }
        return true;
    }

    // 从按钮获取数据并编辑商品
    function editProductFromButton(button) {
        const id = button.getAttribute('data-product-id');
        const name = button.getAttribute('data-product-name');
        const price = button.getAttribute('data-product-price');
        const stock = button.getAttribute('data-product-stock');
        const description = button.getAttribute('data-product-description');
        const mainImage = button.getAttribute('data-product-image');
        const status = button.getAttribute('data-product-status');
        const categoryId = button.getAttribute('data-product-category');
        editProduct(id, name, price, stock, description, mainImage, status, categoryId);
    }

    // 编辑商品
    function editProduct(id, name, price, stock, description, mainImage, status, categoryId) {
        document.getElementById('editProductId').value = id;
        document.getElementById('editProductName').value = name || '';
        document.getElementById('editProductPrice').value = price || 0;
        document.getElementById('editProductStock').value = stock || 0;
        document.getElementById('editMainImage').value = mainImage || '';
        document.getElementById('editProductStatus').value = status || 'ON_SALE';
        document.getElementById('editCategoryId').value = categoryId || 0;

        // 直接设置textarea内容，不使用CKEditor
        const descTextarea = document.getElementById('editDescEditor');
        if (descTextarea) {
            descTextarea.value = description || '';
            descTextarea.style.visibility = 'visible';
            descTextarea.style.height = 'auto';
            descTextarea.style.opacity = '1';
        }

        const preview = document.getElementById('editImagePreview');
        if (preview) {
            if (mainImage) {
                preview.innerHTML = '<img src="' + mainImage + '" class="img-thumbnail" style="max-width: 200px;" onerror="this.style.display=\'none\'">';
            } else {
                preview.innerHTML = '';
            }
        }

        const modal = new bootstrap.Modal(document.getElementById('editProductModal'));
        modal.show();
    }

    // 上传编辑图片
    function uploadEditImage() {
        const fileInput = document.getElementById('editImageFile');
        if (!fileInput.files.length) {
            alert('请选择文件');
            return;
        }
        const formData = new FormData();
        formData.append('file', fileInput.files[0]);
        fetch('upload', {
            method: 'POST',
            body: formData
        })
            .then(res => {
                if (!res.ok) {
                    throw new Error('上传失败');
                }
                return res.text();
            })
            .then(url => {
                if (url && url !== 'fail') {
                    document.getElementById('editMainImage').value = url;
                    const preview = document.getElementById('editImagePreview');
                    if (preview) {
                        preview.innerHTML = '<img src="' + url + '" class="img-thumbnail" style="max-width: 200px;" onerror="this.style.display=\'none\'">';
                    }
                    alert('上传成功');
                } else {
                    alert('上传失败');
                }
            })
            .catch(err => {
                console.error(err);
                alert('上传失败：' + err.message);
            });
    }

    function submitShopForm(event) {
        return true;
    }

    // 页面加载时根据tab参数切换标签
    window.addEventListener('DOMContentLoaded', function() {
        const urlParams = new URLSearchParams(window.location.search);
        const tab = urlParams.get('tab');
        const page = urlParams.get('page');

        if (tab === 'products') {
            const listTab = document.getElementById('list-product-tab');
            const listPane = document.getElementById('list-product');
            const addTab = document.getElementById('add-product-tab');
            const addPane = document.getElementById('add-product');

            if (listTab && listPane && addTab && addPane) {
                addTab.classList.remove('active');
                addPane.classList.remove('show', 'active');
                listTab.classList.add('active');
                listPane.classList.add('show', 'active');
            }

            if (page) {
                setTimeout(function() {
                    const pageLinks = document.querySelectorAll('.pagination a[href*="page=' + page + '"]');
                    if (pageLinks.length > 0) {
                        pageLinks[0].scrollIntoView({ behavior: 'smooth', block: 'center' });
                    }
                }, 300);
            }
        } else if (tab === 'shop') {
            setTimeout(function() {
                const shopInfo = document.getElementById('shop-info');
                if (shopInfo) {
                    shopInfo.scrollIntoView({ behavior: 'smooth', block: 'start' });
                }
            }, 100);
        }

        const alerts = document.querySelectorAll('.alert');
        alerts.forEach(function(alert) {
            setTimeout(function() {
                const bsAlert = new bootstrap.Alert(alert);
                bsAlert.close();
            }, 5000);
        });
    });

    function waitForCKEditorAndInit() {
        if (typeof CKEDITOR !== 'undefined') {
            CKEDITOR.on('instanceReady', function(evt) {
                const editor = evt.editor;
                const container = editor.container;
                if (container) {
                    container.style.opacity = '1';
                    container.style.transition = 'opacity 0.3s ease';
                }
            });

            initCKEditor();
        } else {
            setTimeout(function() {
                document.querySelectorAll('textarea[id$="Editor"]').forEach(el => {
                    el.style.visibility = 'visible';
                    el.style.height = 'auto';
                    el.style.opacity = '1';
                });
            }, 2000);
        }
    }

    window.addEventListener('DOMContentLoaded', function() {
        waitForCKEditorAndInit();
    });

    // 订单搜索验证
    function validateOrderSearch() {
        const keyword = document.getElementById('orderSearchInput').value.trim();
        const status = document.querySelector('select[name="orderStatus"]').value;

        if (!keyword && !status) {
            // 如果都没有输入，不做验证，允许提交查询所有订单
            return true;
        }

        if (keyword && keyword.length > 100) {
            alert('搜索关键词过长，请控制在100个字符以内');
            return false;
        }

        return true;
    }

    // 显示物流信息
    function showTrackingInfo(orderNo, company, trackingNo) {
        document.getElementById('modalOrderNo').textContent = orderNo;
        document.getElementById('modalCompany').textContent = company || '未填写';
        document.getElementById('modalTrackingNo').textContent = trackingNo || '未填写';

        // 根据物流公司生成查询链接（这里以顺丰为例）
        if (trackingNo) {
            let trackingLink = '#';
            if (company && company.includes('顺丰')) {
                trackingLink = `https://www.sf-express.com/cn/sc/dynamic_function/waybill/#search/bill-number/${trackingNo}`;
            } else if (company && company.includes('中通')) {
                trackingLink = `https://www.zto.com/trace/${trackingNo}`;
            } else if (company && company.includes('圆通')) {
                trackingLink = `https://www.yto.net.cn/track/trace.html?waybillNo=${trackingNo}`;
            }
            document.getElementById('trackingLink').href = trackingLink;
        }

        const modal = new bootstrap.Modal(document.getElementById('trackingModal'));
        modal.show();
    }

    // 页面加载时处理订单查询参数
    window.addEventListener('DOMContentLoaded', function() {
        const urlParams = new URLSearchParams(window.location.search);
        const tab = urlParams.get('tab');

        if (tab === 'orders') {
            setTimeout(function() {
                const ordersCard = document.querySelector('.card-header h5:contains("订单管理")')?.closest('.card');
                if (ordersCard) {
                    ordersCard.scrollIntoView({ behavior: 'smooth', block: 'start' });
                }
            }, 100);
        }

        // 如果有订单查询关键词，高亮显示
        const orderKeyword = urlParams.get('orderKeyword');
        if (orderKeyword) {
            highlightOrderSearchResults(orderKeyword);
        }
    });

    // 高亮搜索结果（可选功能）
    function highlightOrderSearchResults(keyword) {
        if (!keyword) return;

        const elements = document.querySelectorAll('.border.rounded .row');
        elements.forEach(element => {
            const text = element.textContent.toLowerCase();
            if (text.includes(keyword.toLowerCase())) {
                element.closest('.border.rounded').classList.add('border-primary', 'shadow-sm');
                element.closest('.border.rounded').style.borderWidth = '2px';
            }
        });
    }

    // 快捷查询按钮（可选功能）
    function quickSearch(status) {
        const statusMap = {
            'pending': 'WAIT_PAY',
            'paid': 'PAID',
            'shipped': 'SHIPPED'
        };

        if (statusMap[status]) {
            document.querySelector('select[name="orderStatus"]').value = statusMap[status];
            document.getElementById('orderSearchInput').value = '';
            document.querySelector('form[onsubmit="validateOrderSearch()"]').submit();
        }
    }

    // 订单搜索功能
    function validateOrderSearch() {
        const keyword = document.getElementById('orderSearchInput').value.trim();
        const status = document.querySelector('select[name="orderStatus"]').value;

        if (!keyword && !status) {
            // 如果没有查询条件，提示用户
            if (confirm('没有输入查询条件，将显示所有订单，确定吗？')) {
                return true;
            }
            return false;
        }

        if (keyword && keyword.length > 50) {
            alert('搜索关键词过长，请控制在50个字符以内');
            return false;
        }

        return true;
    }

    // 添加快捷查询
    function quickOrderSearch(status) {
        document.querySelector('select[name="orderStatus"]').value = status;
        document.getElementById('orderSearchInput').value = '';
        document.getElementById('orderSearchForm').submit();
    }

    // 显示物流信息
    function showTrackingInfo(orderNo, company, trackingNo) {
        const modal = new bootstrap.Modal(document.getElementById('trackingModal'));
        document.getElementById('modalOrderNo').textContent = orderNo;
        document.getElementById('modalCompany').textContent = company || '未填写';
        document.getElementById('modalTrackingNo').textContent = trackingNo || '未填写';

        // 根据物流公司生成查询链接
        if (trackingNo) {
            let trackingLink = '#';
            if (company.includes('顺丰')) {
                trackingLink = `https://www.sf-express.com/cn/sc/dynamic_function/waybill/#search/bill-number/${trackingNo}`;
            } else if (company.includes('中通')) {
                trackingLink = `https://www.zto.com/trace/${trackingNo}`;
            } else if (company.includes('圆通')) {
                trackingLink = `https://www.yto.net.cn/track/trace.html?waybillNo=${trackingNo}`;
            } else if (company.includes('申通')) {
                trackingLink = `https://www.sto.cn/queryBill?billNo=${trackingNo}`;
            }
            document.getElementById('trackingLink').href = trackingLink;
        }

        modal.show();
    }

    // 查看订单详情
    function viewOrderDetail(orderNo) {
        window.open('order-detail.jsp?orderNo=' + orderNo, '_blank');
    }

    // 页面加载时处理
    window.addEventListener('DOMContentLoaded', function() {
        const urlParams = new URLSearchParams(window.location.search);
        const tab = urlParams.get('tab');

        // 如果有查询参数，自动滚动到订单部分
        if (tab === 'orders' || urlParams.get('orderKeyword') || urlParams.get('orderStatus')) {
            setTimeout(() => {
                const ordersSection = document.querySelector('.card-header h5:contains("订单管理")')?.closest('.card');
                if (ordersSection) {
                    ordersSection.scrollIntoView({ behavior: 'smooth', block: 'start' });
                }
            }, 300);
        }

        // 绑定表单验证
        const orderSearchForm = document.getElementById('orderSearchForm');
        if (orderSearchForm) {
            orderSearchForm.onsubmit = validateOrderSearch;
        }
    });

    // 页面加载时处理滚动定位
    window.addEventListener('DOMContentLoaded', function() {
        const urlParams = new URLSearchParams(window.location.search);
        const tab = urlParams.get('tab');
        const scrollTo = urlParams.get('scrollTo');

        // 如果有滚动到订单部分的参数，执行滚动
        if (scrollTo === 'orders-section' || tab === 'orders') {
            setTimeout(() => {
                const ordersSection = document.getElementById('orders-section');
                if (ordersSection) {
                    ordersSection.scrollIntoView({
                        behavior: 'smooth',
                        block: 'start'
                    });

                    // 可选：高亮订单部分
                    const ordersCard = ordersSection.closest('.card');
                    if (ordersCard) {
                        ordersCard.style.boxShadow = '0 0 0 3px rgba(67, 97, 238, 0.3)';
                        ordersCard.style.transition = 'box-shadow 0.3s ease';

                        setTimeout(() => {
                            ordersCard.style.boxShadow = '';
                        }, 2000);
                    }
                }
            }, 300);
        }

        // 处理其他tab的参数
        if (tab === 'products') {
            const listTab = document.getElementById('list-product-tab');
            const listPane = document.getElementById('list-product');
            const addTab = document.getElementById('add-product-tab');
            const addPane = document.getElementById('add-product');

            if (listTab && listPane && addTab && addPane) {
                addTab.classList.remove('active');
                addPane.classList.remove('show', 'active');
                listTab.classList.add('active');
                listPane.classList.add('show', 'active');
            }
        } else if (tab === 'shop') {
            setTimeout(function() {
                const shopInfo = document.getElementById('shop-info');
                if (shopInfo) {
                    shopInfo.scrollIntoView({ behavior: 'smooth', block: 'start' });
                }
            }, 100);
        }

        // 自动关闭提示信息
        const alerts = document.querySelectorAll('.alert');
        alerts.forEach(function(alert) {
            setTimeout(function() {
                const bsAlert = new bootstrap.Alert(alert);
                bsAlert.close();
            }, 5000);
        });
    });

    // 订单搜索验证函数（如果需要）
    function validateOrderSearch() {
        const keyword = document.getElementById('orderSearchInput').value.trim();
        const status = document.querySelector('select[name="orderStatus"]').value;

        // 如果没有查询条件，提醒用户
        if (!keyword && !status) {
            if (confirm('没有输入查询条件，将显示所有订单，确定吗？')) {
                return true;
            }
            return false;
        }

        if (keyword && keyword.length > 50) {
            alert('搜索关键词过长，请控制在50个字符以内');
            return false;
        }

        return true;
    }

    // 绑定表单验证
    document.addEventListener('DOMContentLoaded', function() {
        const orderSearchForm = document.getElementById('orderSearchForm');
        if (orderSearchForm) {
            orderSearchForm.onsubmit = validateOrderSearch;
        }
    });

    // 重置按钮点击时也添加滚动参数
    document.addEventListener('DOMContentLoaded', function() {
        const resetLink = document.querySelector('a[href="shop-admin?tab=orders"]');
        if (resetLink) {
            resetLink.href = 'shop-admin?tab=orders&scrollTo=orders-section';
        }
    });

    // 添加快捷查询功能（可选）
    function quickOrderSearch(status) {
        // 清空其他查询条件
        document.getElementById('orderSearchInput').value = '';
        document.querySelector('select[name="orderStatus"]').value = status;

        // 提交表单
        document.getElementById('orderSearchForm').submit();
    }
</script>
</body>
</html>