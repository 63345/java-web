<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.taobao.model.User" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%
    User currentUser = (User) session.getAttribute("currentUser");
%>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>商品列表 - 哇塞淘宝大卖场</title>
    <link rel="stylesheet" href="https://unpkg.com/bootstrap@5.3.0/dist/css/bootstrap.min.css"
          onerror="this.onerror=null; this.href='https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css'">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        :root {
            --primary-color: #ff4400;
            --primary-light: #ff6a33;
            --secondary-color: #f5f5f5;
            --text-dark: #333;
            --text-light: #666;
            --text-lighter: #999;
            --border-color: #e0e0e0;
            --white: #ffffff;
            --shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
            --shadow-light: 0 2px 8px rgba(0, 0, 0, 0.05);
            --radius: 8px;
            --transition: all 0.3s ease;
        }

        body {
            background-color: #f8f8f8;
            color: var(--text-dark);
            font-family: 'Segoe UI', 'Microsoft YaHei', sans-serif;
        }

        .navbar-brand {
            color: var(--primary-color) !important;
            font-weight: bold;
            font-size: 1.5rem;
        }

        .nav-search {
            max-width: 500px;
        }

        .user-greeting {
            color: var(--text-dark);
            font-weight: 500;
        }

        .nav-actions .btn {
            border-radius: 20px;
            padding: 6px 20px;
            font-weight: 500;
        }

        /* 统一登录、注册按钮颜色 */
        .nav-actions .btn-primary {
            background: var(--primary-color);
            border-color: var(--primary-color);
            color: white;
        }

        .nav-actions .btn-primary:hover {
            background: var(--primary-light);
            border-color: var(--primary-light);
            color: white;
        }

        .nav-actions .btn-outline-primary {
            color: var(--primary-color);
            border-color: var(--primary-color);
        }

        .nav-actions .btn-outline-primary:hover {
            background: var(--primary-color);
            border-color: var(--primary-color);
            color: white;
        }

        .btn-cart {
            background: var(--primary-color);
            color: white;
            border: none;
        }

        .btn-cart:hover {
            background: var(--primary-light);
            color: white;
        }

        .btn-cart i {
            margin-right: 5px;
        }

        .nav-search .form-control:focus {
            border-color: var(--primary-color);
            box-shadow: 0 0 0 0.25rem rgba(255, 68, 0, 0.25);
        }

        .nav-search .btn {
            background-color: var(--primary-color);
            border-color: var(--primary-color);
            color: white;
        }

        .nav-search .btn:hover {
            background-color: var(--primary-light);
            border-color: var(--primary-light);
        }

        .filter-sidebar {
            background: var(--white);
            border-radius: var(--radius);
            box-shadow: var(--shadow-light);
            padding: 25px;
            margin-bottom: 20px;
        }

        .filter-header {
            color: var(--text-dark);
            font-weight: 600;
            border-bottom: 2px solid var(--primary-color);
            padding-bottom: 12px;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
        }

        .filter-header i {
            margin-right: 10px;
            color: var(--primary-color);
        }

        .form-label {
            font-weight: 500;
            color: var(--text-dark);
            margin-bottom: 8px;
        }

        .form-control, .form-select {
            border-color: var(--border-color);
            border-radius: 6px;
            padding: 10px 15px;
        }

        .form-control:focus, .form-select:focus {
            border-color: var(--primary-color);
            box-shadow: 0 0 0 0.25rem rgba(255, 68, 0, 0.15);
        }

        .input-group-text {
            background-color: #f9f9f9;
            border-color: var(--border-color);
        }

        .btn-primary {
            background: var(--primary-color);
            border: none;
            padding: 12px 24px;
            font-weight: 500;
            border-radius: 25px;
            transition: var(--transition);
        }

        .btn-primary:hover {
            background: var(--primary-light);
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(255, 68, 0, 0.2);
        }

        .btn-secondary {
            background: #6c757d;
            border: none;
            padding: 12px 24px;
            font-weight: 500;
            border-radius: 25px;
            transition: var(--transition);
        }

        .btn-secondary:hover {
            background: #5a6268;
            transform: translateY(-2px);
        }

        .category-nav {
            background: var(--white);
            border-radius: var(--radius);
            box-shadow: var(--shadow-light);
            margin-bottom: 20px;
        }

        .category-list {
            list-style: none;
            padding: 0;
            margin: 0;
        }

        .category-item {
            padding: 12px 20px;
            border-bottom: 1px solid var(--border-color);
            transition: var(--transition);
        }

        .category-item:last-child {
            border-bottom: none;
        }

        .category-item:hover {
            background-color: rgba(255, 68, 0, 0.05);
        }

        .category-item a {
            color: var(--text-dark);
            text-decoration: none;
            display: block;
            font-weight: 500;
        }

        .category-item:hover a {
            color: var(--primary-color);
        }

        .category-item.active {
            background-color: var(--primary-color);
        }

        .category-item.active a {
            color: var(--white);
        }

        .product-card {
            background: var(--white);
            border-radius: var(--radius);
            box-shadow: var(--shadow-light);
            overflow: hidden;
            transition: var(--transition);
            border: 1px solid var(--border-color);
            height: 100%;
        }

        .product-card:hover {
            transform: translateY(-8px);
            box-shadow: var(--shadow);
            border-color: var(--primary-light);
        }

        .product-image {
            width: 100%;
            aspect-ratio: 1 / 1;
            object-fit: cover;
            background-color: #f9f9f9;
            padding: 15px;
        }

        .product-info {
            padding: 20px;
        }

        .product-title {
            font-size: 1.1rem;
            font-weight: 600;
            color: var(--text-dark);
            margin-bottom: 12px;
            height: 52px;
            overflow: hidden;
            display: -webkit-box;
            -webkit-line-clamp: 2;
            -webkit-box-orient: vertical;
        }

        .product-price {
            color: var(--primary-color);
            font-size: 1.4rem;
            font-weight: bold;
            margin-bottom: 10px;
        }

        .product-price:before {
            content: "¥";
            font-size: 0.9em;
            margin-right: 2px;
        }

        .product-meta {
            color: var(--text-light);
            font-size: 0.9rem;
            margin-bottom: 15px;
        }

        .product-meta i {
            margin-right: 5px;
        }

        .btn-view-detail {
            background: linear-gradient(135deg, var(--primary-color), var(--primary-light));
            color: white;
            border: none;
            padding: 10px 25px;
            border-radius: 25px;
            font-weight: 500;
            transition: var(--transition);
            width: 100%;
        }

        .btn-view-detail:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 15px rgba(255, 68, 0, 0.3);
            color: white;
        }

        .page-header {
            background: linear-gradient(135deg, var(--primary-color) 0%, var(--primary-light) 100%);
            color: white;
            padding: 30px;
            border-radius: var(--radius);
            margin-bottom: 30px;
        }

        .page-header h4 {
            font-weight: 600;
            margin-bottom: 5px;
        }

        .page-header .subtitle {
            opacity: 0.9;
            font-size: 0.95rem;
        }

        .empty-state {
            text-align: center;
            padding: 60px 20px;
            background: var(--white);
            border-radius: var(--radius);
            box-shadow: var(--shadow-light);
        }

        .empty-state i {
            font-size: 4rem;
            color: #ddd;
            margin-bottom: 20px;
        }

        .empty-state h5 {
            color: var(--text-light);
            margin-bottom: 15px;
        }

        .empty-state p {
            color: var(--text-lighter);
            margin-bottom: 20px;
        }

        .breadcrumb {
            background: transparent;
            padding: 0;
            margin-bottom: 20px;
        }

        .breadcrumb-item a {
            color: var(--primary-color);
            text-decoration: none;
        }

        .breadcrumb-item.active {
            color: var(--text-light);
        }

        .pagination {
            justify-content: center;
            margin-top: 30px;
        }

        .page-link {
            color: var(--primary-color);
            border-color: var(--border-color);
            margin: 0 5px;
            border-radius: 6px;
        }

        .page-link:hover {
            background-color: rgba(255, 68, 0, 0.1);
            border-color: var(--primary-color);
        }

        .page-item.active .page-link {
            background-color: var(--primary-color);
            border-color: var(--primary-color);
        }

        @media (max-width: 768px) {
            .nav-search {
                margin: 10px 0;
                max-width: 100%;
            }

            .filter-sidebar, .category-nav {
                margin-bottom: 15px;
            }

            .product-card {
                margin-bottom: 20px;
            }

            .page-header {
                padding: 20px;
                text-align: center;
            }
        }
    </style>
    <script>
        (function() {
            const placeholder = 'data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMzAwIiBoZWlnaHQ9IjMwMCIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj48cmVjdCB3aWR0aD0iMzAwIiBoZWlnaHQ9IjMwMCIgZmlsbD0iI2U5ZWNlZiIvPjx0ZXh0IHg9IjUwJSIgeT0iNTAlIiBmb250LWZhbWlseT0iQXJpYWwiIGZvbnQtc2l6ZT0iMTgiIGZpbGw9IiM5OTk5OTkiIHRleHQtYW5jaG9yPSJtaWRkbGUiIGR5PSIuM2VtIj5ObyBJbWFnZTwvdGV4dD48L3N2Zz4=';
            document.addEventListener('DOMContentLoaded', function() {
                const images = document.querySelectorAll('img');
                images.forEach(function(img) {
                    if (img.src && (img.src.indexOf('via.placeholder.com') !== -1 || img.src.indexOf('300x300.png') !== -1)) {
                        img.src = placeholder;
                    }
                    img.onerror = function() {
                        this.onerror = null;
                        this.src = placeholder;
                    };
                });
            });
        })();
    </script>
