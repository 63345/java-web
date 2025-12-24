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
<html>
<head>
    <title>简易淘宝首页</title>
    <link rel="stylesheet" href="https://unpkg.com/bootstrap@5.3.0/dist/css/bootstrap.min.css" 
          onerror="this.onerror=null; this.href='https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css'">
    <script>
        // 立即执行，在图片加载前替换URL
        (function() {
            const placeholder = 'data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMzAwIiBoZWlnaHQ9IjMwMCIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj48cmVjdCB3aWR0aD0iMzAwIiBoZWlnaHQ9IjMwMCIgZmlsbD0iI2U5ZWNlZiIvPjx0ZXh0IHg9IjUwJSIgeT0iNTAlIiBmb250LWZhbWlseT0iQXJpYWwiIGZvbnQtc2l6ZT0iMTgiIGZpbGw9IiM5OTk5OTkiIHRleHQtYW5jaG9yPSJtaWRkbGUiIGR5PSIuM2VtIj5ObyBJbWFnZTwvdGV4dD48L3N2Zz4=';
            // 在DOM加载前就处理图片
            document.addEventListener('DOMContentLoaded', function() {
                const images = document.querySelectorAll('img');
                images.forEach(function(img) {
                    // 检查并替换 via.placeholder.com 的URL
                    if (img.src && (img.src.indexOf('via.placeholder.com') !== -1 || img.src.indexOf('300x300.png') !== -1)) {
                        img.src = placeholder;
                    }
                    // 添加错误处理
                    img.onerror = function() {
                        this.onerror = null;
                        this.src = placeholder;
                    };
                });
            });
            // 也处理动态添加的图片
            const observer = new MutationObserver(function(mutations) {
                mutations.forEach(function(mutation) {
                    mutation.addedNodes.forEach(function(node) {
                        if (node.nodeType === 1) {
                            if (node.tagName === 'IMG') {
                                if (node.src && (node.src.indexOf('via.placeholder.com') !== -1 || node.src.indexOf('300x300.png') !== -1)) {
                                    node.src = placeholder;
                                }
                            }
                            const imgs = node.querySelectorAll && node.querySelectorAll('img');
                            if (imgs) {
                                imgs.forEach(function(img) {
                                    if (img.src && (img.src.indexOf('via.placeholder.com') !== -1 || img.src.indexOf('300x300.png') !== -1)) {
                                        img.src = placeholder;
                                    }
                                });
                            }
                        }
                    });
                });
            });
            if (document.body) {
                observer.observe(document.body, { childList: true, subtree: true });
            } else {
                document.addEventListener('DOMContentLoaded', function() {
                    observer.observe(document.body, { childList: true, subtree: true });
                });
            }
        })();
    </script>
</head>
<body>
<nav class="navbar navbar-expand-lg navbar-light bg-light">
    <div class="container-fluid">
        <a class="navbar-brand" href="index.jsp">简易淘宝</a>
        <form class="d-flex" action="product" method="get">
            <input type="hidden" name="action" value="search">
            <input class="form-control me-2" type="search" name="keyword" placeholder="搜索商品">
            <button class="btn btn-outline-success" type="submit">搜索</button>
        </form>
        <div class="d-flex">
            <%
                if (currentUser == null) {
            %>
            <a href="login.jsp" class="btn btn-outline-primary me-2">登录</a>
            <a href="register.jsp" class="btn btn-primary">注册</a>
            <%
                } else {
            %>
            <span class="navbar-text me-3">欢迎，<%= currentUser.getUsername() %></span>
            <%
                String role = currentUser.getRole();
                // 严格按角色显示对应功能
                if ("ADMIN".equals(role)) {
                    // 运营商角色：显示运营商后台
            %>
            <a href="admin" class="btn btn-outline-primary me-2">运营商后台</a>
            <%
                } else if ("SHOP".equals(role)) {
                    // 店铺角色：显示店铺管理
            %>
            <a href="shop-admin" class="btn btn-outline-primary me-2">店铺管理</a>
            <%
                } else if ("CUSTOMER".equals(role) || role == null) {
                    // 顾客角色或未设置角色：显示顾客功能（个人中心、购物车）
            %>
            <a href="user-center" class="btn btn-outline-secondary me-2">个人中心</a>
            <a href="cart" class="btn btn-outline-success me-2">购物车</a>
            <%
                } else {
                    // 其他未知角色：默认显示顾客功能
            %>
            <a href="user-center" class="btn btn-outline-secondary me-2">个人中心</a>
            <a href="cart" class="btn btn-outline-success me-2">购物车</a>
            <%
                }
            %>
            <form method="post" action="auth" class="d-inline">
                <input type="hidden" name="action" value="logout">
                <button type="submit" class="btn btn-outline-danger">退出</button>
            </form>
            <%
                }
            %>
        </div>
    </div>
