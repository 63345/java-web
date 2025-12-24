<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.taobao.model.Order" %>
<%
    Order order = (Order) request.getAttribute("order");
    String payResult = (String) request.getAttribute("payResult");
%>
<!DOCTYPE html>
<html>
<head>
    <title>支付结果</title>
    <link rel="stylesheet" href="https://unpkg.com/bootstrap@5.3.0/dist/css/bootstrap.min.css" 
          onerror="this.onerror=null; this.href='https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css'">
</head>
<body>
<div class="container mt-5 text-center">
    <%
        if ("success".equals(payResult)) {
    %>
    <h3 class="text-success">支付成功！</h3>
    <p>订单号：<%= order.getOrderNo() %></p>
    <p>金额：￥<%= order.getTotalAmount() %></p>
    <form method="post" action="order" class="mt-3">
        <input type="hidden" name="action" value="receive"/>
        <input type="hidden" name="orderNo" value="<%= order.getOrderNo() %>"/>
        <button type="submit" class="btn btn-success">确认收货（模拟）</button>
    </form>
    <%
        } else {
    %>
    <h3 class="text-danger">支付失败</h3>
    <%
        }
    %>
    <a href="index.jsp" class="btn btn-link mt-3">返回首页</a>
</div>
</body>
</html>



