<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>下单成功</title>
    <link rel="stylesheet" href="https://unpkg.com/bootstrap@5.3.0/dist/css/bootstrap.min.css" 
          onerror="this.onerror=null; this.href='https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css'">
</head>
<body>
<div class="container mt-5 text-center">
    <h3 class="text-success">订单提交成功！</h3>
    <p>订单号：${orderNo}</p>
    <form method="post" action="order" class="mt-3">
        <input type="hidden" name="action" value="pay"/>
        <input type="hidden" name="orderNo" value="${orderNo}"/>
        <button type="submit" class="btn btn-primary">去支付（模拟）</button>
    </form>
    <a href="index.jsp" class="btn btn-link mt-3">返回首页</a>
</div>
</body>
</html>



