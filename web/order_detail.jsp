<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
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
    <title>订单详情 - 淘宝大卖场</title>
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

        .order-detail-container {
            max-width: 1000px;
            margin: 30px auto;
            padding: 20px;
        }

        .detail-card {
            background: var(--white);
            border-radius: var(--radius);
            box-shadow: var(--shadow-light);
            padding: 30px;
            margin-bottom: 20px;
        }

        .detail-header {
            border-bottom: 2px solid var(--primary-color);
            padding-bottom: 15px;
            margin-bottom: 25px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .detail-header h4 {
            color: var(--text-dark);
            font-weight: 600;
            margin: 0;
            display: flex;
            align-items: center;
        }

        .detail-header i {
            color: var(--primary-color);
            margin-right: 10px;
        }

        .order-status-badge {
            padding: 8px 20px;
            border-radius: 20px;
            font-weight: 500;
            font-size: 0.9rem;
        }

        .status-wait-pay {
            background: #fff3e0;
            color: #f57c00;
        }

        .status-paid {
            background: #e3f2fd;
            color: #1976d2;
        }

        .status-shipped {
            background: #e8f5e9;
            color: #2e7d32;
        }

        .status-received {
            background: #f3e5f5;
            color: #7b1fa2;
        }

        .status-commented {
            background: #e0f7fa;
            color: #00838f;
        }

        .status-cancelled {
            background: #ffebee;
            color: #c62828;
        }

        .info-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 20px;
            margin-bottom: 25px;
        }

        .info-item {
            display: flex;
            flex-direction: column;
        }

        .info-label {
            font-size: 0.85rem;
            color: var(--text-light);
            margin-bottom: 5px;
        }

        .info-value {
            font-weight: 500;
            color: var(--text-dark);
            font-size: 1rem;
        }

        .info-value.amount {
            color: var(--primary-color);
            font-size: 1.3rem;
            font-weight: bold;
        }

        .info-value.amount:before {
            content: "¥";
            font-size: 0.9em;
            margin-right: 2px;
        }

        .order-items {
            margin-top: 25px;
        }

        .item-row {
            display: flex;
            align-items: center;
            padding: 20px;
            border-bottom: 1px solid var(--border-color);
            transition: var(--transition);
        }

        .item-row:last-child {
            border-bottom: none;
        }

        .item-row:hover {
            background: #f9f9f9;
        }

        .item-image {
            width: 80px;
            height: 80px;
            object-fit: cover;
            border-radius: var(--radius);
            background: #f9f9f9;
            margin-right: 20px;
        }

        .item-info {
            flex: 1;
        }

        .item-name {
            font-weight: 600;
            color: var(--text-dark);
            margin-bottom: 5px;
        }

        .item-specs {
            color: var(--text-light);
            font-size: 0.9rem;
        }

        .item-price {
            color: var(--primary-color);
            font-weight: bold;
            font-size: 1.1rem;
            min-width: 100px;
            text-align: right;
        }

        .item-price:before {
            content: "¥";
            font-size: 0.9em;
            margin-right: 2px;
        }

        .item-quantity {
            color: var(--text-light);
            min-width: 80px;
            text-align: center;
        }

        .item-subtotal {
            color: var(--primary-color);
            font-weight: bold;
            font-size: 1.1rem;
            min-width: 120px;
            text-align: right;
        }

        .item-subtotal:before {
            content: "¥";
            font-size: 0.9em;
            margin-right: 2px;
        }

        .summary-section {
            background: #f9f9f9;
            border-radius: var(--radius);
            padding: 25px;
            margin-top: 25px;
        }

        .summary-row {
            display: flex;
            justify-content: space-between;
            margin-bottom: 12px;
            color: var(--text-light);
        }

        .summary-row.total {
            margin-top: 15px;
            padding-top: 15px;
            border-top: 2px solid var(--border-color);
            font-size: 1.2rem;
            font-weight: bold;
            color: var(--text-dark);
        }

        .summary-row.total .summary-value {
            color: var(--primary-color);
            font-size: 1.4rem;
        }

        .summary-value:before {
            content: "¥";
            font-size: 0.9em;
            margin-right: 2px;
        }

        .logistics-section {
            background: #f0f7ff;
            border-left: 4px solid #4facfe;
            border-radius: var(--radius);
            padding: 20px;
            margin-top: 25px;
        }

        .logistics-title {
            font-weight: 600;
            color: var(--text-dark);
            margin-bottom: 10px;
            display: flex;
            align-items: center;
        }

        .logistics-title i {
            color: #4facfe;
            margin-right: 10px;
        }

        .logistics-info {
            color: var(--text-light);
            font-size: 0.9rem;
        }

        .action-buttons {
            display: flex;
            gap: 10px;
            margin-top: 25px;
            flex-wrap: wrap;
        }

        .btn-action {
            padding: 10px 25px;
            border-radius: 20px;
            font-weight: 500;
            border: none;
            transition: var(--transition);
            display: inline-flex;
            align-items: center;
            text-decoration: none;
        }

        .btn-action i {
            margin-right: 8px;
        }

        .btn-pay {
            background: var(--primary-color);
            color: white;
        }

        .btn-pay:hover {
            background: var(--primary-light);
            color: white;
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(255, 68, 0, 0.2);
        }

        .btn-receive {
            background: #4caf50;
            color: white;
        }

        .btn-receive:hover {
            background: #388e3c;
            color: white;
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(76, 175, 80, 0.2);
        }

        .btn-outline {
            border: 1px solid var(--border-color);
            color: var(--text-light);
            background: transparent;
        }

        .btn-outline:hover {
            border-color: var(--primary-color);
            color: var(--primary-color);
            background: rgba(255, 68, 0, 0.05);
        }

        .status-update-indicator {
            display: inline-block;
            width: 8px;
            height: 8px;
            border-radius: 50%;
            background: #4caf50;
            margin-left: 8px;
            animation: pulse 2s infinite;
        }

        @keyframes pulse {
            0%, 100% { opacity: 1; }
            50% { opacity: 0.5; }
        }

        @media (max-width: 768px) {
            .info-grid {
                grid-template-columns: 1fr;
            }

            .item-row {
                flex-wrap: wrap;
            }

            .item-price, .item-quantity, .item-subtotal {
                margin-top: 10px;
                text-align: left;
            }

            .action-buttons {
                flex-direction: column;
            }

            .btn-action {
                width: 100%;
                justify-content: center;
            }
        }
    </style>
