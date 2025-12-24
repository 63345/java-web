<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page import="com.taobao.model.User" %>
<%
    User currentUser = (User) session.getAttribute("currentUser");
    // 个人中心只允许CUSTOMER角色访问，不允许SHOP和ADMIN角色
    if (currentUser == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    String role = currentUser.getRole();
    // 如果角色是SHOP或ADMIN，重定向到对应页面
    if ("SHOP".equals(role)) {
        response.sendRedirect("shop-admin");
        return;
    }
    if ("ADMIN".equals(role)) {
        response.sendRedirect("admin");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>个人中心</title>
    <link rel="stylesheet" href="https://unpkg.com/bootstrap@5.3.0/dist/css/bootstrap.min.css" 
          onerror="this.onerror=null; this.href='https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css'">
    <script src="https://cdn.jsdelivr.net/npm/ckeditor4@4.17.1/standard/ckeditor.js"></script>
</head>
<body>
<nav class="navbar navbar-expand-lg navbar-light bg-light">
    <div class="container-fluid">
        <a class="navbar-brand" href="index.jsp">简易淘宝</a>
        <div class="d-flex">
            <span class="navbar-text me-3">欢迎，<%= currentUser.getUsername() %></span>
            <a href="index.jsp" class="btn btn-outline-secondary me-2">返回首页</a>
            <a href="cart" class="btn btn-outline-success me-2">购物车</a>
            <form method="post" action="auth" class="d-inline">
                <input type="hidden" name="action" value="logout">
                <button type="submit" class="btn btn-outline-danger">退出</button>
            </form>
        </div>
    </div>
</nav>
<div class="container mt-4">
    <h3>个人中心 - <%= currentUser.getUsername() %></h3>
    <h4 class="mt-4">我的订单</h4>
    <c:if test="${empty orders}">
        <p>暂无订单。</p>
    </c:if>
    <c:forEach var="order" items="${orders}">
        <div class="border rounded p-3 mb-3">
            <div>订单号：${order.orderNo}</div>
            <div>金额：￥${order.totalAmount}</div>
            <div>状态：${order.status}</div>
            <div class="mt-2">
                <c:if test="${order.status == 'WAIT_PAY'}">
                    <form method="post" action="order" class="d-inline">
                        <input type="hidden" name="action" value="pay">
                        <input type="hidden" name="orderNo" value="${order.orderNo}">
                        <button type="submit" class="btn btn-sm btn-primary">立即支付</button>
                    </form>
                </c:if>
                <c:if test="${order.status == 'SHIPPED'}">
                    <form method="post" action="order" class="d-inline">
                        <input type="hidden" name="action" value="receive">
                        <input type="hidden" name="orderNo" value="${order.orderNo}">
                        <button type="submit" class="btn btn-sm btn-success">确认收货</button>
                    </form>
                </c:if>
            </div>
            <c:if test="${not empty logisticsMap[order.id]}">
                <div class="mt-2">
                    物流：${logisticsMap[order.id].company} - ${logisticsMap[order.id].trackingNo} (${logisticsMap[order.id].status})
                </div>
            </c:if>
            <c:if test="${order.status == 'RECEIVED' || order.status == 'COMMENTED'}">
                <div class="mt-3">
                    <c:if test="${not empty orderItemsMap[order.id]}">
                        <div class="mb-2"><strong>订单商品：</strong></div>
                        <c:forEach var="item" items="${orderItemsMap[order.id]}">
                            <div class="border rounded p-2 mb-2">
                                <div class="mb-2">${item.productName} - ￥${item.productPrice} x ${item.quantity}</div>
                                <form method="post" action="evaluation" class="mt-2">
                                    <input type="hidden" name="orderNo" value="${order.orderNo}">
                                    <input type="hidden" name="productId" value="${item.productId}">
                                    <div class="row g-2 align-items-center">
                                        <div class="col-md-2">
                                            <select name="stars" class="form-select" required>
                                                <option value="">请选择评分</option>
                                                <option value="5">5 星</option>
                                                <option value="4">4 星</option>
                                                <option value="3">3 星</option>
                                                <option value="2">2 星</option>
                                                <option value="1">1 星</option>
                                            </select>
                                        </div>
                                        <div class="col-md-8">
                                            <textarea name="content" class="form-control" placeholder="评价内容" required></textarea>
                                        </div>
                                        <div class="col-md-2">
                                            <button type="submit" class="btn btn-outline-primary">提交评价</button>
                                        </div>
                                    </div>
                                </form>
                            </div>
                        </c:forEach>
                    </c:if>
                </div>
            </c:if>
        </div>
    </c:forEach>
</div>
</body>
</html>

