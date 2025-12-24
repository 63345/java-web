<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page import="com.taobao.model.User" %>
<%
    User currentUser = (User) session.getAttribute("currentUser");
    if (currentUser == null || !"ADMIN".equals(currentUser.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>运营后台</title>
    <link rel="stylesheet" href="https://unpkg.com/bootstrap@5.3.0/dist/css/bootstrap.min.css" 
          onerror="this.onerror=null; this.href='https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css'">
    <script src="https://cdn.jsdelivr.net/npm/echarts@5.4.2/dist/echarts.min.js"></script>
</head>
<body>
<nav class="navbar navbar-expand-lg navbar-light bg-light">
    <div class="container-fluid">
        <a class="navbar-brand" href="admin">运营商后台</a>
        <div class="d-flex">
            <span class="navbar-text me-3">欢迎，<%= currentUser.getUsername() %></span>
            <a href="index.jsp" class="btn btn-outline-secondary me-2">返回首页</a>
            <form method="post" action="auth" class="d-inline">
                <input type="hidden" name="action" value="logout">
                <button type="submit" class="btn btn-outline-danger">退出</button>
            </form>
        </div>
    </div>
</nav>
<div class="container mt-4">
    <h3>运营商后台</h3>
    <div class="row">
        <div class="col-md-4">
            <div class="card">
                <div class="card-body">
                    <h5>订单总数</h5>
                    <p class="display-6">${stats.orderCount}</p>
                </div>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card">
                <div class="card-body">
                    <h5>成交总额</h5>
                    <p class="display-6">￥${stats.totalAmount}</p>
                </div>
            </div>
        </div>
    </div>

    <h4 class="mt-4">热门商品排行</h4>
    <div id="chart" style="height:300px;"></div>

    <h4 class="mt-4">店铺管理</h4>
    <table class="table table-bordered">
        <thead>
        <tr>
            <th>ID</th>
            <th>店铺名</th>
            <th>状态</th>
            <th>操作</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach var="shop" items="${shops}">
            <tr>
                <td>${shop.id}</td>
                <td>${shop.name}</td>
                <td>${shop.status}</td>
                <td>
                    <form method="post" action="admin" class="d-inline">
                        <input type="hidden" name="action" value="shopStatus">
                        <input type="hidden" name="shopId" value="${shop.id}">
                        <input type="hidden" name="status" value="NORMAL">
                        <button class="btn btn-sm btn-success">通过</button>
                    </form>
                    <form method="post" action="admin" class="d-inline">
                        <input type="hidden" name="action" value="shopStatus">
                        <input type="hidden" name="shopId" value="${shop.id}">
                        <input type="hidden" name="status" value="CLOSED">
                        <button class="btn btn-sm btn-danger">关闭</button>
                    </form>
                </td>
            </tr>
        </c:forEach>
        </tbody>
    </table>

    <h4 class="mt-4">顾客管理</h4>
    <table class="table table-bordered">
        <thead>
        <tr>
            <th>ID</th>
            <th>用户名</th>
            <th>邮箱</th>
            <th>状态</th>
            <th>操作</th>
        </tr>
        </thead>
        <tbody>
        <c:forEach var="user" items="${customers}">
            <tr>
                <td>${user.id}</td>
                <td>${user.username}</td>
                <td>${user.email}</td>
                <td>${user.status}</td>
                <td>
                    <form method="post" action="admin" class="d-inline">
                        <input type="hidden" name="action" value="userStatus">
                        <input type="hidden" name="userId" value="${user.id}">
                        <input type="hidden" name="status" value="1">
                        <button class="btn btn-sm btn-success">启用</button>
                    </form>
                    <form method="post" action="admin" class="d-inline">
                        <input type="hidden" name="action" value="userStatus">
                        <input type="hidden" name="userId" value="${user.id}">
                        <input type="hidden" name="status" value="0">
                        <button class="btn btn-sm btn-danger">禁用</button>
                    </form>
                </td>
            </tr>
        </c:forEach>
        </tbody>
    </table>
</div>

<script>
    const chartDom = document.getElementById('chart');
    const chart = echarts.init(chartDom);
    const names = [];
    const values = [];
    <%-- 使用 JSTL 输出数据 --%>
    <c:forEach var="hp" items="${stats.hotProducts}">
        names.push('商品${hp.productId}');
        values.push(${hp.quantity});
    </c:forEach>
    chart.setOption({
        xAxis: {type: 'category', data: names},
        yAxis: {type: 'value'},
        series: [{type: 'bar', data: values}]
    });
</script>
</body>
</html>