</head>
<body>
<nav class="navbar navbar-expand-lg navbar-light bg-white shadow-sm">
    <div class="container">
        <a class="navbar-brand" href="index.jsp">
            <i class="fas fa-shopping-bag me-2"></i>淘宝大卖场
        </a>
        <div class="d-flex align-items-center">
            <a href="user-center" class="btn btn-outline-secondary me-2">
                <i class="fas fa-arrow-left me-1"></i>返回个人中心
            </a>
        </div>
    </div>
</nav>

<div class="container order-detail-container">
    <div class="detail-card">
        <div class="detail-header">
            <h4>
                <i class="fas fa-receipt"></i>订单详情
            </h4>
            <c:choose>
                <c:when test="${order.status == 'WAIT_PAY'}">
                    <span class="order-status-badge status-wait-pay">待付款</span>
                </c:when>
                <c:when test="${order.status == 'PAID'}">
                    <span class="order-status-badge status-paid">已付款</span>
                </c:when>
                <c:when test="${order.status == 'SHIPPED'}">
                    <span class="order-status-badge status-shipped">已发货</span>
                </c:when>
                <c:when test="${order.status == 'RECEIVED'}">
                    <span class="order-status-badge status-received">已收货</span>
                </c:when>
                <c:when test="${order.status == 'COMMENTED'}">
                    <span class="order-status-badge status-commented">已评价</span>
                </c:when>
                <c:when test="${order.status == 'CANCELLED'}">
                    <span class="order-status-badge status-cancelled">已取消</span>
                </c:when>
                <c:otherwise>
                    <span class="order-status-badge">${order.status}</span>
                </c:otherwise>
            </c:choose>
        </div>

        <div class="info-grid">
            <div class="info-item">
                <span class="info-label">订单号</span>
                <span class="info-value">${order.orderNo}</span>
            </div>
            <div class="info-item">
                <span class="info-label">订单金额</span>
                <span class="info-value amount">${order.totalAmount}</span>
            </div>
            <div class="info-item">
                <span class="info-label">支付方式</span>
                <span class="info-value">${order.payType}</span>
            </div>
            <div class="info-item">
                <span class="info-label">收货地址</span>
                <span class="info-value">${order.address}</span>
            </div>
            <div class="info-item">
                <span class="info-label">下单时间</span>
                <span class="info-value">
                    <fmt:formatDate value="${order.createTime}" pattern="yyyy-MM-dd HH:mm:ss"/>
                </span>
            </div>
            <c:if test="${order.payTime != null}">
                <div class="info-item">
                    <span class="info-label">支付时间</span>
                    <span class="info-value">
                        <fmt:formatDate value="${order.payTime}" pattern="yyyy-MM-dd HH:mm:ss"/>
                    </span>
                </div>
            </c:if>
            <c:if test="${order.shipTime != null}">
                <div class="info-item">
                    <span class="info-label">发货时间</span>
                    <span class="info-value">
                        <fmt:formatDate value="${order.shipTime}" pattern="yyyy-MM-dd HH:mm:ss"/>
                    </span>
                </div>
            </c:if>
            <c:if test="${order.receiveTime != null}">
                <div class="info-item">
                    <span class="info-label">收货时间</span>
                    <span class="info-value">
                        <fmt:formatDate value="${order.receiveTime}" pattern="yyyy-MM-dd HH:mm:ss"/>
                    </span>
                </div>
            </c:if>
        </div>

        <!-- 订单商品 -->
        <div class="order-items">
            <h5 class="mb-3">
                <i class="fas fa-box me-2" style="color: var(--primary-color);"></i>订单商品
            </h5>
            <c:forEach var="item" items="${orderItems}">
                <div class="item-row">
                    <c:set var="product" value="${productMap[item.productId]}"/>
                    <c:set var="imageUrl" value="${product != null ? product.mainImage : ''}"/>
                    <c:if test="${empty imageUrl or (imageUrl != '' and (fn:contains(imageUrl, 'via.placeholder.com') or fn:contains(imageUrl, '300x300.png')))}">
                        <c:set var="imageUrl" value="data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iODAiIGhlaWdodD0iODAiIHhtbG5zPSJodHRwOi8vd3d3LnczLm9yZy8yMDAwL3N2ZyI+PHJlY3Qgd2lkdGg9IjgwIiBoZWlnaHQ9IjgwIiBmaWxsPSIjZTllY2VmIi8+PHRleHQgeD0iNTAlIiB5PSI1MCUiIGZvbnQtZmFtaWx5PSJBcmlhbCIgZm9udC1zaXplPSIxMiIgZmlsbD0iIzk5OTk5OSIgdGV4dC1hbmNob3I9Im1pZGRsZSIgZHk9Ii4zZW0iPk5vIEltYWdlPC90ZXh0Pjwvc3ZnPg=="/>
                    </c:if>
                    <img src="${imageUrl}" class="item-image" alt="${item.productName}"
                         onerror="this.onerror=null; this.src='data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iODAiIGhlaWdodD0iODAiIHhtbG5zPSJodHRwOi8vd3d3LnczLm9yZy8yMDAwL3N2ZyI+PHJlY3Qgd2lkdGg9IjgwIiBoZWlnaHQ9IjgwIiBmaWxsPSIjZTllY2VmIi8+PHRleHQgeD0iNTAlIiB5PSI1MCUiIGZvbnQtZmFtaWx5PSJBcmlhbCIgZm9udC1zaXplPSIxMiIgZmlsbD0iIzk5OTk5OSIgdGV4dC1hbmNob3I9Im1pZGRsZSIgZHk9Ii4zZW0iPk5vIEltYWdlPC90ZXh0Pjwvc3ZnPg==';">
                    <div class="item-info">
                        <div class="item-name">${item.productName}</div>
                        <div class="item-specs">商品ID: ${item.productId}</div>
                    </div>
                    <div class="item-price">${item.productPrice}</div>
                    <div class="item-quantity">× ${item.quantity}</div>
                    <div class="item-subtotal">${item.subtotal}</div>
                </div>
            </c:forEach>
        </div>

        <!-- 订单汇总 -->
        <div class="summary-section">
            <div class="summary-row">
                <span>商品总价</span>
                <span class="summary-value">${order.totalAmount}</span>
            </div>
            <div class="summary-row">
                <span>运费</span>
                <span class="text-success">包邮</span>
            </div>
            <div class="summary-row">
                <span>优惠</span>
                <span class="text-success">-¥0.00</span>
            </div>
            <div class="summary-row total">
                <span>应付总额</span>
                <span class="summary-value">${order.totalAmount}</span>
            </div>
        </div>

        <!-- 物流信息 -->
        <c:if test="${not empty logistics}">
            <div class="logistics-section">
                <div class="logistics-title">
                    <i class="fas fa-truck"></i>物流信息
                </div>
                <div class="logistics-info">
                    ${logistics.company} - ${logistics.trackingNo}
                    <c:if test="${logistics.updateTime != null}">
                        <small class="text-muted ms-2">
                            <fmt:formatDate value="${logistics.updateTime}" pattern="MM-dd HH:mm"/>
                        </small>
                    </c:if>
                </div>
            </div>
        </c:if>

        <!-- 操作按钮 -->
        <div class="action-buttons">
            <c:if test="${order.status == 'WAIT_PAY'}">
                <form method="post" action="order" class="d-inline">
                    <input type="hidden" name="action" value="pay">
                    <input type="hidden" name="orderNo" value="${order.orderNo}">
                    <button type="submit" class="btn-action btn-pay">
                        <i class="fas fa-credit-card"></i>立即支付
                    </button>
                </form>
            </c:if>
            <c:if test="${order.status == 'SHIPPED'}">
                <form method="post" action="order" class="d-inline">
                    <input type="hidden" name="action" value="receive">
                    <input type="hidden" name="orderNo" value="${order.orderNo}">
                    <button type="submit" class="btn-action btn-receive">
                        <i class="fas fa-check-circle"></i>确认收货
                    </button>
                </form>
            </c:if>
            <a href="user-center" class="btn-action btn-outline">
                <i class="fas fa-arrow-left"></i>返回个人中心
            </a>
        </div>
    </div>
</div>

<footer class="bg-dark text-white py-4 mt-5">
    <div class="container">
        <div class="row">
            <div class="col-md-6">
                <h5><i class="fas fa-shopping-bag me-2"></i>淘宝大卖场</h5>
                <p class="mb-0">为您提供优质的商品和便捷的购物体验</p>
            </div>
            <div class="col-md-6 text-end">
                <p class="mb-0">© 2024 淘宝大卖场 版权所有</p>
            </div>
        </div>
    </div>
</footer>

<script>
    // 实时更新订单状态
    function updateOrderStatus() {
        const orderNo = '${order.orderNo}';
        fetch('order?action=detail&orderNo=' + orderNo)
            .then(response => response.text())
            .then(html => {
                // 这里可以解析返回的HTML并更新状态显示
                // 为了简化，我们每30秒刷新一次页面
            })
            .catch(err => console.error('更新订单状态失败:', err));
    }

    // 每30秒更新一次订单状态
    setInterval(updateOrderStatus, 30000);
</script>
</body>
</html>