</nav>

<div class="container mt-4">
    <div class="row">
        <div class="col-md-3 mb-3">
            <div class="card shadow-sm">
                <div class="card-header bg-white">
                    <strong>按分类浏览</strong>
                </div>
                <ul class="list-group list-group-flush">
                    <c:forEach var="c" items="${categories}">
                        <li class="list-group-item">
                            <a href="product?action=category&categoryId=${c.id}" class="text-decoration-none">
                                ${c.name}
                            </a>
                        </li>
                    </c:forEach>
                </ul>
            </div>
        </div>
        <div class="col-md-9">
            <h3>热卖商品</h3>
            <div class="row">
                <c:if test="${empty products}">
                    <p>暂无商品。</p>
                </c:if>
                <c:forEach var="p" items="${products}">
                    <div class="col-md-4 mb-4">
                        <div class="card h-100 shadow-sm">
                            <c:set var="imageUrl" value="${p.mainImage}"/>
                            <c:if test="${empty imageUrl or (imageUrl != '' and (fn:contains(imageUrl, 'via.placeholder.com') or fn:contains(imageUrl, '300x300.png')))}">
                                <c:set var="imageUrl" value="data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMzAwIiBoZWlnaHQ9IjMwMCIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj48cmVjdCB3aWR0aD0iMzAwIiBoZWlnaHQ9IjMwMCIgZmlsbD0iI2U5ZWNlZiIvPjx0ZXh0IHg9IjUwJSIgeT0iNTAlIiBmb250LWZhbWlseT0iQXJpYWwiIGZvbnQtc2l6ZT0iMTgiIGZpbGw9IiM5OTk5OTkiIHRleHQtYW5jaG9yPSJtaWRkbGUiIGR5PSIuM2VtIj5ObyBJbWFnZTwvdGV4dD48L3N2Zz4="/>
                            </c:if>
                            <img src="${imageUrl}" class="card-img-top" alt="${p.name}" 
                                 style="height: 200px; object-fit: cover;"
                                 onerror="this.onerror=null; this.src='data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMzAwIiBoZWlnaHQ9IjMwMCIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj48cmVjdCB3aWR0aD0iMzAwIiBoZWlnaHQ9IjMwMCIgZmlsbD0iI2U5ZWNlZiIvPjx0ZXh0IHg9IjUwJSIgeT0iNTAlIiBmb250LWZhbWlseT0iQXJpYWwiIGZvbnQtc2l6ZT0iMTgiIGZpbGw9IiM5OTk5OTkiIHRleHQtYW5jaG9yPSJtaWRkbGUiIGR5PSIuM2VtIj5ObyBJbWFnZTwvdGV4dD48L3N2Zz4=';">
                            <div class="card-body d-flex flex-column">
                                <h5 class="card-title">${p.name}</h5>
                                <p class="card-text text-danger fw-bold">￥${p.price}</p>
                                <a href="product?action=detail&id=${p.id}" class="btn btn-sm btn-primary mt-auto">查看详情</a>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </div>
    </div>
</div>
</body>
</html>