</head>
<body class="bg-light">
<nav class="navbar navbar-expand-lg navbar-light bg-white shadow-sm sticky-top">
    <div class="container">
        <a class="navbar-brand" href="index.jsp">
            <i class="fas fa-shopping-bag me-2"></i>哇塞淘宝大卖场
        </a>

        <div class="nav-search flex-grow-1 mx-4">
            <form class="d-flex" action="product" method="get">
                <input type="hidden" name="action" value="search">
                <input class="form-control rounded-start-pill" type="search" name="keyword" value="${keyword}" placeholder="搜索商品名称...">
                <button class="btn rounded-end-pill" type="submit">
                    <i class="fas fa-search"></i>
                </button>
            </form>
        </div>

        <div class="nav-actions d-flex align-items-center">
            <%
                if (currentUser == null) {
            %>
            <a href="login.jsp" class="btn btn-outline-primary me-2">登录</a>
            <a href="register.jsp" class="btn btn-primary">注册</a>
            <%
            } else {
            %>
            <span class="user-greeting me-3">
                <i class="fas fa-user-circle me-1"></i>欢迎，<%= currentUser.getUsername() %>
            </span>
            <%
                String role = currentUser.getRole();
                if ("ADMIN".equals(role)) {
            %>
            <a href="admin" class="btn btn-outline-primary me-2">运营后台</a>
            <%
            } else if ("SHOP".equals(role)) {
            %>
            <a href="shop-admin" class="btn btn-outline-primary me-2">店铺管理</a>
            <%
            } else if ("CUSTOMER".equals(role) || role == null) {
            %>
            <a href="user-center" class="btn btn-outline-secondary me-2">
                <i class="fas fa-user me-1"></i>个人中心
            </a>
            <a href="cart" class="btn btn-cart me-2">
                <i class="fas fa-shopping-cart"></i>购物车
            </a>
            <%
            } else {
            %>
            <a href="user-center" class="btn btn-outline-secondary me-2">个人中心</a>
            <a href="cart" class="btn btn-cart me-2">购物车</a>
            <%
                }
            %>
            <form method="post" action="auth" class="d-inline">
                <input type="hidden" name="action" value="logout">
                <button type="submit" class="btn btn-outline-danger">
                    <i class="fas fa-sign-out-alt"></i>
                </button>
            </form>
            <%
                }
            %>
        </div>
    </div>
