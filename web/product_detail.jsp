<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.taobao.model.Product" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%
    Product product = (Product) request.getAttribute("product");
%>
<!DOCTYPE html>
<html>
<head>
    <title>商品详情</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>
<body>
<div class="container mt-4">
    <div class="row">
        <div class="col-md-5">
            <img src="<%= product.getMainImage() %>" class="img-fluid" alt="<%= product.getName() %>">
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


