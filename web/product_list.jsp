<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>商品列表 - 简易淘宝</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>
<body class="bg-light">
<nav class="navbar navbar-expand-lg navbar-light bg-light">
    <div class="container-fluid">
        <a class="navbar-brand" href="index.jsp">简易淘宝</a>
        <form class="d-flex" action="product" method="get">
            <input type="hidden" name="action" value="search">
            <input class="form-control me-2" type="search" name="keyword" value="${keyword}" placeholder="搜索商品">
            <button class="btn btn-outline-success" type="submit">搜索</button>
        </form>
    </div>
</nav>
<div class="container mt-4">
    <div class="row">
        <!-- 左侧分类导航 -->
        <div class="col-md-3 mb-3">
            <div class="card shadow-sm">
                <div class="card-header bg-white">
                    <strong>商品分类</strong>
                </div>
                <ul class="list-group list-group-flush">
                    <li class="list-group-item ${empty currentCategory ? 'active' : ''}">
                        <a href="product" class="${empty currentCategory ? 'text-white' : ''} text-decoration-none">全部商品</a>
                    </li>
                    <c:forEach var="c" items="${categories}">
                        <li class="list-group-item ${not empty currentCategory && currentCategory.id == c.id ? 'active' : ''}">
                            <a href="product?action=category&categoryId=${c.id}"
                               class="${not empty currentCategory && currentCategory.id == c.id ? 'text-white' : ''} text-decoration-none">
                                ${c.name}
                            </a>
                        </li>
                    </c:forEach>
                </ul>
            </div>
        </div>

        <!-- 右侧商品列表 -->
        <div class="col-md-9">
            <div class="d-flex justify-content-between align-items-center mb-3">
                <div>
                    <h4 class="mb-0">
                        <c:choose>
                            <c:when test="${not empty currentCategory}">
                                ${currentCategory.name}
                            </c:when>
                            <c:otherwise>
                                全部商品
                            </c:otherwise>
                        </c:choose>
                    </h4>
                    <small class="text-muted">
                        <c:if test="${not empty keyword}">
                            关键词：“${keyword}”
                        </c:if>
                    </small>
                </div>
            </div>

            <div class="row">
                <c:if test="${empty products}">
                    <p class="text-muted">暂无商品。</p>
                </c:if>
                <c:forEach var="p" items="${products}">
                    <div class="col-md-4 mb-4">
                        <div class="card h-100 shadow-sm">
                            <img src="${p.mainImage}" class="card-img-top" alt="${p.name}"
                                 style="height: 180px; object-fit: cover;">
                            <div class="card-body d-flex flex-column">
                                <h5 class="card-title">${p.name}</h5>
                                <p class="card-text text-danger fw-bold">￥${p.price}</p>
                                <p class="text-muted small flex-grow-1">库存：${p.stock}</p>
                                <a href="product?action=detail&id=${p.id}" class="btn btn-sm btn-primary mt-auto">查看详情</a>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </div>
    </div>
</div>
</body>
</html>


