<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>收货结果</title>
    <link rel="stylesheet" href="https://unpkg.com/bootstrap@5.3.0/dist/css/bootstrap.min.css" 
          onerror="this.onerror=null; this.href='https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css'">
</head>
<body>
<div class="container mt-5 text-center">
    <c:choose>
        <c:when test="${receiveResult == 'success'}">
            <h3 class="text-success">已确认收货！</h3>
            <p>订单号：${order.orderNo}</p>
        </c:when>
        <c:otherwise>
            <h3 class="text-danger">确认收货失败</h3>
        </c:otherwise>
    </c:choose>
    <a href="index.jsp" class="btn btn-link mt-3">返回首页</a>
</div>
</body>
</html>


