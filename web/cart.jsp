<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>购物车 - 淘宝商城</title>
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

        .cart-container {
            background: var(--white);
            border-radius: var(--radius);
            box-shadow: var(--shadow-light);
            padding: 30px;
            margin-bottom: 30px;
        }

        .cart-header {
            border-bottom: 2px solid var(--primary-color);
            padding-bottom: 15px;
            margin-bottom: 25px;
        }

        .cart-header h3 {
            color: var(--text-dark);
            font-weight: 600;
            margin: 0;
            display: flex;
            align-items: center;
        }

        .cart-header h3 i {
            color: var(--primary-color);
            margin-right: 10px;
        }

        .cart-item {
            border-bottom: 1px solid var(--border-color);
            padding: 25px 0;
            transition: var(--transition);
        }

        .cart-item:hover {
            background-color: #fcfcfc;
        }

        .cart-item:last-child {
            border-bottom: none;
        }

        .cart-item-image {
            width: 100px;
            height: 100px;
            object-fit: cover;
            border-radius: var(--radius);
            background: #f9f9f9;
            padding: 8px;
        }

        .cart-item-info {
            padding-left: 20px;
        }

        .cart-item-title {
            font-weight: 600;
            color: var(--text-dark);
            margin-bottom: 8px;
            font-size: 1.1rem;
            line-height: 1.4;
        }

        .cart-item-title a {
            color: inherit;
            text-decoration: none;
        }

        .cart-item-title a:hover {
            color: var(--primary-color);
        }

        .cart-item-price {
            color: var(--primary-color);
            font-weight: bold;
            font-size: 1.2rem;
        }

        .cart-item-price:before {
            content: "¥";
            font-size: 0.9em;
            margin-right: 2px;
        }

        .cart-item-quantity {
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .quantity-badge {
            background: #f0f0f0;
            color: var(--text-dark);
            padding: 6px 16px;
            border-radius: 20px;
            font-weight: 500;
            min-width: 60px;
            text-align: center;
        }

        .cart-item-subtotal {
            color: var(--primary-color);
            font-weight: bold;
            font-size: 1.3rem;
            text-align: right;
        }

        .cart-item-subtotal:before {
            content: "¥";
            font-size: 0.9em;
            margin-right: 2px;
        }

        .btn-remove {
            background: transparent;
            color: #dc3545;
            border: 1px solid #dc3545;
            padding: 6px 20px;
            border-radius: 20px;
            font-size: 0.9rem;
            transition: var(--transition);
        }

        .btn-remove:hover {
            background: #dc3545;
            color: white;
            transform: translateY(-2px);
        }

        .btn-remove i {
            margin-right: 5px;
        }

        .empty-cart {
            text-align: center;
            padding: 60px 20px;
        }

        .empty-cart-icon {
            font-size: 4rem;
            color: #ddd;
            margin-bottom: 20px;
        }

        .empty-cart h4 {
            color: var(--text-light);
            margin-bottom: 15px;
        }

        .empty-cart p {
            color: var(--text-lighter);
            margin-bottom: 25px;
        }

        .btn-shopping {
            background: var(--primary-color);
            color: white;
            border: none;
            padding: 12px 30px;
            border-radius: 25px;
            font-weight: 500;
            transition: var(--transition);
            display: inline-flex;
            align-items: center;
        }

        .btn-shopping:hover {
            background: var(--primary-light);
            color: white;
            transform: translateY(-2px);
            box-shadow: 0 6px 15px rgba(255, 68, 0, 0.2);
        }

        .btn-shopping i {
            margin-right: 8px;
        }

        .order-summary {
            background: linear-gradient(135deg, #f9f9f9, #f0f0f0);
            border-radius: var(--radius);
            padding: 25px;
            margin-top: 30px;
        }

        .summary-header {
            font-weight: 600;
            color: var(--text-dark);
            margin-bottom: 20px;
            font-size: 1.2rem;
            display: flex;
            align-items: center;
        }

        .summary-header i {
            color: var(--primary-color);
            margin-right: 10px;
        }

        .summary-item {
            display: flex;
            justify-content: space-between;
            margin-bottom: 12px;
            color: var(--text-light);
        }

        .summary-total {
            display: flex;
            justify-content: space-between;
            margin-top: 20px;
            padding-top: 20px;
            border-top: 2px solid var(--border-color);
            font-size: 1.3rem;
            font-weight: bold;
            color: var(--text-dark);
        }

        .summary-total-amount {
            color: var(--primary-color);
        }

        .summary-total-amount:before {
            content: "¥";
            font-size: 0.9em;
            margin-right: 2px;
        }

        .shipping-section {
            background: #fff8f6;
            border-radius: var(--radius);
            padding: 25px;
            margin-top: 30px;
        }

        .form-label {
            font-weight: 500;
            color: var(--text-dark);
            margin-bottom: 10px;
            display: flex;
            align-items: center;
        }

        .form-label i {
            color: var(--primary-color);
            margin-right: 8px;
        }

        .form-control {
            border-color: var(--border-color);
            border-radius: 6px;
            padding: 12px 15px;
        }

        .form-control:focus {
            border-color: var(--primary-color);
            box-shadow: 0 0 0 0.25rem rgba(255, 68, 0, 0.15);
        }

        .btn-checkout {
            background: linear-gradient(135deg, var(--primary-color), var(--primary-light));
            color: white;
            border: none;
            padding: 16px 40px;
            border-radius: 30px;
            font-weight: 600;
            font-size: 1.1rem;
            transition: var(--transition);
            width: 100%;
            margin-top: 20px;
        }

        .btn-checkout:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(255, 68, 0, 0.3);
            color: white;
        }

        .btn-checkout i {
            margin-right: 10px;
        }

        .cart-message {
            padding: 15px;
            border-radius: var(--radius);
            margin-bottom: 20px;
        }

        .cart-message.error {
            background: #fde8e8;
            color: #c62828;
            border-left: 4px solid #f44336;
        }

        .cart-message.success {
            background: #e8f5e9;
            color: #2e7d32;
            border-left: 4px solid #4caf50;
        }

        .cart-message i {
            margin-right: 8px;
        }

        .continue-shopping {
            text-align: center;
            margin-top: 30px;
            padding-top: 20px;
            border-top: 1px solid var(--border-color);
        }

        @media (max-width: 768px) {
            .cart-container {
                padding: 20px;
            }

            .cart-item {
                padding: 20px 0;
            }

            .cart-item-image {
                width: 80px;
                height: 80px;
            }

            .cart-item-info {
                padding-left: 15px;
            }

            .cart-item-title {
                font-size: 1rem;
            }

            .cart-item-price, .cart-item-subtotal {
                font-size: 1.1rem;
            }

            .btn-checkout {
                padding: 14px 30px;
                font-size: 1rem;
            }
        }
    </style>
    <script>
        (function() {
            const placeholder = 'data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMTAwIiBoZWlnaHQ9IjEwMCIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj48cmVjdCB3aWR0aD0iMTAwIiBoZWlnaHQ9IjEwMCIgZmlsbD0iI2U5ZWNlZiIvPjx0ZXh0IHg9IjUwJSIgeT0iNTAlIiBmb250LWZhbWlseT0iQXJpYWwiIGZvbnQtc2l6ZT0iMTIiIGZpbGw9IiM5OTk5OTkiIHRleHQtYW5jaG9yPSJtaWRkbGUiIGR5PSIuM2VtIj5ObyBJbWFnZTwvdGV4dD48L3N2Zz4=';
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
            // 数量增减按钮
            document.querySelectorAll('.quantity-increase, .quantity-decrease').forEach(btn => {
                btn.addEventListener('click', function() {
                    const productId = this.dataset.productId;
                    const price = parseFloat(this.dataset.price);
                    const input = document.querySelector(`.quantity-input[data-product-id="${productId}"]`);
                    let quantity = parseInt(input.value) || 1;
                    
                    if (this.classList.contains('quantity-increase')) {
                        quantity++;
                    } else {
                        quantity = Math.max(1, quantity - 1);
                    }
                    
                    input.value = quantity;
                    updateSubtotal(productId, price, quantity);
                    updateTotal();
                    
                    // 提交更新到服务器
                    updateCartQuantity(productId, quantity);
                });
            });

            // 禁止输入框的上下箭头
            document.querySelectorAll('.quantity-input').forEach(input => {
                input.addEventListener('wheel', function(e) {
                    if (document.activeElement === this) {
                        e.preventDefault();
                    }
                });
                
                input.addEventListener('keydown', function(e) {
                    if (e.key === 'ArrowUp' || e.key === 'ArrowDown') {
                        e.preventDefault();
                    }
                });
                
                // 输入框变化时更新
                input.addEventListener('change', function() {
                    const productId = this.dataset.productId;
                    const price = parseFloat(this.dataset.price);
                    let quantity = parseInt(this.value) || 1;
                    if (quantity < 1) quantity = 1;
                    this.value = quantity;
                    updateSubtotal(productId, price, quantity);
                    updateTotal();
                    updateCartQuantity(productId, quantity);
                });
            });

            // 更新小计
            function updateSubtotal(productId, price, quantity) {
                const subtotal = price * quantity;
                const subtotalElement = document.querySelector(`.cart-item-subtotal[data-product-id="${productId}"]`);
                if (subtotalElement) {
                    subtotalElement.textContent = subtotal.toFixed(2);
                }
            }

            // 更新总计
            function updateTotal() {
                let total = 0;
                document.querySelectorAll('.cart-item-subtotal').forEach(el => {
                    total += parseFloat(el.textContent) || 0;
                });
                
                // 更新商品总价
                const summaryItems = document.querySelectorAll('.summary-item');
                summaryItems.forEach(item => {
                    const label = item.querySelector('span:first-child');
                    const value = item.querySelector('span:last-child');
                    if (label && label.textContent.includes('商品总价') && value) {
                        value.textContent = '¥' + total.toFixed(2);
                    }
                });
                
                // 更新应付总额
                const totalAmount = document.querySelector('.summary-total-amount');
                if (totalAmount) {
                    totalAmount.textContent = total.toFixed(2);
                }
            }

            // 更新购物车数量到服务器
            function updateCartQuantity(productId, quantity) {
                const formData = new FormData();
                formData.append('action', 'update');
                formData.append('productId', productId);
                formData.append('quantity', quantity);
                
                fetch('cart', {
                    method: 'POST',
                    body: formData
                }).catch(err => {
                    console.error('更新购物车失败:', err);
                });
            }
        });
    </script>
</head>
<body>
<nav class="navbar navbar-expand-lg navbar-light bg-white shadow-sm">
    <div class="container">
        <a class="navbar-brand" href="index.jsp">
            <i class="fas fa-shopping-bag me-2"></i>淘宝商城
        </a>
        <div class="d-flex">
            <a href="index.jsp" class="btn btn-outline-secondary me-2">
                <i class="fas fa-home me-1"></i>首页
            </a>
            <a href="product" class="btn btn-outline-primary">
                <i class="fas fa-store me-1"></i>继续购物
            </a>
        </div>
    </div>
</nav>

<div class="container mt-4">
    <nav aria-label="breadcrumb">
        <ol class="breadcrumb">
            <li class="breadcrumb-item"><a href="index.jsp"><i class="fas fa-home me-1"></i>首页</a></li>
            <li class="breadcrumb-item active">购物车</li>
        </ol>
    </nav>

    <div class="cart-container">
        <div class="cart-header">
            <h3>
                <i class="fas fa-shopping-cart"></i>我的购物车
                <c:if test="${not empty cartItems}">
                    <span class="badge bg-primary ms-2">${fn:length(cartItems)}</span>
                </c:if>
            </h3>
        </div>

        <c:if test="${empty cartItems}">
            <div class="empty-cart">
                <div class="empty-cart-icon">
                    <i class="fas fa-shopping-cart"></i>
                </div>
                <h4>购物车还是空的</h4>
                <p>快去挑选心仪的商品吧</p>
                <a href="index.jsp" class="btn btn-shopping">
                    <i class="fas fa-shopping-bag me-2"></i>去首页逛逛
                </a>
            </div>
        </c:if>

        <c:if test="${not empty cartItems}">
            <c:if test="${not empty msg}">
                <div class="cart-message ${fn:contains(msg, '成功') ? 'success' : 'error'}">
                    <i class="fas ${fn:contains(msg, '成功') ? 'fa-check-circle' : 'fa-exclamation-circle'}"></i>
                        ${msg}
                </div>
            </c:if>

            <form method="post" action="order">
                <input type="hidden" name="action" value="create"/>

                <div class="table-responsive">
                    <table class="table align-middle">
                        <thead class="table-light">
                        <tr>
                            <th width="40%">商品信息</th>
                            <th class="text-center">单价</th>
                            <th class="text-center">数量</th>
                            <th class="text-center">小计</th>
                            <th class="text-center">操作</th>
                        </tr>
                        </thead>
                        <tbody>
                        <c:set var="total" value="0"/>
                        <c:forEach var="item" items="${cartItems}">
                            <tr class="cart-item-row">
                                <td>
                                    <div class="d-flex align-items-center">
                                        <c:set var="imageUrl" value="${item.productImage}"/>
                                        <c:choose>
                                            <c:when test="${empty imageUrl}">
                                                <c:set var="imageUrl" value="data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMTAwIiBoZWlnaHQ9IjEwMCIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj48cmVjdCB3aWR0aD0iMTAwIiBoZWlnaHQ9IjEwMCIgZmlsbD0iI2U5ZWNlZiIvPjx0ZXh0IHg9IjUwJSIgeT0iNTAlIiBmb250LWZhbWlseT0iQXJpYWwiIGZvbnQtc2l6ZT0iMTIiIGZpbGw9IiM5OTk5OTkiIHRleHQtYW5jaG9yPSJtaWRkbGUiIGR5PSIuM2VtIj5ObyBJbWFnZTwvdGV4dD48L3N2Zz4="/>
                                            </c:when>
                                            <c:when test="${fn:contains(imageUrl, 'via.placeholder.com') or fn:contains(imageUrl, '300x300.png')}">
                                                <c:set var="imageUrl" value="data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMTAwIiBoZWlnaHQ9IjEwMCIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj48cmVjdCB3aWR0aD0iMTAwIiBoZWlnaHQ9IjEwMCIgZmlsbD0iI2U5ZWNlZiIvPjx0ZXh0IHg9IjUwJSIgeT0iNTAlIiBmb250LWZhbWlseT0iQXJpYWwiIGZvbnQtc2l6ZT0iMTIiIGZpbGw9IiM5OTk5OTkiIHRleHQtYW5jaG9yPSJtaWRkbGUiIGR5PSIuM2VtIj5ObyBJbWFnZTwvdGV4dD48L3N2Zz4="/>
                                            </c:when>
                                        </c:choose>
                                        <img src="${imageUrl}" class="cart-item-image" alt="${item.productName}"
                                             onerror="this.onerror=null; this.src='data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMTAwIiBoZWlnaHQ9IjEwMCIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj48cmVjdCB3aWR0aD0iMTAwIiBoZWlnaHQ9IjEwMCIgZmlsbD0iI2U5ZWNlZiIvPjx0ZXh0IHg9IjUwJSIgeT0iNTAlIiBmb250LWZhbWlseT0iQXJpYWwiIGZvbnQtc2l6ZT0iMTIiIGZpbGw9IiM5OTk5OTkiIHRleHQtYW5jaG9yPSJtaWRkbGUiIGR5PSIuM2VtIj5ObyBJbWFnZTwvdGV4dD48L3N2Zz4==';">
                                        <div class="cart-item-info">
                                            <div class="cart-item-title">
                                                    ${item.productName}
                                            </div>
                                            <div class="text-muted small">
                                                商品ID: ${item.productId}
                                            </div>
                                        </div>
                                    </div>
                                </td>
                                <td class="text-center">
                                    <div class="cart-item-price">${item.productPrice}</div>
                                </td>
                                <td class="text-center">
                                    <div class="cart-item-quantity justify-content-center">
                                        <div class="input-group" style="max-width: 120px; margin: 0 auto;">
                                            <button type="button" class="btn btn-outline-secondary btn-sm quantity-decrease" 
                                                    data-product-id="${item.productId}" 
                                                    data-price="${item.productPrice}"
                                                    style="border-radius: 20px 0 0 20px;">-</button>
                                            <input type="number" class="form-control form-control-sm text-center quantity-input" 
                                                   value="${item.quantity}" min="1" 
                                                   data-product-id="${item.productId}"
                                                   data-price="${item.productPrice}"
                                                   style="border-radius: 0; -moz-appearance: textfield;">
                                            <button type="button" class="btn btn-outline-secondary btn-sm quantity-increase" 
                                                    data-product-id="${item.productId}" 
                                                    data-price="${item.productPrice}"
                                                    style="border-radius: 0 20px 20px 0;">+</button>
                                        </div>
                                    </div>
                                </td>
                                <td class="text-center">
                                    <div class="cart-item-subtotal" data-product-id="${item.productId}">${item.subtotal}</div>
                                </td>
                                <td class="text-center">
                                    <a href="cart?action=remove&productId=${item.productId}" class="btn btn-remove">
                                        <i class="fas fa-trash-alt"></i>删除
                                    </a>
                                </td>
                            </tr>
                            <c:set var="total" value="${total + item.subtotal}"/>
                        </c:forEach>
                        </tbody>
                    </table>
                </div>

                <div class="shipping-section">
                    <h5 class="mb-4">
                        <i class="fas fa-map-marker-alt me-2"></i>收货地址
                    </h5>
                    <div class="mb-3">
                        <label class="form-label">
                            <i class="fas fa-home"></i>详细地址
                        </label>
                        <input type="text" name="address" class="form-control" required placeholder="请输入详细的收货地址（街道、门牌号）">
                    </div>
                </div>

                <div class="order-summary">
                    <div class="summary-header">
                        <i class="fas fa-receipt"></i>订单总计
                    </div>

                    <div class="summary-item">
                        <span>商品总价</span>
                        <span>¥${total}</span>
                    </div>
                    <div class="summary-item">
                        <span>运费</span>
                        <span class="text-success">包邮</span>
                    </div>
                    <div class="summary-item">
                        <span>优惠</span>
                        <span class="text-success">-¥0.00</span>
                    </div>

                    <div class="summary-total">
                        <span>应付总额</span>
                        <span class="summary-total-amount">${total}</span>
                    </div>
                </div>

                <div class="d-flex justify-content-between align-items-center mt-4">
                    <a href="product" class="btn btn-outline-secondary">
                        <i class="fas fa-arrow-left me-2"></i>继续购物
                    </a>
                    <button type="submit" class="btn btn-checkout">
                        <i class="fas fa-credit-card me-2"></i>提交订单
                    </button>
                </div>
            </form>
        </c:if>

        <c:if test="${not empty cartItems}">
            <div class="continue-shopping">
                <a href="product" class="text-decoration-none text-primary">
                    <i class="fas fa-plus-circle me-2"></i>继续添加商品
                </a>
            </div>
        </c:if>
    </div>
</div>

<footer class="bg-dark text-white mt-5 py-4">
    <div class="container">
        <div class="row">
            <div class="col-md-6">
                <h5><i class="fas fa-shopping-bag me-2"></i>淘宝商城</h5>
                <p class="mb-0">为您提供优质的商品和便捷的购物体验</p>
            </div>
            <div class="col-md-6 text-end">
                <p class="mb-0">© 2024 淘宝商城 版权所有</p>
            </div>
        </div>
    </div>
</footer>
</body>
</html>
