<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ page import="com.taobao.model.User" %>
<%
    User currentUser = (User) session.getAttribute("currentUser");
    // 个人中心只允许CUSTOMER角色访问，不允许SHOP和ADMIN角色
    if (currentUser == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    String role = currentUser.getRole();
    // 如果角色是SHOP或ADMIN，重定向到对应页面
    if ("SHOP".equals(role)) {
        response.sendRedirect("shop-admin");
        return;
    }
    if ("ADMIN".equals(role)) {
        response.sendRedirect("admin");
        return;
    }
%>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>个人中心 - 淘宝商城</title>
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

        .user-center-container {
            padding-top: 30px;
            padding-bottom: 50px;
        }

        .user-profile-sidebar {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border-radius: var(--radius);
            box-shadow: var(--shadow);
            padding: 30px;
            color: white;
            margin-bottom: 30px;
            position: relative;
            overflow: hidden;
        }

        .user-profile-sidebar:before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: rgba(0, 0, 0, 0.1);
        }

        .user-avatar {
            width: 100px;
            height: 100px;
            border-radius: 50%;
            background: rgba(255, 255, 255, 0.2);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 40px;
            margin: 0 auto 20px;
            border: 3px solid rgba(255, 255, 255, 0.3);
            position: relative;
            z-index: 1;
        }

        .user-info {
            text-align: center;
            position: relative;
            z-index: 1;
        }

        .user-name {
            font-size: 1.6rem;
            font-weight: 600;
            margin-bottom: 5px;
        }

        .user-role {
            background: rgba(255, 255, 255, 0.2);
            padding: 4px 15px;
            border-radius: 20px;
            font-size: 0.9rem;
            display: inline-block;
            margin-bottom: 20px;
        }

        .user-stats {
            display: flex;
            justify-content: space-around;
            margin-top: 20px;
            position: relative;
            z-index: 1;
        }

        .stat-item {
            text-align: center;
        }

        .stat-value {
            font-size: 1.5rem;
            font-weight: 600;
            margin-bottom: 5px;
        }

        .stat-label {
            font-size: 0.9rem;
            opacity: 0.9;
        }

        .user-quick-actions {
            background: var(--white);
            border-radius: var(--radius);
            box-shadow: var(--shadow-light);
            padding: 25px;
            margin-bottom: 30px;
        }

        .section-title {
            color: var(--text-dark);
            font-weight: 600;
            margin-bottom: 20px;
            padding-bottom: 15px;
            border-bottom: 2px solid var(--primary-color);
            position: relative;
            display: flex;
            align-items: center;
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

        .section-title i {
            color: var(--primary-color);
            margin-right: 10px;
        }

        .quick-actions {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(120px, 1fr));
            gap: 15px;
        }

        .action-item {
            text-align: center;
            padding: 20px 10px;
            background: #f9f9f9;
            border-radius: var(--radius);
            transition: var(--transition);
            text-decoration: none;
            color: var(--text-dark);
            display: block;
        }

        .action-item:hover {
            background: var(--primary-color);
            color: white;
            transform: translateY(-5px);
            box-shadow: var(--shadow);
        }

        .action-item:hover .action-icon {
            background: white;
            color: var(--primary-color);
        }

        .action-icon {
            width: 50px;
            height: 50px;
            border-radius: 50%;
            background: var(--primary-color);
            color: white;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 20px;
            margin: 0 auto 10px;
            transition: var(--transition);
        }

        .action-label {
            font-weight: 500;
            font-size: 0.9rem;
        }

        .order-section {
            background: var(--white);
            border-radius: var(--radius);
            box-shadow: var(--shadow-light);
            padding: 30px;
            margin-bottom: 30px;
        }

        .order-tabs {
            border-bottom: 2px solid var(--border-color);
            margin-bottom: 25px;
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
        }

        .order-tab {
            padding: 10px 25px;
            background: transparent;
            border: none;
            border-radius: 20px;
            font-weight: 500;
            color: var(--text-light);
            transition: var(--transition);
            position: relative;
            text-decoration: none;
            display: inline-block;
        }

        .order-tab:hover {
            color: var(--primary-color);
            background: rgba(255, 68, 0, 0.1);
        }

        .order-tab.active {
            color: white;
            background: var(--primary-color);
            box-shadow: 0 4px 12px rgba(255, 68, 0, 0.2);
        }

        .order-tab .badge {
            position: absolute;
            top: -5px;
            right: -5px;
            font-size: 0.7rem;
            padding: 3px 7px;
        }

        .order-card {
            border: 1px solid var(--border-color);
            border-radius: var(--radius);
            padding: 25px;
            margin-bottom: 20px;
            transition: var(--transition);
            background: #fcfcfc;
        }

        .order-card:hover {
            transform: translateY(-3px);
            box-shadow: var(--shadow);
            border-color: var(--primary-light);
            background: var(--white);
        }

        .order-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
            padding-bottom: 15px;
            border-bottom: 1px solid var(--border-color);
        }

        .order-number {
            font-weight: 600;
            color: var(--text-dark);
            font-size: 1.1rem;
        }

        .order-number a {
            color: inherit;
            text-decoration: none;
        }

        .order-number a:hover {
            color: var(--primary-color);
        }

        .order-status {
            padding: 6px 15px;
            border-radius: 20px;
            font-weight: 500;
            font-size: 0.85rem;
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

        .order-details {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(150px, 1fr));
            gap: 15px;
            margin-bottom: 20px;
        }

        .detail-item {
            display: flex;
            flex-direction: column;
        }

        .detail-label {
            font-size: 0.85rem;
            color: var(--text-light);
            margin-bottom: 5px;
        }

        .detail-value {
            font-weight: 500;
            color: var(--text-dark);
        }

        .detail-value.amount {
            color: var(--primary-color);
            font-size: 1.2rem;
        }

        .detail-value.amount:before {
            content: "¥";
            font-size: 0.9em;
            margin-right: 2px;
        }

        .order-actions {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
            padding-top: 20px;
            border-top: 1px solid var(--border-color);
        }

        .order-action-btn {
            padding: 8px 20px;
            border-radius: 20px;
            font-weight: 500;
            font-size: 0.9rem;
            border: none;
            transition: var(--transition);
            display: inline-flex;
            align-items: center;
        }

        .order-action-btn i {
            margin-right: 8px;
        }

        .btn-pay {
            background: var(--primary-color);
            color: white;
        }

        .btn-pay:hover {
            background: var(--primary-light);
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(255, 68, 0, 0.2);
        }

        .btn-receive {
            background: #4caf50;
            color: white;
        }

        .btn-receive:hover {
            background: #388e3c;
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(76, 175, 80, 0.2);
        }

        .btn-outline-secondary {
            border: 1px solid var(--border-color);
            color: var(--text-light);
            background: transparent;
        }

        .btn-outline-secondary:hover {
            border-color: var(--primary-color);
            color: var(--primary-color);
            background: rgba(255, 68, 0, 0.05);
        }

        .logistics-info {
            background: #f0f7ff;
            border-radius: var(--radius);
            padding: 20px;
            margin-top: 20px;
            border-left: 4px solid #4facfe;
        }

        .logistics-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 10px;
        }

        .logistics-title {
            font-weight: 600;
            color: var(--text-dark);
            display: flex;
            align-items: center;
        }

        .logistics-title i {
            color: #4facfe;
            margin-right: 10px;
        }

        .logistics-status {
            padding: 4px 12px;
            border-radius: 20px;
            font-size: 0.8rem;
            font-weight: 500;
            background: #e3f2fd;
            color: #1976d2;
        }

        .logistics-details {
            color: var(--text-light);
            font-size: 0.9rem;
        }

        .evaluation-form {
            background: #fff8f6;
            border-radius: var(--radius);
            padding: 25px;
            margin-top: 20px;
            border: 1px solid #ffebee;
        }

        .evaluation-form .form-control {
            border-radius: 8px;
            padding: 12px;
            border-color: var(--border-color);
        }

        .evaluation-form .form-control:focus {
            border-color: var(--primary-color);
            box-shadow: 0 0 0 0.25rem rgba(255, 68, 0, 0.15);
        }

        .star-rating {
            display: flex;
            align-items: center;
            gap: 5px;
        }

        .star-rating i {
            color: #ffc107;
            font-size: 1.3rem;
            cursor: pointer;
            transition: var(--transition);
        }

        .star-rating i:hover {
            transform: scale(1.2);
        }

        .empty-state {
            text-align: center;
            padding: 60px 20px;
            color: var(--text-lighter);
        }

        .empty-state i {
            font-size: 4rem;
            margin-bottom: 20px;
            opacity: 0.5;
        }

        .empty-state h5 {
            margin-bottom: 15px;
            color: var(--text-light);
        }

        .btn-start-shopping {
            background: linear-gradient(135deg, var(--primary-color), var(--primary-light));
            color: white;
            border: none;
            padding: 12px 30px;
            border-radius: 25px;
            font-weight: 600;
            transition: var(--transition);
            display: inline-flex;
            align-items: center;
            text-decoration: none;
        }

        .btn-start-shopping:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(255, 68, 0, 0.25);
            color: white;
        }

        .btn-start-shopping i {
            margin-right: 10px;
        }

        @media (max-width: 768px) {
            .user-stats {
                flex-direction: column;
                gap: 15px;
            }

            .quick-actions {
                grid-template-columns: repeat(2, 1fr);
            }

            .order-header {
                flex-direction: column;
                align-items: flex-start;
                gap: 10px;
            }

            .order-details {
                grid-template-columns: 1fr;
            }

            .order-actions {
                flex-direction: column;
            }

            .order-action-btn {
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
            <span class="navbar-text me-3 fw-bold">
                <i class="fas fa-user-circle me-1"></i><%= currentUser.getUsername() %>
            </span>
            <a href="index.jsp" class="btn btn-outline-secondary me-2">
                <i class="fas fa-home me-1"></i>返回首页
            </a>
            <a href="cart" class="btn btn-primary me-2">
                <i class="fas fa-shopping-cart me-1"></i>购物车
            </a>
            <form method="post" action="auth" class="d-inline">
                <input type="hidden" name="action" value="logout">
                <button type="submit" class="btn btn-outline-danger">
                    <i class="fas fa-sign-out-alt"></i>
                </button>
            </form>
        </div>
    </div>
</nav>

<div class="container user-center-container">
    <div class="row">
        <!-- 左侧用户信息 -->
        <div class="col-lg-4">
            <div class="user-profile-sidebar">
                <div class="user-avatar">
                    <i class="fas fa-user"></i>
                </div>
                <div class="user-info">
                    <h3 class="user-name"><%= currentUser.getUsername() %></h3>
                    <div class="user-role">普通会员</div>
                    <div class="user-stats">
                        <div class="stat-item">
                            <div class="stat-value">
                                <c:set var="orderCount" value="${allOrders != null ? allOrders.size() : 0}"/>
                                ${orderCount}
                            </div>
                            <div class="stat-label">全部订单</div>
                        </div>
                        <div class="stat-item">
                            <div class="stat-value">
                                <c:set var="waitPayCount" value="0"/>
                                <c:forEach var="order" items="${allOrders}">
                                    <c:if test="${order.status == 'WAIT_PAY'}">
                                        <c:set var="waitPayCount" value="${waitPayCount + 1}"/>
                                    </c:if>
                                </c:forEach>
                                ${waitPayCount}
                            </div>
                            <div class="stat-label">待付款</div>
                        </div>
                        <div class="stat-item">
                            <div class="stat-value">
                                <c:set var="waitReceiveCount" value="0"/>
                                <c:forEach var="order" items="${allOrders}">
                                    <c:if test="${order.status == 'SHIPPED'}">
                                        <c:set var="waitReceiveCount" value="${waitReceiveCount + 1}"/>
                                    </c:if>
                                </c:forEach>
                                ${waitReceiveCount}
                            </div>
                            <div class="stat-label">待收货</div>
                        </div>
                    </div>
                </div>
            </div>

            <div class="user-quick-actions">
                <h5 class="section-title">
                    <i class="fas fa-bolt"></i>快捷操作
                </h5>
                <div class="quick-actions">
                    <a href="cart" class="action-item">
                        <div class="action-icon">
                            <i class="fas fa-shopping-cart"></i>
                        </div>
                        <div class="action-label">购物车</div>
                    </a>
                    <a href="product" class="action-item">
                        <div class="action-icon">
                            <i class="fas fa-store"></i>
                        </div>
                        <div class="action-label">继续购物</div>
                    </a>
                    <a href="#" class="action-item">
                        <div class="action-icon">
                            <i class="fas fa-heart"></i>
                        </div>
                        <div class="action-label">我的收藏</div>
                    </a>
                    <a href="#" class="action-item">
                        <div class="action-icon">
                            <i class="fas fa-ticket-alt"></i>
                        </div>
                        <div class="action-label">优惠券</div>
                    </a>
                    <a href="#" class="action-item">
                        <div class="action-icon">
                            <i class="fas fa-map-marker-alt"></i>
                        </div>
                        <div class="action-label">收货地址</div>
                    </a>
                    <a href="#" class="action-item">
                        <div class="action-icon">
                            <i class="fas fa-cog"></i>
                        </div>
                        <div class="action-label">账户设置</div>
                    </a>
                </div>
            </div>
        </div>

        <!-- 右侧订单管理 -->
        <div class="col-lg-8">
            <div class="order-section">
                <h5 class="section-title">
                    <i class="fas fa-clipboard-list"></i>我的订单
                </h5>

                <div class="order-tabs">
                    <a href="user-center" class="order-tab ${empty statusFilter ? 'active' : ''}">
                        全部订单
                        <c:set var="allCount" value="${allOrders != null ? allOrders.size() : 0}"/>
                        <c:if test="${allCount > 0}">
                            <span class="badge bg-primary">${allCount}</span>
                        </c:if>
                    </a>
                    <a href="user-center?status=WAIT_PAY" class="order-tab ${statusFilter == 'WAIT_PAY' ? 'active' : ''}">
                        待付款
                        <c:set var="waitPayCount" value="0"/>
                        <c:forEach var="order" items="${allOrders}">
                            <c:if test="${order.status == 'WAIT_PAY'}">
                                <c:set var="waitPayCount" value="${waitPayCount + 1}"/>
                            </c:if>
                        </c:forEach>
                        <c:if test="${waitPayCount > 0}">
                            <span class="badge bg-danger">${waitPayCount}</span>
                        </c:if>
                    </a>
                    <a href="user-center?status=PAID" class="order-tab ${statusFilter == 'PAID' ? 'active' : ''}">
                        待发货
                        <c:set var="waitShipCount" value="0"/>
                        <c:forEach var="order" items="${allOrders}">
                            <c:if test="${order.status == 'PAID'}">
                                <c:set var="waitShipCount" value="${waitShipCount + 1}"/>
                            </c:if>
                        </c:forEach>
                        <c:if test="${waitShipCount > 0}">
                            <span class="badge bg-warning">${waitShipCount}</span>
                        </c:if>
                    </a>
                    <a href="user-center?status=SHIPPED" class="order-tab ${statusFilter == 'SHIPPED' ? 'active' : ''}">
                        待收货
                        <c:set var="waitReceiveCount" value="0"/>
                        <c:forEach var="order" items="${allOrders}">
                            <c:if test="${order.status == 'SHIPPED'}">
                                <c:set var="waitReceiveCount" value="${waitReceiveCount + 1}"/>
                            </c:if>
                        </c:forEach>
                        <c:if test="${waitReceiveCount > 0}">
                            <span class="badge bg-info">${waitReceiveCount}</span>
                        </c:if>
                    </a>
                    <a href="user-center?status=RECEIVED" class="order-tab ${statusFilter == 'RECEIVED' ? 'active' : ''}">
                        待评价
                        <c:set var="waitCommentCount" value="0"/>
                        <c:forEach var="order" items="${allOrders}">
                            <c:if test="${order.status == 'RECEIVED'}">
                                <c:set var="waitCommentCount" value="${waitCommentCount + 1}"/>
                            </c:if>
                        </c:forEach>
                        <c:if test="${waitCommentCount > 0}">
                            <span class="badge bg-success">${waitCommentCount}</span>
                        </c:if>
                    </a>
                    <a href="user-center?status=COMMENTED" class="order-tab ${statusFilter == 'COMMENTED' ? 'active' : ''}">
                        已评价
                        <c:set var="commentedCount" value="0"/>
                        <c:forEach var="order" items="${allOrders}">
                            <c:if test="${order.status == 'COMMENTED'}">
                                <c:set var="commentedCount" value="${commentedCount + 1}"/>
                            </c:if>
                        </c:forEach>
                        <c:if test="${commentedCount > 0}">
                            <span class="badge bg-success">${commentedCount}</span>
                        </c:if>
                    </a>
                </div>

                <c:if test="${empty orders}">
                    <c:if test="${empty statusFilter}">
                        <div class="empty-state">
                            <i class="fas fa-shopping-bag"></i>
                            <h5>暂无订单</h5>
                            <p class="mb-4">您还没有下过订单，快去挑选心仪的商品吧</p>
                            <a href="index.jsp" class="btn-start-shopping">
                                <i class="fas fa-shopping-bag me-2"></i>去购物
                            </a>
                        </div>
                    </c:if>
                    <c:if test="${not empty statusFilter}">
                        <div class="empty-state">
                            <i class="fas fa-inbox"></i>
                            <h5>暂无${statusFilter == 'WAIT_PAY' ? '待付款' : statusFilter == 'PAID' ? '待发货' : statusFilter == 'SHIPPED' ? '待收货' : statusFilter == 'RECEIVED' ? '待评价' : statusFilter == 'COMMENTED' ? '已评价' : ''}订单</h5>
                        </div>
                    </c:if>
                </c:if>

                <c:forEach var="order" items="${orders}">
                    <div class="order-card">
                        <div class="order-header">
                            <div class="order-number">
                                订单号：${order.orderNo}
                                <c:if test="${order.createTime != null}">
                                    <small class="text-muted ms-3">
                                        <fmt:formatDate value="${order.createTime}" pattern="yyyy-MM-dd HH:mm"/>
                                    </small>
                                </c:if>
                            </div>
                            <c:choose>
                                <c:when test="${order.status == 'WAIT_PAY'}">
                                    <span class="order-status status-wait-pay">待付款</span>
                                </c:when>
                                <c:when test="${order.status == 'PAID'}">
                                    <span class="order-status status-paid">已付款</span>
                                </c:when>
                                <c:when test="${order.status == 'SHIPPED'}">
                                    <span class="order-status status-shipped">已发货</span>
                                </c:when>
                                <c:when test="${order.status == 'RECEIVED'}">
                                    <span class="order-status status-received">已收货</span>
                                </c:when>
                                <c:when test="${order.status == 'COMMENTED'}">
                                    <span class="order-status status-commented">已评价</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="order-status">${order.status}</span>
                                </c:otherwise>
                            </c:choose>
                        </div>

                        <div class="order-details">
                            <div class="detail-item">
                                <span class="detail-label">订单金额</span>
                                <span class="detail-value amount">${order.totalAmount}</span>
                            </div>
                            <div class="detail-item">
                                <span class="detail-label">支付方式</span>
                                <span class="detail-value">${order.payType}</span>
                            </div>
                            <div class="detail-item">
                                <span class="detail-label">收货地址</span>
                                <span class="detail-value">${order.address}</span>
                            </div>
                        </div>

                        <!-- 物流信息 -->
                        <c:if test="${not empty logisticsMap[order.id]}">
                            <div class="logistics-info">
                                <div class="logistics-header">
                                    <div class="logistics-title">
                                        <i class="fas fa-truck"></i>物流信息
                                    </div>
                                </div>
                                <div class="logistics-details">
                                        ${logisticsMap[order.id].company} - ${logisticsMap[order.id].trackingNo}
                                    <c:if test="${logisticsMap[order.id].updateTime != null}">
                                        <small class="text-muted ms-2">
                                            <fmt:formatDate value="${logisticsMap[order.id].updateTime}" pattern="MM-dd HH:mm"/>
                                        </small>
                                    </c:if>
                                </div>
                            </div>
                        </c:if>

                        <!-- 评价表单 -->
                        <c:if test="${order.status == 'RECEIVED' || order.status == 'COMMENTED'}">
                            <c:set var="orderEvalMap" value="${evaluationMap[order.orderNo]}"/>
                            <c:forEach var="item" items="${orderItemsMap[order.id]}">
                                <c:set var="itemEvaluation" value="${orderEvalMap != null ? orderEvalMap[item.productId] : null}"/>
                                <div class="evaluation-form">
                                    <div class="d-flex justify-content-between align-items-center">
                                        <div>
                                            <i class="fas fa-star text-warning me-2"></i>
                                            <span class="fw-bold">${item.productName}</span>
                                        </div>
                                        <c:choose>
                                            <c:when test="${not empty itemEvaluation}">
                                                <a href="evaluation?action=view&orderNo=${order.orderNo}&productId=${item.productId}" class="btn btn-sm btn-outline-primary">
                                                    <i class="fas fa-eye me-1"></i>查看评价
                                                </a>
                                            </c:when>
                                            <c:otherwise>
                                                <a href="evaluation?orderNo=${order.orderNo}" class="btn btn-sm btn-outline-primary">
                                                    <i class="fas fa-pen me-1"></i>去评价
                                                </a>
                                            </c:otherwise>
                                        </c:choose>
                                    </div>
                                </div>
                            </c:forEach>
                        </c:if>

                        <div class="order-actions">
                            <c:if test="${order.status == 'WAIT_PAY'}">
                                <form method="post" action="order" class="d-inline">
                                    <input type="hidden" name="action" value="pay">
                                    <input type="hidden" name="orderNo" value="${order.orderNo}">
                                    <button type="submit" class="order-action-btn btn-pay">
                                        <i class="fas fa-credit-card"></i>立即支付
                                    </button>
                                </form>
                            </c:if>
                            <c:if test="${order.status == 'SHIPPED'}">
                                <form method="post" action="order" class="d-inline">
                                    <input type="hidden" name="action" value="receive">
                                    <input type="hidden" name="orderNo" value="${order.orderNo}">
                                    <button type="submit" class="order-action-btn btn-receive">
                                        <i class="fas fa-check-circle"></i>确认收货
                                    </button>
                                </form>
                            </c:if>
                            <a href="#" class="order-action-btn btn-outline-secondary">
                                <i class="fas fa-eye"></i>查看详情
                            </a>
                            <a href="#" class="order-action-btn btn-outline-secondary">
                                <i class="fas fa-redo"></i>再次购买
                            </a>
                        </div>
                    </div>
                </c:forEach>
            </div>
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
    // 选项卡切换功能（已通过链接实现，这里保留以防需要）

    // 星星评分功能
    document.querySelectorAll('.star-rating i').forEach(star => {
        star.addEventListener('click', function() {
            const rating = this.getAttribute('data-rating');
            const stars = this.parentElement.querySelectorAll('i');

            stars.forEach((s, index) => {
                if (index < rating) {
                    s.classList.remove('far');
                    s.classList.add('fas');
                } else {
                    s.classList.remove('fas');
                    s.classList.add('far');
                }
            });

            // 更新隐藏的表单字段
            const form = this.closest('form');
            if (form) {
                const starsInput = form.querySelector('input[name="stars"]');
                if (starsInput) {
                    starsInput.value = rating;
                }
            }
        });
    });
</script>
</body>
</html>
