<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.taobao.model.User" %>
<%@ page import="com.taobao.service.ProductService" %>
<%@ page import="com.taobao.model.Product" %>
<%@ page import="java.util.List" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%
    User currentUser = (User) session.getAttribute("currentUser");
    ProductService productService = new ProductService();
    List<Product> products = productService.listOnSaleProducts();
    request.setAttribute("products", products);
%>
<!DOCTYPE html>
<html>
<head>
    <title>简易淘宝首页</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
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
            <a href="user-center" class="btn btn-outline-secondary me-2">个人中心</a>
            <a href="cart" class="btn btn-outline-success me-2">购物车</a>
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
    <h3>热卖商品</h3>
    <div class="row">
        <c:if test="${empty products}">
            <p>暂无商品。</p>
        </c:if>
        <c:forEach var="p" items="${products}">
            <div class="col-md-3 mb-4">
                <div class="card">
                    <img src="${p.mainImage}" class="card-img-top" alt="${p.name}" style="height: 200px; object-fit: cover;">
                    <div class="card-body">
                        <h5 class="card-title">${p.name}</h5>
                        <p class="card-text text-danger">￥${p.price}</p>
                        <a href="product?action=detail&id=${p.id}" class="btn btn-sm btn-primary">查看详情</a>
                    </div>
                </div>
            </div>
        </c:forEach>
    </div>
</div>
</body>
</html>


