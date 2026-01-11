<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.taobao.model.User" %>
<%@ page import="com.taobao.service.ProductService" %>
<%@ page import="com.taobao.service.CategoryService" %>
<%@ page import="com.taobao.model.Product" %>
<%@ page import="com.taobao.model.Category" %>
<%@ page import="java.util.List" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%
    User currentUser = (User) session.getAttribute("currentUser");
    ProductService productService = new ProductService();
    CategoryService categoryService = new CategoryService();
    List<Product> products = productService.listOnSaleProducts();
    List<Category> categories = categoryService.listAll();
    request.setAttribute("products", products);
    request.setAttribute("categories", categories);
%>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>哇塞淘宝大卖场 - 首页</title>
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

        /* 修改body为flex布局 */
        body {
            display: flex;
            flex-direction: column;
            min-height: 100vh;
            background-color: #f8f8f8;
            color: var(--text-dark);
            font-family: 'Segoe UI', 'Microsoft YaHei', sans-serif;
            margin: 0;
        }

        /* 主要内容区域设为flex:1，使其自动填充剩余空间 */
        .container.main-content {
            flex: 1;
        }

        .navbar-brand {
            color: var(--primary-color) !important;
            font-weight: bold;
            font-size: 1.5rem;
        }

        .nav-search {
            max-width: 500px;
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

        .category-sidebar {
            background: var(--white);
            border-radius: var(--radius);
            box-shadow: var(--shadow-light);
            padding: 20px;
            margin-bottom: 20px;
        }

        .category-sidebar h5 {
            color: var(--text-dark);
            border-bottom: 2px solid var(--primary-color);
            padding-bottom: 10px;
            margin-bottom: 15px;
        }

        .category-list {
            list-style: none;
            padding: 0;
            margin: 0;
        }

        .category-item {
            padding: 10px 15px;
            margin-bottom: 5px;
            border-radius: 6px;
            transition: var(--transition);
        }

        .category-item:hover {
            background-color: rgba(255, 68, 0, 0.1);
        }

        .category-item a {
            color: var(--text-dark);
            text-decoration: none;
            display: block;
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

        .section-title {
            color: var(--text-dark);
            font-weight: 600;
            margin-bottom: 20px;
            padding-bottom: 10px;
            border-bottom: 2px solid var(--primary-color);
            position: relative;
        }

        .section-title:after {
            content: '';
            position: absolute;
            bottom: -2px;
            left: 0;
            width: 80px;
            height: 2px;
            background: var(--primary-color);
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
            transform: translateY(-5px);
            box-shadow: var(--shadow);
            border-color: var(--primary-light);
        }

        .product-image {
            width: 100%;
            aspect-ratio: 1 / 1;
            object-fit: cover;
            background-color: #f9f9f9;
            padding: 10px;
        }

        .product-info {
            padding: 15px;
        }

        .product-title {
            font-size: 1rem;
            font-weight: 600;
            color: var(--text-dark);
            margin-bottom: 10px;
            height: 48px;
            overflow: hidden;
            display: -webkit-box;
            -webkit-line-clamp: 2;
            -webkit-box-orient: vertical;
        }

        .product-price {
            color: var(--primary-color);
            font-size: 1.25rem;
            font-weight: bold;
            margin-bottom: 10px;
        }

        .product-price:before {
            content: "¥";
            font-size: 0.9em;
            margin-right: 2px;
        }

        .product-stock {
            color: var(--text-light);
            font-size: 0.9rem;
            margin-bottom: 15px;
        }

        .btn-view-detail {
            background: var(--primary-color);
            color: white;
            border: none;
            padding: 8px 20px;
            border-radius: 20px;
            font-weight: 500;
            transition: var(--transition);
            width: 100%;
        }

        .btn-view-detail:hover {
            background: var(--primary-light);
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(255, 68, 0, 0.2);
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

        .empty-state {
            text-align: center;
            padding: 40px 20px;
            background: var(--white);
            border-radius: var(--radius);
            box-shadow: var(--shadow-light);
        }

        .empty-state i {
            font-size: 3rem;
            color: var(--text-lighter);
            margin-bottom: 15px;
        }

        .empty-state h5 {
            color: var(--text-light);
            margin-bottom: 10px;
        }

        /* 修改footer样式，使其固定在底部 */
        footer {
            background-color: #343a40;
            color: white;
            padding: 20px 0;
            margin-top: auto;
            width: 100%;
        }

        footer h5 {
            color: white;
            margin-bottom: 15px;
        }

        footer p {
            color: rgba(255, 255, 255, 0.8);
            margin-bottom: 10px;
        }

        @media (max-width: 768px) {
            .nav-search {
                margin: 10px 0;
            }

            .product-card {
                margin-bottom: 20px;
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
<body>
<nav class="navbar navbar-expand-lg navbar-light bg-white shadow-sm">
    <div class="container">
        <a class="navbar-brand" href="index.jsp">
            <i class="fas fa-shopping-bag me-2"></i>哇塞淘宝大卖场
        </a>

        <div class="nav-search flex-grow-1 mx-4">
            <form class="d-flex" action="product" method="get">
                <input type="hidden" name="action" value="search">
                <input class="form-control rounded-start-pill" type="search" name="keyword" placeholder="搜索商品名称...">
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

<!-- 主要内容的容器添加main-content类 -->
<div class="container main-content mt-4">
    <div class="row">
        <!-- 左侧分类导航 -->
        <div class="col-lg-3">
            <div class="category-sidebar">
                <h5><i class="fas fa-list me-2"></i>商品分类</h5>
                <ul class="category-list">
                    <li class="category-item active">
                        <a href="index.jsp" class="d-flex justify-content-between align-items-center">
                            <span>全部商品</span>
                            <i class="fas fa-chevron-right"></i>
                        </a>
                    </li>
                    <c:forEach var="c" items="${categories}">
                        <li class="category-item">
                            <a href="product?action=category&categoryId=${c.id}" class="d-flex justify-content-between align-items-center">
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
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h4 class="section-title m-0">热卖商品推荐</h4>
                <a href="product" class="text-decoration-none" style="color: var(--primary-color);">
                    查看更多 <i class="fas fa-arrow-right ms-1"></i>
                </a>
            </div>

            <div class="row g-4">
                <c:if test="${empty products}">
                    <div class="col-12">
                        <div class="empty-state">
                            <i class="fas fa-box-open"></i>
                            <h5>暂无商品</h5>
                            <p class="text-muted">快去添加一些商品吧</p>
                        </div>
                    </div>
                </c:if>

                <c:forEach var="p" items="${products}">
                    <div class="col-md-4 col-sm-6">
                        <div class="product-card">
                            <div class="position-relative">
                                <c:set var="imageUrl" value="${p.mainImage}"/>
                                <c:if test="${empty imageUrl or (imageUrl != '' and (fn:contains(imageUrl, 'via.placeholder.com') or fn:contains(imageUrl, '300x300.png')))}">
                                    <c:set var="imageUrl" value="data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMzAwIiBoZWlnaHQ9IjMwMCIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj48cmVjdCB3aWR0aD0iMzAwIiBoZWlnaHQ9IjMwMCIgZmlsbD0iI2U5ZWNlZiIvPjx0ZXh0IHg9IjUwJSIgeT0iNTAlIiBmb250LWZhbWlseT0iQXJpYWwiIGZvbnQtc2l6ZT0iMTgiIGZpbGw9IiM5OTk5OTkiIHRleHQtYW5jaG9yPSJtaWRkbGUiIGR5PSIuM2VtIj5ObyBJbWFnZTwvdGV4dD48L3N2Zz4="/>
                                </c:if>
                                <img src="${imageUrl}" class="product-image" alt="${p.name}"
                                     onerror="this.onerror=null; this.src='data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMzAwIiBoZWlnaHQ9IjMwMCIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj48cmVjdCB3aWR0aD0iMzAwIiBoZWlnaHQ9IjMwMCIgZmlsbD0iI2U5ZWNlZiIvPjx0ZXh0IHg9IjUwJSIgeT0iNTAlIiBmb250LWZhbWlseT0iQXJpYWwiIGZvbnQtc2l6ZT0iMTgiIGZpbGw9IiM5OTk5OTkiIHRleHQtYW5jaG9jPSJtaWRkbGUiIGR5PSIuM2VtIj5ObyBJbWFnZTwvdGV4dD48L3N2Zz4=';">
                                <c:if test="${p.salesVolume gt 100}">
                                    <span class="position-absolute top-0 start-0 bg-danger text-white px-2 py-1 small">
                                        <i class="fas fa-fire me-1"></i>热销
                                    </span>
                                </c:if>
                            </div>
                            <div class="product-info">
                                <h5 class="product-title">${p.name}</h5>
                                <div class="product-price">${p.price}</div>
                                <div class="product-stock">
                                    <i class="fas fa-box me-1"></i>库存：${p.stock}件
                                </div>
                                <a href="product?action=detail&id=${p.id}" class="btn btn-view-detail">
                                    <i class="fas fa-eye me-2"></i>查看详情
                                </a>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </div>
    </div>
</div>

<footer class="bg-dark text-white py-4">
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