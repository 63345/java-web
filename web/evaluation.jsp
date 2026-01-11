<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ page import="com.taobao.model.User" %>
<%
    User currentUser = (User) session.getAttribute("currentUser");
    if (currentUser == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>评价商品 - 哇塞淘宝大卖场</title>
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

        .evaluation-container {
            max-width: 800px;
            margin: 30px auto;
            padding: 20px;
        }

        .evaluation-card {
            background: var(--white);
            border-radius: var(--radius);
            box-shadow: var(--shadow);
            padding: 30px;
        }

        .evaluation-header {
            border-bottom: 2px solid var(--primary-color);
            padding-bottom: 20px;
            margin-bottom: 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .order-info {
            background: #f9f9f9;
            border-radius: var(--radius);
            padding: 20px;
            margin-bottom: 30px;
        }

        .order-info h6 {
            color: var(--text-light);
            margin-bottom: 10px;
        }

        .product-selection {
            margin-bottom: 30px;
        }

        .product-radio-group {
            display: flex;
            flex-direction: column;
            gap: 15px;
        }

        .product-item {
            display: flex;
            align-items: center;
            padding: 15px;
            border: 1px solid var(--border-color);
            border-radius: var(--radius);
            cursor: pointer;
            transition: var(--transition);
        }

        .product-item:hover {
            border-color: var(--primary-color);
            background: #fff9f7;
        }

        .product-item.selected {
            border-color: var(--primary-color);
            background: #fff9f7;
            box-shadow: 0 0 0 2px rgba(255, 68, 0, 0.1);
        }

        .product-radio {
            margin-right: 15px;
        }

        .product-info {
            flex: 1;
        }

        .product-name {
            font-weight: 600;
            margin-bottom: 5px;
        }

        .product-price {
            color: var(--primary-color);
            font-weight: 500;
        }

        .product-price:before {
            content: "¥";
            font-size: 0.9em;
            margin-right: 2px;
        }

        .rating-section {
            margin-bottom: 30px;
        }

        .rating-title {
            font-weight: 600;
            margin-bottom: 15px;
        }

        .star-rating {
            display: flex;
            gap: 10px;
            margin-bottom: 20px;
        }

        .star-rating i {
            font-size: 2rem;
            color: #ddd;
            cursor: pointer;
            transition: var(--transition);
        }

        .star-rating i:hover {
            transform: scale(1.2);
        }

        .star-rating i.active {
            color: #ffc107;
        }

        .rating-description {
            display: flex;
            justify-content: space-between;
            color: var(--text-light);
            font-size: 0.9rem;
        }

        .comment-section textarea {
            min-height: 120px;
            resize: vertical;
        }

        .form-control:focus {
            border-color: var(--primary-color);
            box-shadow: 0 0 0 0.25rem rgba(255, 68, 0, 0.15);
        }

        .btn-primary {
            background: var(--primary-color);
            border-color: var(--primary-color);
            padding: 10px 30px;
            font-weight: 600;
        }

        .btn-primary:hover {
            background: var(--primary-light);
            border-color: var(--primary-light);
        }

        .btn-outline-secondary {
            border-color: var(--border-color);
            color: var(--text-light);
        }

        .btn-outline-secondary:hover {
            border-color: var(--primary-color);
            color: var(--primary-color);
            background: rgba(255, 68, 0, 0.05);
        }
    </style>
</head>
<body>
<nav class="navbar navbar-expand-lg navbar-light bg-white shadow-sm">
    <div class="container">
        <a class="navbar-brand" href="index.jsp">
            <i class="fas fa-shopping-bag me-2"></i>哇塞淘宝大卖场
        </a>
        <div class="d-flex align-items-center">
            <span class="navbar-text me-3 fw-bold">
                <i class="fas fa-user-circle me-1"></i><%= currentUser.getUsername() %>
            </span>
            <a href="user-center" class="btn btn-outline-secondary me-2">
                <i class="fas fa-arrow-left me-1"></i>返回个人中心
            </a>
        </div>
    </div>
</nav>

<div class="container evaluation-container">
    <div class="evaluation-card">
        <div class="evaluation-header">
            <h4><i class="fas fa-star me-2"></i>评价商品</h4>
            <span class="badge bg-primary">订单号: ${order.orderNo}</span>
        </div>

        <div class="order-info">
            <h6><i class="fas fa-clipboard-list me-2"></i>订单信息</h6>
            <div class="row">
                <div class="col-md-6">
                    <p class="mb-1"><strong>下单时间：</strong>
                        <fmt:formatDate value="${order.createTime}" pattern="yyyy-MM-dd HH:mm"/>
                    </p>
                    <p class="mb-1"><strong>订单金额：</strong>
                        <span class="text-primary">¥${order.totalAmount}</span>
                    </p>
                </div>
                <div class="col-md-6">
                    <p class="mb-1"><strong>收货地址：</strong>${order.address}</p>
                    <p class="mb-1"><strong>支付方式：</strong>${order.payType}</p>
                </div>
            </div>
        </div>

        <form method="post" action="evaluation" id="evaluationForm">
            <input type="hidden" name="orderNo" value="${order.orderNo}">
            <input type="hidden" name="productId" id="selectedProductId">

            <!-- 商品选择 -->
            <div class="product-selection">
                <h6 class="rating-title">
                    <i class="fas fa-box me-2"></i>请选择要评价的商品
                </h6>
                <div class="product-radio-group">
                    <c:forEach var="item" items="${orderItems}">
                        <div class="product-item" onclick="selectProduct(${item.productId})" id="product-${item.productId}">
                            <div class="product-radio">
                                <i class="fas fa-circle" style="color: #ddd;"></i>
                            </div>
                            <div class="product-info">
                                <div class="product-name">${item.productName}</div>
                                <div class="d-flex justify-content-between">
                                    <span class="product-price">${item.productPrice} × ${item.quantity}</span>
                                    <small class="text-muted">小计: ¥${item.subtotal}</small>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </div>

            <!-- 星级评分 -->
            <div class="rating-section">
                <h6 class="rating-title">
                    <i class="fas fa-star me-2"></i>请选择评分
                </h6>
                <div class="star-rating">
                    <i class="fas fa-star" data-rating="1"></i>
                    <i class="fas fa-star" data-rating="2"></i>
                    <i class="fas fa-star" data-rating="3"></i>
                    <i class="fas fa-star" data-rating="4"></i>
                    <i class="fas fa-star" data-rating="5"></i>
                </div>
                <div class="rating-description">
                    <span>非常不满意</span>
                    <span>非常满意</span>
                </div>
                <input type="hidden" name="stars" id="ratingValue" value="5">
            </div>

            <!-- 评价内容 -->
            <div class="comment-section mb-4">
                <h6 class="rating-title">
                    <i class="fas fa-comment me-2"></i>评价内容
                </h6>
                <textarea name="content" class="form-control" placeholder="请写下您的使用感受，对其他人帮助很大哦~" required></textarea>
            </div>

            <div class="d-flex justify-content-between">
                <a href="user-center" class="btn btn-outline-secondary">
                    <i class="fas fa-times me-2"></i>取消评价
                </a>
                <button type="submit" class="btn btn-primary" id="submitBtn">
                    <i class="fas fa-paper-plane me-2"></i>提交评价
                </button>
            </div>
        </form>
    </div>
</div>

<script>
    let selectedProductId = null;
    let selectedRating = 5;

    // 商品选择功能
    function selectProduct(productId) {
        // 移除之前的选择
        if (selectedProductId) {
            const prevItem = document.getElementById('product-' + selectedProductId);
            if (prevItem) {
                prevItem.classList.remove('selected');
                const prevRadio = prevItem.querySelector('.product-radio i');
                prevRadio.style.color = '#ddd';
            }
        }

        // 设置新的选择
        selectedProductId = productId;
        const currentItem = document.getElementById('product-' + productId);
        currentItem.classList.add('selected');
        const currentRadio = currentItem.querySelector('.product-radio i');
        currentRadio.style.color = '#ff4400';

        // 更新隐藏字段
        document.getElementById('selectedProductId').value = productId;

        // 启用提交按钮
        updateSubmitButton();
    }

    // 星级评分功能
    document.querySelectorAll('.star-rating i').forEach(star => {
        star.addEventListener('click', function() {
            const rating = parseInt(this.getAttribute('data-rating'));
            selectedRating = rating;

            // 更新星星显示
            const stars = document.querySelectorAll('.star-rating i');
            stars.forEach((s, index) => {
                if (index < rating) {
                    s.classList.add('active');
                } else {
                    s.classList.remove('active');
                }
            });

            // 更新隐藏字段
            document.getElementById('ratingValue').value = rating;
            updateSubmitButton();
        });
    });

    // 初始化星星为5星
    document.querySelectorAll('.star-rating i').forEach((star, index) => {
        if (index < 5) {
            star.classList.add('active');
        }
    });

    // 更新提交按钮状态
    function updateSubmitButton() {
        const submitBtn = document.getElementById('submitBtn');
        if (selectedProductId) {
            submitBtn.disabled = false;
            submitBtn.innerHTML = '<i class="fas fa-paper-plane me-2"></i>提交评价';
        } else {
            submitBtn.disabled = true;
            submitBtn.innerHTML = '<i class="fas fa-exclamation-circle me-2"></i>请先选择商品';
        }
    }

    // 表单提交验证
    document.getElementById('evaluationForm').addEventListener('submit', function(e) {
        if (!selectedProductId) {
            e.preventDefault();
            alert('请选择要评价的商品');
            return false;
        }

        if (!selectedRating || selectedRating < 1 || selectedRating > 5) {
            e.preventDefault();
            alert('请选择评分');
            return false;
        }

        const content = document.querySelector('textarea[name="content"]').value.trim();
        if (!content) {
            e.preventDefault();
            alert('请填写评价内容');
            return false;
        }

        return true;
    });

    // 页面加载时默认选择第一个商品
    window.addEventListener('DOMContentLoaded', function() {
        const firstProduct = document.querySelector('.product-item');
        if (firstProduct) {
            const firstProductId = firstProduct.id.replace('product-', '');
            selectProduct(firstProductId);
        }
        updateSubmitButton();
    });
</script>
</body>
</html>