<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>购物车</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>
<body>
<div class="container mt-4">
    <h3>购物车</h3>
    <c:if test="${empty cartItems}">
        <p>购物车为空，去<a href="index.jsp">首页</a>逛逛吧。</p>
    </c:if>
    <c:if test="${not empty cartItems}">
        <form method="post" action="order">
            <input type="hidden" name="action" value="create"/>
            <table class="table table-bordered">
                <thead>
                <tr>
                    <th>商品</th>
                    <th>单价</th>
                    <th>数量</th>
                    <th>小计</th>
                    <th>操作</th>
                </tr>
                </thead>
                <tbody>
                <c:set var="total" value="0"/>
                <c:forEach var="item" items="${cartItems}">
                    <tr>
                        <td>
                            <img src="${item.productImage}" alt="${item.productName}" style="height:50px;width:50px;object-fit:cover;margin-right:10px;">
                            ${item.productName}
                        </td>
                        <td class="text-danger">￥${item.productPrice}</td>
                        <td>${item.quantity}</td>
                        <td class="text-danger">￥${item.subtotal}</td>
                        <td>
                            <a href="cart?action=remove&productId=${item.productId}" class="btn btn-sm btn-outline-danger">删除</a>
                        </td>
                    </tr>
                    <c:set var="total" value="${total + item.subtotal}"/>
                </c:forEach>
                </tbody>
            </table>
            <div class="mb-3">
                <label class="form-label">收货地址</label>
                <input type="text" name="address" class="form-control" required placeholder="请输入收货地址">
            </div>
            <div class="d-flex justify-content-between align-items-center">
                <div>合计：<span class="text-danger h5">￥${total}</span></div>
                <button type="submit" class="btn btn-success">提交订单</button>
            </div>
            <div class="text-danger mt-2">${msg}</div>
        </form>
    </c:if>
</div>
</body>
</html>



