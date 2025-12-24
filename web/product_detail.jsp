<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.taobao.model.Product" %>
<%@ page import="com.taobao.model.User" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%
    Product product = (Product) request.getAttribute("product");
    User currentUser = (User) session.getAttribute("currentUser");
%>
<!DOCTYPE html>
<html>
<head>
    <title>商品详情</title>
    <link rel="stylesheet" href="https://unpkg.com/bootstrap@5.3.0/dist/css/bootstrap.min.css" 
          onerror="this.onerror=null; this.href='https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css'">
    <script>
        // 立即执行，在图片加载前替换URL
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
<nav class="navbar navbar-expand-lg navbar-light bg-light">
    <div class="container-fluid">
        <a class="navbar-brand" href="index.jsp">简易淘宝</a>
        <form class="d-flex" action="product" method="get">
            <input type="hidden" name="action" value="search">
            <input class="form-control me-2" type="search" name="keyword" placeholder="搜索商品">
            <button class="btn btn-outline-success" type="submit">搜索</button>
        </form>
        <div class="d-flex">
            <a href="index.jsp" class="btn btn-outline-secondary me-2">返回首页</a>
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
                if ("ADMIN".equals(role)) {
            %>
            <a href="admin" class="btn btn-outline-primary me-2">运营商后台</a>
            <%
                } else if ("SHOP".equals(role)) {
            %>
            <a href="shop-admin" class="btn btn-outline-primary me-2">店铺管理</a>
            <%
                } else if ("CUSTOMER".equals(role) || role == null) {
            %>
            <a href="user-center" class="btn btn-outline-secondary me-2">个人中心</a>
            <a href="cart" class="btn btn-outline-success me-2">购物车</a>
            <%
                } else {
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
        <div class="col-md-5">
            <c:set var="imageUrl" value="<%= product.getMainImage() %>"/>
            <c:if test="${empty imageUrl or (imageUrl != '' and (fn:contains(imageUrl, 'via.placeholder.com') or fn:contains(imageUrl, '300x300.png')))}">
                <c:set var="imageUrl" value="data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMzAwIiBoZWlnaHQ9IjMwMCIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj48cmVjdCB3aWR0aD0iMzAwIiBoZWlnaHQ9IjMwMCIgZmlsbD0iI2U5ZWNlZiIvPjx0ZXh0IHg9IjUwJSIgeT0iNTAlIiBmb250LWZhbWlseT0iQXJpYWwiIGZvbnQtc2l6ZT0iMTgiIGZpbGw9IiM5OTk5OTkiIHRleHQtYW5jaG9yPSJtaWRkbGUiIGR5PSIuM2VtIj5ObyBJbWFnZTwvdGV4dD48L3N2Zz4="/>
            </c:if>
            <img src="${imageUrl}" class="img-fluid" alt="<%= product.getName() %>"
                 onerror="this.onerror=null; this.src='data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMzAwIiBoZWlnaHQ9IjMwMCIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj48cmVjdCB3aWR0aD0iMzAwIiBoZWlnaHQ9IjMwMCIgZmlsbD0iI2U5ZWNlZiIvPjx0ZXh0IHg9IjUwJSIgeT0iNTAlIiBmb250LWZhbWlseT0iQXJpYWwiIGZvbnQtc2l6ZT0iMTgiIGZpbGw9IiM5OTk5OTkiIHRleHQtYW5jaG9yPSJtaWRkbGUiIGR5PSIuM2VtIj5ObyBJbWFnZTwvdGV4dD48L3N2Zz4=';">
        </div>
        <div class="col-md-7">
            <h3><%= product.getName() %></h3>
            <c:if test="${not empty category}">
                <p class="text-muted">分类：${category.name}</p>
            </c:if>
            <p class="text-danger h4">￥<%= product.getPrice() %></p>
            <p>库存：<%= product.getStock() %></p>
            <p><%= product.getDescription() %></p>
            <form method="get" action="cart">
                <input type="hidden" name="action" value="add"/>
                <input type="hidden" name="productId" value="<%= product.getId() %>"/>
                <button type="submit" class="btn btn-primary">加入购物车</button>
            </form>
        </div>
    </div>

    <div class="mt-4">
        <h4>用户评价</h4>
        <c:if test="${empty evaluations}">
            <p>暂无评价。</p>
        </c:if>
        <c:forEach var="ev" items="${evaluations}">
            <div class="border rounded p-3 mb-2">
                <div>评分：${ev.stars} 星</div>
                <div>${ev.content}</div>
                <small class="text-muted">${ev.createTime}</small>
            </div>
        </c:forEach>
    </div>
</div>
</body>
</html>