</nav>

<div class="container mt-4">
    <nav aria-label="breadcrumb">
        <ol class="breadcrumb">
            <li class="breadcrumb-item"><a href="index.jsp"><i class="fas fa-home me-1"></i>首页</a></li>
            <li class="breadcrumb-item active">商品列表</li>
        </ol>
    </nav>

    <div class="page-header">
        <h4>
            <c:choose>
                <c:when test="${not empty currentCategory}">
                    ${currentCategory.name}
                </c:when>
                <c:otherwise>
                    全部商品
                </c:otherwise>
            </c:choose>
        </h4>
        <div class="subtitle">
            <c:if test="${not empty keyword}">
                搜索结果："${keyword}"
            </c:if>
            <c:if test="${not empty minPrice or not empty maxPrice}">
                <c:if test="${not empty keyword}"> | </c:if>
                <c:if test="${not empty minPrice}">最低¥${minPrice} </c:if>
                <c:if test="${not empty maxPrice}">最高¥${maxPrice}</c:if>
            </c:if>
        </div>
    </div>

    <div class="row">
        <!-- 左侧筛选条件 -->
        <div class="col-lg-3">
            <div class="filter-sidebar">
                <div class="filter-header">
                    <i class="fas fa-filter"></i>筛选条件
                </div>
                <form action="product" method="get">
                    <input type="hidden" name="action" value="search">

                    <div class="mb-4">
                        <label for="keyword" class="form-label">
                            <i class="fas fa-search me-1"></i>关键词
                        </label>
                        <input type="text" class="form-control" id="keyword" name="keyword"
                               value="${keyword}" placeholder="输入商品名称">
                    </div>

                    <div class="mb-4">
                        <label for="categoryId" class="form-label">
                            <i class="fas fa-tags me-1"></i>商品分类
                        </label>
                        <select class="form-select" id="categoryId" name="categoryId">
                            <option value="">全部分类</option>
                            <c:forEach var="c" items="${categories}">
                                <option value="${c.id}" ${selectedCategoryId != null && selectedCategoryId == c.id ? 'selected' : ''}>
                                        ${c.name}
                                </option>
                            </c:forEach>
                        </select>
                    </div>

                    <div class="mb-4">
                        <label class="form-label">
                            <i class="fas fa-money-bill-wave me-1"></i>价格区间
                        </label>
                        <div class="row g-2 mb-2">
                            <div class="col">
                                <div class="input-group">
                                    <span class="input-group-text">¥</span>
                                    <input type="number" class="form-control" name="minPrice"
                                           value="${minPrice}" placeholder="最低价" min="0" step="0.01">
                                </div>
                            </div>
                            <div class="col-auto d-flex align-items-center">
                                <span class="text-muted">至</span>
                            </div>
                            <div class="col">
                                <div class="input-group">
                                    <span class="input-group-text">¥</span>
                                    <input type="number" class="form-control" name="maxPrice"
                                           value="${maxPrice}" placeholder="最高价" min="0" step="0.01">
                                </div>
                            </div>
                        </div>
                    </div>

                    <button type="submit" class="btn btn-primary w-100 mb-2">
                        <i class="fas fa-search me-2"></i>搜索
                    </button>
                    <a href="product" class="btn btn-secondary w-100">
                        <i class="fas fa-redo me-2"></i>重置条件
                    </a>
                </form>
            </div>

            <div class="category-nav">
                <div class="filter-header px-4 pt-3">
                    <i class="fas fa-list"></i>快速分类
                </div>
                <ul class="category-list">
                    <li class="category-item ${empty currentCategory ? 'active' : ''}">
                        <a href="product" class="d-flex justify-content-between align-items-center">
                            <span>全部商品</span>
                            <i class="fas fa-chevron-right"></i>
                        </a>
                    </li>
                    <c:forEach var="c" items="${categories}">
                        <li class="category-item ${not empty currentCategory && currentCategory.id == c.id ? 'active' : ''}">
                            <a href="product?action=category&categoryId=${c.id}"
                               class="d-flex justify-content-between align-items-center">
                                <span>${c.name}</span>
                                <i class="fas fa-chevron-right"></i>
                            </a>
                        </li>
                    </c:forEach>
                </ul>
            </div>
        </div>

        <!-- 右侧商品列表 -->
        <div class="col-lg-9">
            <div class="row g-4">
                <c:if test="${empty products}">
                    <div class="col-12">
                        <div class="empty-state">
                            <i class="fas fa-search"></i>
                            <h5>没有找到符合条件的商品</h5>
                            <p class="text-muted">尝试调整筛选条件或搜索其他关键词</p>
                            <a href="product" class="btn btn-primary">
                                <i class="fas fa-redo me-2"></i>查看所有商品
                            </a>
                        </div>
                    </div>
                </c:if>

                <c:forEach var="p" items="${products}">
                    <div class="col-xl-4 col-md-6">
                        <div class="product-card">
                            <div class="position-relative">
                                <c:set var="imageUrl" value="${p.mainImage}"/>
                                <c:if test="${empty imageUrl or (imageUrl != '' and (fn:contains(imageUrl, 'via.placeholder.com') or fn:contains(imageUrl, '300x300.png')))}">
                                    <c:set var="imageUrl" value="data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMzAwIiBoZWlnaHQ9IjMwMCIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj48cmVjdCB3aWR0aD0iMzAwIiBoZWlnaHQ9IjMwMCIgZmlsbD0iI2U5ZWNlZiIvPjx0ZXh0IHg9IjUwJSIgeT0iNTAlIiBmb250LWZhbWlseT0iQXJpYWwiIGZvbnQtc2l6ZT0iMTgiIGZpbGw9IiM5OTk5OTkiIHRleHQtYW5jaG9yPSJtaWRkbGUiIGR5PSIuM2VtIj5ObyBJbWFnZTwvdGV4dD48L3N2Zz4="/>
                                </c:if>
                                <img src="${imageUrl}" class="product-image" alt="${p.name}"
                                     onerror="this.onerror=null; this.src='data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMzAwIiBoZWlnaHQ9IjMwMCIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj48cmVjdCB3aWR0aD0iMzAwIiBoZWlnaHQ9IjMwMCIgZmlsbD0iI2U5ZWNlZiIvPjx0ZXh0IHg9IjUwJSIgeT0iNTAlIiBmb250LWZhbWlseT0iQXJpYWwiIGZvbnQtc2lplPT0iMTgiIGZpbGw9IiM5OTk5OTkiIHRleHQtYW5jaG9yPSJtaWRkbGUiIGR5PSIuM2VtIj5ObyBJbWFnZTwvdGV4dD48L3N2Zz4=';">
                                <c:if test="${p.salesVolume gt 50}">
                                    <span class="position-absolute top-0 start-0 bg-danger text-white px-3 py-1 small rounded-end">
                                        <i class="fas fa-fire me-1"></i>热销${p.salesVolume}件
                                    </span>
                                </c:if>
                            </div>
                            <div class="product-info">
                                <h5 class="product-title">${p.name}</h5>
                                <div class="product-price">${p.price}</div>
                                <div class="product-meta">
                                    <div class="mb-2">
                                        <i class="fas fa-box"></i> 库存：${p.stock}件
                                    </div>
                                    <c:if test="${not empty category}">
                                        <div>
                                            <i class="fas fa-tag"></i> 分类：${category.name}
                                        </div>
                                    </c:if>
                                </div>
                                <a href="product?action=detail&id=${p.id}" class="btn btn-view-detail">
                                    <i class="fas fa-shopping-cart me-2"></i>查看详情
                                </a>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </div>
    </div>
</div>

<footer class="bg-dark text-white mt-5 py-4">
    <div class="container">
        <div class="row">
            <div class="col-md-6">
                <h5><i class="fas fa-shopping-bag me-2"></i>哇塞淘宝大卖场</h5>
                <p class="mb-0">为您提供优质的商品和便捷的购物体验</p>
            </div>
            <div class="col-md-6 text-end">
                <p class="mb-0">© 2025 哇塞淘宝大卖场 版权所有</p>
            </div>
        </div>
    </div>
</footer>
</body>
</html>
