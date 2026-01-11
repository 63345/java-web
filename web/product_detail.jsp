<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.taobao.model.Product" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%
    Product product = (Product) request.getAttribute("product");
%>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>商品详情 - 哇塞淘宝大卖场</title>
    <link rel="stylesheet" href="https://unpkg.com/bootstrap@5.3.0/dist/css/bootstrap.min.css"
          onerror="this.onerror=null; this.href='https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css'">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        :root {
            --primary-color: #ff4400;
            --primary-light: #ff6a33;
            --secondary-color: #f5f5f5;
            --text-dark: #333;
            --text-light: #666;
            --text-lighter: #999;
            --border-color: #e0e0e0;
            --white: #ffffff;
            --shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
            --shadow-light: 0 2px 8px rgba(0, 0, 0, 0.05);
            --radius: 8px;
            --transition: all 0.3s ease;
        }

        body {
            background-color: #f8f8f8;
            color: var(--text-dark);
            font-family: 'Segoe UI', 'Microsoft YaHei', sans-serif;
        }

        .navbar-brand {
            color: var(--primary-color) !important;
            font-weight: bold;
            font-size: 1.5rem;
        }

        .breadcrumb {
            background: transparent;
            padding: 0;
            margin-bottom: 30px;
        }

        .breadcrumb-item a {
            color: var(--primary-color);
            text-decoration: none;
        }

        .breadcrumb-item.active {
            color: var(--text-light);
        }

        .product-detail-container {
            background: var(--white);
            border-radius: var(--radius);
            box-shadow: var(--shadow-light);
            padding: 30px;
            margin-bottom: 30px;
        }

        .product-image-container {
            background: #f9f9f9;
            border-radius: var(--radius);
            padding: 20px;
            text-align: center;
            height: 400px;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .product-main-image {
            max-width: 100%;
            max-height: 360px;
            object-fit: contain;
        }

        .product-info-container {
            padding-left: 40px;
        }

        .product-title {
            font-size: 1.8rem;
            font-weight: 600;
            color: var(--text-dark);
            margin-bottom: 15px;
            line-height: 1.4;
        }

        .product-price-section {
            background: linear-gradient(135deg, #fff8f6, #fff0ec);
            border-radius: var(--radius);
            padding: 20px;
            margin-bottom: 25px;
        }

        .product-price {
            color: var(--primary-color);
            font-size: 2.2rem;
            font-weight: bold;
        }

        .product-price:before {
            content: "¥";
            font-size: 0.9em;
            margin-right: 2px;
        }

        .product-price-original {
            color: var(--text-lighter);
            text-decoration: line-through;
            font-size: 1.2rem;
            margin-left: 10px;
        }

        .product-meta {
            margin-bottom: 25px;
        }

        .meta-item {
            display: flex;
            align-items: center;
            margin-bottom: 10px;
            color: var(--text-light);
        }

        .meta-item i {
            color: var(--primary-color);
            width: 24px;
            margin-right: 10px;
        }

        .meta-label {
            font-weight: 500;
            min-width: 80px;
        }

        .stock-status {
            display: inline-block;
            padding: 4px 12px;
            background: #e8f5e9;
            color: #2e7d32;
            border-radius: 20px;
            font-size: 0.9rem;
            font-weight: 500;
        }

        .stock-low {
            background: #ffebee;
            color: #c62828;
        }

        .btn-add-to-cart {
            background: linear-gradient(135deg, var(--primary-color), var(--primary-light));
            color: white;
            border: none;
            padding: 15px 40px;
            border-radius: 30px;
            font-weight: 600;
            font-size: 1.1rem;
            transition: var(--transition);
            display: inline-flex;
            align-items: center;
            justify-content: center;
            width: 100%;
            margin-top: 10px;
        }

        .btn-add-to-cart:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(255, 68, 0, 0.3);
            color: white;
        }

        .btn-add-to-cart i {
            margin-right: 10px;
            font-size: 1.2rem;
        }

        .description-section {
            background: var(--white);
            border-radius: var(--radius);
            box-shadow: var(--shadow-light);
            padding: 30px;
            margin-top: 30px;
        }

        .section-title {
            color: var(--text-dark);
            font-weight: 600;
            margin-bottom: 20px;
            padding-bottom: 10px;
            border-bottom: 2px solid var(--primary-color);
            position: relative;
        }

        .section-title:after {
            content: '';
            position: absolute;
            bottom: -2px;
            left: 0;
            width: 60px;
            height: 2px;
            background: var(--primary-color);
        }

        .description-content {
            color: var(--text-light);
            line-height: 1.8;
            font-size: 1rem;
        }

        .reviews-section {
            background: var(--white);
            border-radius: var(--radius);
            box-shadow: var(--shadow-light);
            padding: 30px;
            margin-top: 30px;
        }

        .review-card {
            border-bottom: 1px solid var(--border-color);
            padding: 20px 0;
        }

        .review-card:last-child {
            border-bottom: none;
        }

        .review-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 15px;
        }

        .review-stars {
            color: #ffc107;
        }

        .review-date {
            color: var(--text-lighter);
            font-size: 0.9rem;
        }

        .review-content {
            color: var(--text-dark);
            line-height: 1.6;
        }

        .review-author {
            color: var(--text-light);
            font-size: 0.9rem;
            margin-top: 10px;
        }

        .no-reviews {
            text-align: center;
            padding: 40px;
            color: var(--text-lighter);
        }

        .no-reviews i {
            font-size: 3rem;
            margin-bottom: 15px;
            display: block;
        }

        .back-to-list {
            color: var(--primary-color);
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            margin-bottom: 20px;
        }

        .back-to-list:hover {
            color: var(--primary-light);
        }

        .back-to-list i {
            margin-right: 8px;
        }

        .product-sales {
            color: var(--primary-color);
            font-weight: 500;
            background: rgba(255, 68, 0, 0.1);
            padding: 4px 12px;
            border-radius: 20px;
            font-size: 0.9rem;
        }

        .rating-badge {
            background: linear-gradient(135deg, #ffc107, #ff9800);
            color: white;
            padding: 4px 12px;
            border-radius: 20px;
            font-weight: 500;
            display: inline-flex;
            align-items: center;
        }

        .rating-badge i {
            margin-right: 5px;
        }

        .quantity-selector {
            background: #f9f9f9;
            border-radius: var(--radius);
            padding: 20px;
            border: 1px solid var(--border-color);
            margin-bottom: 20px;
        }

        .quantity-select-input {
            -webkit-appearance: textfield;
            -moz-appearance: textfield;
            appearance: textfield;
        }

        .quantity-select-input::-webkit-inner-spin-button,
        .quantity-select-input::-webkit-outer-spin-button {
            -webkit-appearance: none;
        }

        .quantity-decrease-btn,
        .quantity-increase-btn {
            border-color: var(--border-color);
            color: var(--text-dark);
            font-weight: 600;
            width: 40px;
        }

        .quantity-decrease-btn:hover,
        .quantity-increase-btn:hover {
            background: var(--primary-color);
            border-color: var(--primary-color);
            color: white;
        }

        @media (max-width: 768px) {
            .product-info-container {
                padding-left: 0;
                margin-top: 30px;
            }

            .product-image-container {
                height: 300px;
            }

            .product-title {
                font-size: 1.5rem;
            }

            .product-price {
                font-size: 1.8rem;
            }
        }
    </style>
    <script>
        (function() {
            const placeholder = 'data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iNjAwIiBoZWlnaHQ9IjYwMCIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj48cmVjdCB3aWR0aD0iNjAwIiBoZWlnaHQ9IjYwMCIgZmlsbD0iI2U5ZWNlZiIvPjx0ZXh0IHg9IjUwJSIgeT0iNTAlIiBmb250LWZhbWlseT0iQXJpYWwiIGZvbnQtc2l6ZT0iMjQiIGZpbGw9IiM5OTk5OTkiIHRleHQtYW5jaG9yPSJtaWRkbGUiIGR5PSIuM2VtIj5ObyBJbWFnZTwvdGV4dD48L3N2Zz4=';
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
    <script>
        document.addEventListener('DOMContentLoaded', function() {
            const quantityInput = document.querySelector('.quantity-select-input');
            const decreaseBtn = document.querySelector('.quantity-decrease-btn');
            const increaseBtn = document.querySelector('.quantity-increase-btn');
            const hiddenQuantityInput = document.getElementById('quantityInput');
            
            if (quantityInput && decreaseBtn && increaseBtn && hiddenQuantityInput) {
                const maxStock = parseInt(quantityInput.getAttribute('max')) || 999;

                // 减少数量
                decreaseBtn.addEventListener('click', function() {
                    let quantity = parseInt(quantityInput.value) || 1;
                    if (quantity > 1) {
                        quantity--;
                        quantityInput.value = quantity;
                        hiddenQuantityInput.value = quantity;
                    }
                });

                // 增加数量
                increaseBtn.addEventListener('click', function() {
                    let quantity = parseInt(quantityInput.value) || 1;
                    if (quantity < maxStock) {
                        quantity++;
                        quantityInput.value = quantity;
                        hiddenQuantityInput.value = quantity;
                    } else {
                        alert('数量不能超过库存：' + maxStock + ' 件');
                    }
                });

                // 输入框变化时更新
                quantityInput.addEventListener('change', function() {
                    let quantity = parseInt(this.value) || 1;
                    if (quantity < 1) {
                        quantity = 1;
                    } else if (quantity > maxStock) {
                        quantity = maxStock;
                        alert('数量不能超过库存：' + maxStock + ' 件');
                    }
                    this.value = quantity;
                    hiddenQuantityInput.value = quantity;
                });
            }
        });
    </script>
</head>
<body>
<nav class="navbar navbar-expand-lg navbar-light bg-white shadow-sm">
    <div class="container">
        <a class="navbar-brand" href="index.jsp">
            <i class="fas fa-shopping-bag me-2"></i>哇塞淘宝大卖场
        </a>
        <div class="d-flex">
            <a href="product" class="btn btn-outline-secondary me-2">
                <i class="fas fa-arrow-left me-1"></i>返回列表
            </a>
            <a href="cart" class="btn btn-primary">
                <i class="fas fa-shopping-cart me-1"></i>购物车
            </a>
        </div>
    </div>
</nav>

<div class="container mt-4">
    <nav aria-label="breadcrumb">
        <ol class="breadcrumb">
            <li class="breadcrumb-item"><a href="index.jsp"><i class="fas fa-home me-1"></i>首页</a></li>
            <li class="breadcrumb-item"><a href="product">商品列表</a></li>
            <li class="breadcrumb-item active">商品详情</li>
        </ol>
    </nav>

    <div class="product-detail-container">
        <div class="row">
            <div class="col-lg-6">
                <div class="product-image-container">
                    <c:set var="imageUrl" value="<%= product.getMainImage() %>"/>
                    <c:if test="${empty imageUrl or (imageUrl != '' and (fn:contains(imageUrl, 'via.placeholder.com') or fn:contains(imageUrl, '300x300.png')))}">
                        <c:set var="imageUrl" value="data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iNjAwIiBoZWlnaHQ9IjYwMCIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj48cmVjdCB3aWR0aD0iNjAwIiBoZWlnaHQ9IjYwMCIgZmlsbD0iI2U5ZWNlZiIvPjx0ZXh0IHg9IjUwJSIgeT0iNTAlIiBmb250LWZhbWlseT0iQXJpYWwiIGZvbnQtc2l6ZT0iMjQiIGZpbGw9IiM5OTk5OTkiIHRleHQtYW5jaG9yPSJtaWRkbGUiIGR5PSIuM2VtIj5ObyBJbWFnZTwvdGV4dD48L3N2Zz4="/>
                    </c:if>
                    <img src="${imageUrl}" class="product-main-image" alt="<%= product.getName() %>"
                         onerror="this.onerror=null; this.src='data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iNjAwIiBoZWlnaHQ9IjYwMCIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj48cmVjdCB3aWR0aD0iNjAwIiBoZWlnaHQ9IjYwMCIgZmlsbD0iI2U5ZWNlZiIvPjx0ZXh0IHg9IjUwJSIgeT0iNTAlIiBmb250LWZhbWlseT0iQXJpYWwiIGZvbnQtc2l6ZT0iMjQiIGZpbGw9IiM5OTk5OTkiIHRleHQtYW5jaG9rPSJtaWRkbGUiIGR5PSIuM2VtIj5ObyBJbWFnZTwvdGV4dD48L3N2Zz4=';">
                </div>
            </div>
            <div class="col-lg-6">
                <div class="product-info-container">
                    <h1 class="product-title"><%= product.getName() %></h1>

                    <div class="product-price-section">
                        <div class="product-price"><%= product.getPrice() %></div>
                        <div class="product-sales mt-2">
                            <i class="fas fa-fire me-1"></i>已售出 <%= product.getSalesVolume() != null ? product.getSalesVolume() : 0 %> 件
                        </div>
                    </div>

                    <div class="product-meta">
                        <div class="meta-item">
                            <i class="fas fa-tags"></i>
                            <span class="meta-label">分类：</span>
                            <c:choose>
                                <c:when test="${not empty category}">
                                    <span>${category.name}</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="text-muted">未分类</span>
                                </c:otherwise>
                            </c:choose>
                        </div>
                        <div class="meta-item">
                            <i class="fas fa-box"></i>
                            <span class="meta-label">库存：</span>
                            <%
                                int stock = product.getStock();
                                String stockClass = stock < 10 ? "stock-status stock-low" : "stock-status";
                            %>
                            <span class="<%= stockClass %>">
                                <%= stock %> 件
                                <% if (stock < 10) { %>
                                <i class="fas fa-exclamation-triangle ms-1"></i>
                                <% } %>
                            </span>
                        </div>
                        <div class="meta-item">
                            <i class="fas fa-star"></i>
                            <span class="meta-label">状态：</span>
                            <%
                                String status = product.getStatus();
                                String statusText = "";
                                String statusClass = "";

                                if ("ON_SALE".equals(status)) {
                                    statusText = "在售中";
                                    statusClass = "text-success";
                                } else if ("SOLD_OUT".equals(status)) {
                                    statusText = "已售罄";
                                    statusClass = "text-danger";
                                } else {
                                    statusText = status != null ? status : "未知";
                                    statusClass = "text-warning";
                                }
                            %>
                            <span class="<%= statusClass %>"><%= statusText %></span>
                        </div>
                    </div>

                    <div class="quantity-selector mb-4">
                        <label class="form-label mb-2">
                            <i class="fas fa-sort-numeric-up me-1" style="color: var(--primary-color);"></i>购买数量
                        </label>
                        <div class="d-flex align-items-center" style="gap: 15px;">
                            <div class="input-group" style="max-width: 150px;">
                                <button type="button" class="btn btn-outline-secondary quantity-decrease-btn" 
                                        style="border-radius: 20px 0 0 20px;">-</button>
                                <input type="number" class="form-control text-center quantity-select-input" 
                                       name="quantity" value="1" min="1" max="<%= product.getStock() %>"
                                       style="border-radius: 0; -moz-appearance: textfield;">
                                <button type="button" class="btn btn-outline-secondary quantity-increase-btn" 
                                        style="border-radius: 0 20px 20px 0;">+</button>
                            </div>
                            <span class="text-muted small">
                                库存：<%= product.getStock() %> 件
                            </span>
                        </div>
                    </div>

                    <form method="get" action="cart" id="addToCartForm">
                        <input type="hidden" name="action" value="add"/>
                        <input type="hidden" name="productId" value="<%= product.getId() %>"/>
                        <input type="hidden" name="quantity" id="quantityInput" value="1"/>
                        <button type="submit" class="btn btn-add-to-cart">
                            <i class="fas fa-cart-plus"></i>加入购物车
                        </button>
                    </form>
                </div>
            </div>
        </div>
    </div>

    <div class="description-section">
        <h3 class="section-title">商品描述</h3>
        <div class="description-content">
            <%= product.getDescription() != null ? product.getDescription() : "暂无商品描述" %>
        </div>
    </div>

    <div class="reviews-section">
        <h3 class="section-title">
            <i class="fas fa-comments me-2"></i>用户评价
            <c:if test="${not empty evaluations}">
                <span class="rating-badge ms-2">
                    <i class="fas fa-star"></i> ${fn:length(evaluations)} 条评价
                </span>
            </c:if>
        </h3>

        <c:if test="${empty evaluations}">
            <div class="no-reviews">
                <i class="far fa-comment-dots"></i>
                <h5>暂无评价</h5>
                <p class="mb-0">还没有用户评价此商品</p>
            </div>
        </c:if>

        <c:forEach var="ev" items="${evaluations}">
            <div class="review-card">
                <div class="review-header">
                    <div class="review-stars">
                        <c:forEach begin="1" end="5" var="star">
                            <c:choose>
                                <c:when test="${star <= ev.stars}">
                                    <i class="fas fa-star"></i>
                                </c:when>
                                <c:otherwise>
                                    <i class="far fa-star"></i>
                                </c:otherwise>
                            </c:choose>
                        </c:forEach>
                        <span class="ms-2">${ev.stars} 星</span>
                    </div>
                    <div class="review-date">
                        <fmt:formatDate value="${ev.createTime}" pattern="yyyy-MM-dd HH:mm"/>
                    </div>
                </div>
                <div class="review-content">
                        ${ev.content}
                </div>
                <div class="review-author">
                    <i class="fas fa-user-circle me-1"></i>用户评价
                </div>
            </div>
        </c:forEach>
    </div>
</div>

<footer class="bg-dark text-white mt-5 py-4">
    <div class="container">
        <div class="row">
            <div class="col-md-6">
                <h5><i class="fas fa-shopping-bag me-2"></i>哇塞淘宝大卖场</h5>
                <p class="mb-0">为您提供优质的商品和便捷的购物体验</p>
            </div>
            <div class="col-md-6 text-end">
                <p class="mb-0">© 2025 哇塞淘宝大卖场 版权所有</p>
            </div>
        </div>
    </div>
</footer>
</body>
</html>
