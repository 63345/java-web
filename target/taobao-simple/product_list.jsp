<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>商品列表</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>
<body>
<c:if test="${not empty keyword}">
    <p>“${keyword}” 的搜索结果：</p>
</c:if>
<div class="row">
    <c:if test="${empty products}">
        <p>暂无商品。</p>
    </c:if>
    <c:forEach var="p" items="${products}">
        <div class="col-md-3 mb-4">
            <div class="card">
                <img src="${p.mainImage}" class="card-img-top" alt="${p.name}">
                <div class="card-body">
                    <h5 class="card-title">${p.name}</h5>
                    <p class="card-text text-danger">￥${p.price}</p>
                    <a href="product?action=detail&id=${p.id}" class="btn btn-sm btn-primary">查看详情</a>
                </div>
            </div>
        </div>
    </c:forEach>
</div>
</body>
</html>


