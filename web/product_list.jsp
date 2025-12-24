<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>商品列表 - 简易淘宝</title>
    <link rel="stylesheet" href="https://unpkg.com/bootstrap@5.3.0/dist/css/bootstrap.min.css" 
          onerror="this.onerror=null; this.href='https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css'">
    <script>
        // 立即执行，在图片加载前替换URL
        (function() {
            const placeholder = 'data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMzAwIiBoZWlnaHQ9IjMwMCIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj48cmVjdCB3aWR0aD0iMzAwIiBoZWlnaHQ9IjMwMCIgZmlsbD0iI2U5ZWNlZiIvPjx0ZXh0IHg9IjUwJSIgeT0iNTAlIiBmb250LWZhbWlseT0iQXJpYWwiIGZvbnQtc2l6ZT0iMTgiIGZpbGw9IiM5OTk5OTkiIHRleHQtYW5jaG9yPSJtaWRkbGUiIGR5PSIuM2VtIj5ObyBJbWFnZTwvdGV4dD48L3N2Zz4=';
            document.addEventListener('DOMContentLoaded', function() {
                const images = document.querySelectorAll('img');
                images.forEach(function(img) {
                    if (img.src && (img.src.indexOf('via.placeholder.com') !== -1 || img.src.indexOf('300x300.png') !== -1)) {
                        img.src = placeholder;
                    }
                    img.onerror = function() {
                        this.onerror = null;
                        this.src = placeholder;
                    };
                });
            });
        })();
    </script>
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
        <!-- 左侧筛选条件 -->
        <div class="col-md-3 mb-3">
            <!-- 搜索表单 -->
            <div class="card shadow-sm mb-3">
                <div class="card-header bg-white">
                    <strong>搜索筛选</strong>
                </div>
                <div class="card-body">
                    <form action="product" method="get">
                        <input type="hidden" name="action" value="search">
                        
                        <!-- 关键词搜索 -->
                        <div class="mb-3">
                            <label for="keyword" class="form-label">关键词</label>
                            <input type="text" class="form-control" id="keyword" name="keyword" 
                                   value="${keyword}" placeholder="输入商品名称">
                        </div>
                        
                        <!-- 分类筛选 -->
                        <div class="mb-3">
                            <label for="categoryId" class="form-label">商品分类</label>
                            <select class="form-select" id="categoryId" name="categoryId">
                                <option value="">全部分类</option>
                                <c:forEach var="c" items="${categories}">
                                    <option value="${c.id}" ${selectedCategoryId != null && selectedCategoryId == c.id ? 'selected' : ''}>
                                        ${c.name}
                                    </option>
                                </c:forEach>
                            </select>
                        </div>
                        
                        <!-- 价格区间 -->
                        <div class="mb-3">
                            <label class="form-label">价格区间</label>
                            <div class="input-group mb-2">
                                <span class="input-group-text">￥</span>
                                <input type="number" class="form-control" name="minPrice" 
                                       value="${minPrice}" placeholder="最低价" min="0" step="0.01">
                            </div>
                            <div class="input-group">
                                <span class="input-group-text">￥</span>
                                <input type="number" class="form-control" name="maxPrice" 
                                       value="${maxPrice}" placeholder="最高价" min="0" step="0.01">
                            </div>
                        </div>
                        
                        <button type="submit" class="btn btn-primary w-100">搜索</button>
                        <a href="product" class="btn btn-secondary w-100 mt-2">重置</a>
                    </form>
                </div>
            </div>
            
            <!-- 快速分类导航 -->
            <div class="card shadow-sm">
                <div class="card-header bg-white">
                    <strong>快速分类</strong>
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
                            <c:set var="imageUrl" value="${p.mainImage}"/>
                            <c:if test="${empty imageUrl or (imageUrl != '' and (fn:contains(imageUrl, 'via.placeholder.com') or fn:contains(imageUrl, '300x300.png')))}">
                                <c:set var="imageUrl" value="data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMzAwIiBoZWlnaHQ9IjMwMCIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj48cmVjdCB3aWR0aD0iMzAwIiBoZWlnaHQ9IjMwMCIgZmlsbD0iI2U5ZWNlZiIvPjx0ZXh0IHg9IjUwJSIgeT0iNTAlIiBmb250LWZhbWlseT0iQXJpYWwiIGZvbnQtc2l6ZT0iMTgiIGZpbGw9IiM5OTk5OTkiIHRleHQtYW5jaG9yPSJtaWRkbGUiIGR5PSIuM2VtIj5ObyBJbWFnZTwvdGV4dD48L3N2Zz4="/>
                            </c:if>
                            <img src="${imageUrl}" class="card-img-top" alt="${p.name}"
                                 style="height: 180px; object-fit: cover;"
                                 onerror="this.onerror=null; this.src='data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMzAwIiBoZWlnaHQ9IjMwMCIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj48cmVjdCB3aWR0aD0iMzAwIiBoZWlnaHQ9IjMwMCIgZmlsbD0iI2U5ZWNlZiIvPjx0ZXh0IHg9IjUwJSIgeT0iNTAlIiBmb250LWZhbWlseT0iQXJpYWwiIGZvbnQtc2l6ZT0iMTgiIGZpbGw9IiM5OTk5OTkiIHRleHQtYW5jaG9yPSJtaWRkbGUiIGR5PSIuM2VtIj5ObyBJbWFnZTwvdGV4dD48L3N2Zz4=';">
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


