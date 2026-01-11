<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn" uri="http://java.sun.com/jsp/jstl/functions" %>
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
    <title>个人中心 - 哇塞淘宝大卖场</title>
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

        html, body {
            height: 100%;
            margin: 0;
        }

        body {
            background-color: #f8f8f8;
            color: var(--text-dark);
            font-family: 'Segoe UI', 'Microsoft YaHei', sans-serif;
            display: flex;
            flex-direction: column;
            min-height: 100vh;
        }

        .content-wrapper {
            flex: 1 0 auto;
            padding-bottom: 20px;
        }

        footer {
            flex-shrink: 0;
            width: 100%;
            background-color: #343a40;
            color: white;
            margin-top: auto;
        }

        .sticky-footer {
            position: sticky;
            bottom: 0;
            left: 0;
            right: 0;
            z-index: 100;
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
            cursor: pointer;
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

        /* 收货地址管理样式 */
        .address-section {
            background: var(--white);
            border-radius: var(--radius);
            box-shadow: var(--shadow-light);
            padding: 30px;
            margin-bottom: 30px;
        }

        .address-card {
            border: 2px solid var(--border-color);
            border-radius: var(--radius);
            padding: 20px;
            margin-bottom: 15px;
            transition: var(--transition);
            position: relative;
        }

        .address-card:hover {
            border-color: var(--primary-color);
            transform: translateY(-2px);
            box-shadow: var(--shadow);
        }

        .address-card.active {
            border-color: var(--primary-color);
            background: rgba(255, 68, 0, 0.05);
        }

        .address-card .default-badge {
            position: absolute;
            top: 15px;
            right: 15px;
            background: var(--primary-color);
            color: white;
            padding: 4px 12px;
            border-radius: 12px;
            font-size: 0.8rem;
            font-weight: 500;
        }

        .address-info {
            padding-right: 100px;
        }

        .address-info .recipient {
            font-weight: 600;
            color: var(--text-dark);
            margin-bottom: 5px;
            font-size: 1.1rem;
        }

        .address-info .phone {
            color: var(--text-light);
            margin-bottom: 8px;
            font-size: 0.95rem;
        }

        .address-info .address {
            color: var(--text-light);
            line-height: 1.5;
            margin-bottom: 10px;
        }

        .address-actions {
            display: flex;
            gap: 10px;
            margin-top: 10px;
        }

        .btn-address {
            padding: 6px 15px;
            border-radius: 20px;
            font-size: 0.85rem;
            font-weight: 500;
            border: 1px solid transparent;
            transition: var(--transition);
            cursor: pointer;
        }

        .btn-edit {
            background: var(--white);
            border-color: var(--border-color);
            color: var(--text-light);
        }

        .btn-edit:hover {
            border-color: var(--primary-color);
            color: var(--primary-color);
            background: rgba(255, 68, 0, 0.05);
        }

        .btn-delete {
            background: var(--white);
            border-color: var(--border-color);
            color: #dc3545;
        }

        .btn-delete:hover {
            background: #dc3545;
            color: white;
            border-color: #dc3545;
        }

        .btn-add-address {
            width: 100%;
            padding: 15px;
            background: #f9f9f9;
            border: 2px dashed var(--border-color);
            border-radius: var(--radius);
            color: var(--text-light);
            font-weight: 500;
            transition: var(--transition);
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            cursor: pointer;
        }

        .btn-add-address:hover {
            background: var(--primary-color);
            color: white;
            border-color: var(--primary-color);
        }

        .btn-add-address i {
            font-size: 1.2rem;
        }

        /* 账户管理样式 */
        .account-section {
            background: var(--white);
            border-radius: var(--radius);
            box-shadow: var(--shadow-light);
            padding: 30px;
            margin-bottom: 30px;
        }

        .account-form {
            max-width: 500px;
            margin: 0 auto;
        }

        .form-group {
            margin-bottom: 25px;
        }

        .form-label {
            font-weight: 500;
            color: var(--text-dark);
            margin-bottom: 8px;
            display: flex;
            align-items: center;
        }

        .form-label i {
            color: var(--primary-color);
            margin-right: 8px;
        }

        .form-control {
            border: 2px solid var(--border-color);
            border-radius: 8px;
            padding: 12px 16px;
            font-size: 1rem;
            transition: var(--transition);
        }

        .form-control:focus {
            border-color: var(--primary-color);
            box-shadow: 0 0 0 0.25rem rgba(255, 68, 0, 0.15);
        }

        .password-toggle {
            position: absolute;
            right: 12px;
            top: 50%;
            transform: translateY(-50%);
            background: none;
            border: none;
            color: var(--text-light);
            cursor: pointer;
            padding: 0;
            font-size: 1.2rem;
        }

        .password-toggle:hover {
            color: var(--primary-color);
        }

        .btn-save {
            background: var(--primary-color);
            color: white;
            border: none;
            padding: 12px 30px;
            border-radius: 25px;
            font-weight: 600;
            transition: var(--transition);
            display: inline-flex;
            align-items: center;
            gap: 8px;
        }

        .btn-save:hover {
            background: var(--primary-light);
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(255, 68, 0, 0.2);
        }

        /* 模态框样式 */
        .modal-header {
            border-bottom: 2px solid var(--primary-color);
        }

        .modal-title {
            color: var(--text-dark);
            font-weight: 600;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .modal-title i {
            color: var(--primary-color);
        }

        .btn-primary {
            background: var(--primary-color);
            border-color: var(--primary-color);
        }

        .btn-primary:hover {
            background: var(--primary-light);
            border-color: var(--primary-light);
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

        .message {
            padding: 15px;
            border-radius: var(--radius);
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .message.success {
            background: #e8f5e9;
            color: #2e7d32;
            border-left: 4px solid #4caf50;
        }

        .message.error {
            background: #fde8e8;
            color: #c62828;
            border-left: 4px solid #f44336;
        }

        .message i {
            font-size: 1.2rem;
        }

        /* 订单管理样式（保留原样式） */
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

                /* 订单项列表样式 */
                .order-items {
            margin-top: 20px;
            margin-bottom: 20px;
            border-top: 1px solid var(--border-color);
            padding-top: 20px;
        }

        .order-items-title {
            font-weight: 600;
            color: var(--text-dark);
            margin-bottom: 15px;
            display: flex;
            align-items: center;
        }

        .order-items-title i {
            color: var(--primary-color);
            margin-right: 8px;
        }

        .order-item-row {
            display: flex;
            align-items: center;
            padding: 15px;
            border: 1px solid var(--border-color);
            border-radius: var(--radius);
            margin-bottom: 15px;
            background: #fafafa;
            transition: var(--transition);
        }

        .order-item-row:hover {
            background: var(--white);
            box-shadow: var(--shadow-light);
        }

        .order-item-image {
            width: 60px;
            height: 60px;
            object-fit: cover;
            border-radius: var(--radius);
            background: #f0f0f0;
            margin-right: 15px;
        }

        .order-item-info {
            flex: 1;
            min-width: 0;
        }

        .order-item-name {
            font-weight: 500;
            color: var(--text-dark);
            margin-bottom: 5px;
            word-break: break-word;
        }

        .order-item-meta {
            color: var(--text-light);
            font-size: 0.85rem;
        }

        .order-item-price {
            color: var(--primary-color);
            font-weight: 600;
            min-width: 80px;
            text-align: right;
            margin-right: 15px;
        }

        .order-item-price:before {
            content: "¥";
            font-size: 0.9em;
            margin-right: 2px;
        }

        .order-item-quantity {
            color: var(--text-light);
            min-width: 60px;
            text-align: center;
            margin-right: 15px;
        }

        .order-item-actions {
            display: flex;
            gap: 10px;
        }

        .order-item-action-btn {
            padding: 6px 15px;
            border-radius: 20px;
            font-weight: 500;
            font-size: 0.85rem;
            border: none;
            transition: var(--transition);
            display: inline-flex;
            align-items: center;
            text-decoration: none;
            white-space: nowrap;
        }

        .order-item-action-btn i {
            margin-right: 5px;
        }

        .btn-evaluate {
            background: var(--primary-color);
            color: white;
        }

        .btn-evaluate:hover {
            background: var(--primary-light);
            color: white;
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(255, 68, 0, 0.2);
        }

        .btn-view-evaluation {
            background: #2196F3;
            color: white;
        }

        .btn-view-evaluation:hover {
            background: #1976D2;
            color: white;
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(33, 150, 243, 0.2);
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

        /* 选项卡样式 */
        .tab-content {
            margin-top: 20px;
        }

        .nav-tabs {
            border-bottom: 2px solid var(--border-color);
        }

        .nav-tabs .nav-link {
            color: var(--text-light);
            border: none;
            padding: 12px 25px;
            font-weight: 500;
            transition: var(--transition);
            border-radius: 8px 8px 0 0;
        }

        .nav-tabs .nav-link:hover {
            color: var(--primary-color);
            background: rgba(255, 68, 0, 0.05);
        }

        .nav-tabs .nav-link.active {
            color: white;
            background: var(--primary-color);
            border: none;
            box-shadow: 0 4px 12px rgba(255, 68, 0, 0.2);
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

            .address-info {
                padding-right: 0;
            }

            .address-card .default-badge {
                position: static;
                margin-bottom: 10px;
                display: inline-block;
            }

            .nav-tabs .nav-link {
                padding: 10px 15px;
                font-size: 0.9rem;
            }
        }
    </style>
</head>
<body>
<div class="content-wrapper">
    <nav class="navbar navbar-expand-lg navbar-light bg-white shadow-sm">
        <div class="container">
            <a class="navbar-brand" href="index.jsp">
                <i class="fas fa-shopping-bag me-2"></i>哇塞淘宝大卖场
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
        <!-- 消息提示 -->
        <c:if test="${not empty successMessage}">
            <div class="message success">
                <i class="fas fa-check-circle"></i>
                    ${successMessage}
            </div>
        </c:if>

        <c:if test="${not empty errorMessage}">
            <div class="message error">
                <i class="fas fa-exclamation-circle"></i>
                    ${errorMessage}
            </div>
        </c:if>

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
                    </div>
                </div>
            </div>

            <!-- 右侧主要内容区域 -->
            <div class="col-lg-8">
                <!-- 选项卡导航 -->
                <ul class="nav nav-tabs mb-4" id="userCenterTabs" role="tablist">
                    <li class="nav-item" role="presentation">
                        <button class="nav-link active" id="orders-tab" data-bs-toggle="tab"
                                data-bs-target="#orders" type="button" role="tab" aria-controls="orders" aria-selected="true">
                            <i class="fas fa-clipboard-list me-2"></i>我的订单
                        </button>
                    </li>
<%--                    <li class="nav-item" role="presentation">--%>
<%--                        <button class="nav-link" id="address-tab" data-bs-toggle="tab"--%>
<%--                                data-bs-target="#address" type="button" role="tab" aria-controls="address" aria-selected="false">--%>
<%--                            <i class="fas fa-map-marker-alt me-2"></i>收货地址--%>
<%--                        </button>--%>
<%--                    </li>--%>
                    <li class="nav-item" role="presentation">
                        <button class="nav-link" id="account-tab" data-bs-toggle="tab"
                                data-bs-target="#account" type="button" role="tab" aria-controls="account" aria-selected="false">
                            <i class="fas fa-user-cog me-2"></i>账户设置
                        </button>
                    </li>
                </ul>

                <div class="tab-content" id="userCenterTabContent">
                    <!-- 订单管理选项卡 -->
                    <div class="tab-pane fade show active" id="orders" role="tabpanel" aria-labelledby="orders-tab">
                        <div class="order-section">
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

                                                                        <!-- 订单项列表 -->
                                    <c:set var="items" value="${orderItemsMap[order.id]}"/>
                                    <c:if test="${not empty items}">
                                        <div class="order-items">
                                            <h6 class="order-items-title">
                                                <i class="fas fa-box"></i>订单商品
                                            </h6>
                                            <c:forEach var="item" items="${items}">
                                                <div class="order-item-row">
                                                    <c:set var="product" value="${productMap[item.productId]}"/>
                                                    <c:set var="imageUrl" value="${product != null ? product.mainImage : ''}"/>
                                                    <c:if test="${empty imageUrl or (imageUrl != '' and (fn:contains(imageUrl, 'via.placeholder.com') or fn:contains(imageUrl, '300x300.png')))}">
                                                        <c:set var="imageUrl" value="data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iNjAiIGhlaWdodD0iNjAiIHhtbG5zPSJodHRwOi8vd3d3LnczLm9yZy8yMDAwL3N2ZyI+PHJlY3Qgd2lkdGg9IjYwIiBoZWlnaHQ9IjYwIiBmaWxsPSIjZTllY2VmIi8+PHRleHQgeD0iNTAlIiB5PSI1MCUiIGZvbnQtZmFtaWx5PSJBcmlhbCIgZm9udC1zaXplPSIxMCIgZmlsbD0iIzk5OTk5OSIgdGV4dC1hbmNob3I9Im1pZGRsZSIgZHk9Ii4zZW0iPk5vIEltYWdlPC90ZXh0Pjwvc3ZnPg=="/>
                                                    </c:if>
                                                    <img src="${imageUrl}" class="order-item-image" alt="${item.productName}"
                                                         onerror="this.onerror=null; this.src='data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iNjAiIGhlaWdodD0iNjAiIHhtbG5zPSJodHRwOi8vd3d3LnczLm9yZy8yMDAwL3N2ZyI+PHJlY3Qgd2lkdGg9IjYwIiBoZWlnaHQ9IjYwIiBmaWxsPSIjZTllY2VmIi8+PHRleHQgeD0iNTAlIiB5PSI1MCUiIGZvbnQtZmFtaWx5PSJBcmlhbCIgZm9udC1zaXplPSIxMCIgZmlsbD0iIzk5OTk5OSIgdGV4dC1hbmNob3I9Im1pZGRsZSIgZHk9Ii4zZW0iPk5vIEltYWdlPC90ZXh0Pjwvc3ZnPg==';">
                                                    <div class="order-item-info">
                                                        <div class="order-item-name">${item.productName}</div>
                                                        <div class="order-item-meta">商品ID: ${item.productId}</div>
                                                    </div>
                                                    <div class="order-item-price">${item.productPrice}</div>
                                                    <div class="order-item-quantity">× ${item.quantity}</div>
                                                    <div class="order-item-actions">
                                                        <c:set var="productEvalMap" value="${evaluationMap[order.orderNo]}"/>
                                                        <c:set var="evaluation" value="${productEvalMap != null ? productEvalMap[item.productId] : null}"/>
                                                        <c:choose>
                                                            <c:when test="${evaluation != null}">
                                                                <!-- 已评价，显示查看评价按钮 -->
                                                                <a href="evaluation?action=view&orderNo=${order.orderNo}&productId=${item.productId}" 
                                                                   class="order-item-action-btn btn-view-evaluation">
                                                                    <i class="fas fa-eye"></i>查看评价
                                                                </a>
                                                            </c:when>
                                                            <c:when test="${order.status == 'RECEIVED' or order.status == 'COMMENTED'}">
                                                                <!-- 未评价且订单状态为已收货或已评价，显示去评价按钮 -->
                                                                <a href="evaluation?orderNo=${order.orderNo}" 
                                                                   class="order-item-action-btn btn-evaluate">
                                                                    <i class="fas fa-star"></i>去评价
                                                                </a>
                                                            </c:when>
                                                        </c:choose>
                                                    </div>
                                                </div>
                                            </c:forEach>
                                        </div>
                                    </c:if>

                                    <!-- 订单操作按钮 -->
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
                                        <a href="order?action=detail&orderNo=${order.orderNo}" class="order-action-btn btn-outline-secondary">
                                            <i class="fas fa-eye"></i>查看详情
                                        </a>
                                    </div>
                                </div>
                            </c:forEach>
                        </div>
                    </div>

<%--                    <!-- 收货地址管理选项卡 -->--%>
<%--                    <div class="tab-pane fade" id="address" role="tabpanel" aria-labelledby="address-tab">--%>
<%--                        <div class="address-section">--%>
<%--                            <h5 class="section-title mb-4">--%>
<%--                                <i class="fas fa-map-marker-alt"></i>收货地址管理--%>
<%--                            </h5>--%>

<%--                            <!-- 地址列表 -->--%>
<%--                            <c:if test="${empty addresses}">--%>
<%--                                <div class="empty-state">--%>
<%--                                    <i class="fas fa-map-marker-alt"></i>--%>
<%--                                    <h5>暂无收货地址</h5>--%>
<%--                                    <p class="mb-4">请添加您的收货地址，方便购物时配送</p>--%>
<%--                                </div>--%>
<%--                            </c:if>--%>

<%--                            <c:forEach var="address" items="${addresses}">--%>
<%--                                <div class="address-card ${address.isDefault ? 'active' : ''}">--%>
<%--                                    <c:if test="${address.isDefault}">--%>
<%--                                        <span class="default-badge">默认地址</span>--%>
<%--                                    </c:if>--%>
<%--                                    <div class="address-info">--%>
<%--                                        <div class="recipient">--%>
<%--                                                ${address.recipient}--%>
<%--                                            <span class="text-muted ms-2">${address.phone}</span>--%>
<%--                                        </div>--%>
<%--                                        <div class="address">--%>
<%--                                                ${address.province} ${address.city} ${address.district} ${address.detailAddress}--%>
<%--                                        </div>--%>
<%--                                        <div class="address-actions">--%>
<%--                                            <button class="btn-address btn-edit" onclick="editAddress(${address.id})">--%>
<%--                                                <i class="fas fa-edit me-1"></i>编辑--%>
<%--                                            </button>--%>
<%--                                            <button class="btn-address btn-delete" onclick="deleteAddress(${address.id})">--%>
<%--                                                <i class="fas fa-trash me-1"></i>删除--%>
<%--                                            </button>--%>
<%--                                            <c:if test="${!address.isDefault}">--%>
<%--                                                <button class="btn-address" onclick="setDefaultAddress(${address.id})">--%>
<%--                                                    <i class="fas fa-star me-1"></i>设为默认--%>
<%--                                                </button>--%>
<%--                                            </c:if>--%>
<%--                                        </div>--%>
<%--                                    </div>--%>
<%--                                </div>--%>
<%--                            </c:forEach>--%>

<%--                            <!-- 添加新地址按钮 -->--%>
<%--                            <button class="btn-add-address" data-bs-toggle="modal" data-bs-target="#addressModal">--%>
<%--                                <i class="fas fa-plus-circle"></i>添加新地址--%>
<%--                            </button>--%>
<%--                        </div>--%>
<%--                    </div>--%>

                    <!-- 账户管理选项卡 -->
                    <div class="tab-pane fade" id="account" role="tabpanel" aria-labelledby="account-tab">
                        <div class="account-section">
                            <h5 class="section-title mb-4">
                                <i class="fas fa-user-cog"></i>账户设置
                            </h5>

                            <form method="post" action="user" id="changePasswordForm" class="account-form">
                                <input type="hidden" name="action" value="changePassword">

                                <div class="form-group">
                                    <label class="form-label">
                                        <i class="fas fa-lock"></i>当前密码
                                    </label>
                                    <div style="position: relative;">
                                        <input type="password"
                                               name="currentPassword"
                                               id="currentPassword"
                                               class="form-control"
                                               placeholder="请输入当前密码"
                                               required>
                                        <button type="button" class="password-toggle" onclick="togglePassword('currentPassword')">
                                            <i class="fas fa-eye"></i>
                                        </button>
                                    </div>
                                </div>

                                <div class="form-group">
                                    <label class="form-label">
                                        <i class="fas fa-lock"></i>新密码
                                    </label>
                                    <div style="position: relative;">
                                        <input type="password"
                                               name="newPassword"
                                               id="newPassword"
                                               class="form-control"
                                               placeholder="请输入新密码"
                                               required>
                                        <button type="button" class="password-toggle" onclick="togglePassword('newPassword')">
                                            <i class="fas fa-eye"></i>
                                        </button>
                                    </div>
                                    <small class="form-text text-muted">密码长度至少6位，建议包含字母、数字和特殊字符</small>
                                </div>

                                <div class="form-group">
                                    <label class="form-label">
                                        <i class="fas fa-lock"></i>确认新密码
                                    </label>
                                    <div style="position: relative;">
                                        <input type="password"
                                               name="confirmPassword"
                                               id="confirmPassword"
                                               class="form-control"
                                               placeholder="请再次输入新密码"
                                               required>
                                        <button type="button" class="password-toggle" onclick="togglePassword('confirmPassword')">
                                            <i class="fas fa-eye"></i>
                                        </button>
                                    </div>
                                    <small class="form-text text-muted" id="passwordMatchText"></small>
                                </div>

                                <div class="text-end">
                                    <button type="submit" class="btn btn-save">
                                        <i class="fas fa-save me-1"></i>修改密码
                                    </button>
                                </div>
                            </form>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- 地址编辑模态框 -->
<div class="modal fade" id="addressModal" tabindex="-1" aria-labelledby="addressModalLabel" aria-hidden="true">
    <div class="modal-dialog modal-lg">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="addressModalLabel">
                    <i class="fas fa-map-marker-alt"></i>
                    <span id="modalTitle">添加收货地址</span>
                </h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <form method="post" action="address" id="addressForm">
                <input type="hidden" name="action" value="save">
                <input type="hidden" name="addressId" id="addressId" value="">

                <div class="modal-body">
                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label class="form-label">收货人</label>
                            <input type="text" name="recipient" id="recipient" class="form-control" placeholder="请输入收货人姓名" required>
                        </div>
                        <div class="col-md-6 mb-3">
                            <label class="form-label">手机号码</label>
                            <input type="tel" name="phone" id="phone" class="form-control" placeholder="请输入手机号码" required pattern="[0-9]{11}">
                        </div>
                    </div>

                    <div class="row">
                        <div class="col-md-4 mb-3">
                            <label class="form-label">省份</label>
                            <input type="text" name="province" id="province" class="form-control" placeholder="省/直辖市" required>
                        </div>
                        <div class="col-md-4 mb-3">
                            <label class="form-label">城市</label>
                            <input type="text" name="city" id="city" class="form-control" placeholder="城市" required>
                        </div>
                        <div class="col-md-4 mb-3">
                            <label class="form-label">区/县</label>
                            <input type="text" name="district" id="district" class="form-control" placeholder="区/县" required>
                        </div>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">详细地址</label>
                        <textarea name="detailAddress" id="detailAddress" class="form-control"
                                  placeholder="街道、小区、门牌号等详细信息" rows="3" required></textarea>
                    </div>

                    <div class="mb-3">
                        <label class="form-label">邮政编码</label>
                        <input type="text" name="postalCode" id="postalCode" class="form-control" placeholder="邮政编码（可选）">
                    </div>

                    <div class="form-check mb-3">
                        <input type="checkbox" name="isDefault" id="isDefault" class="form-check-input">
                        <label class="form-check-label" for="isDefault">设为默认收货地址</label>
                    </div>
                </div>

                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">取消</button>
                    <button type="submit" class="btn btn-primary">保存地址</button>
                </div>
            </form>
        </div>
    </div>
</div>

<footer class="bg-dark text-white py-4">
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

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

<script>
    // 切换选项卡函数
    function switchToTab(tabName) {
        const tabButton = document.getElementById(`${tabName}-tab`);
        console.log('切换选项卡:', tabName, '按钮:', tabButton);

        if (tabButton) {
            // 移除所有选项卡的active类
            document.querySelectorAll('.nav-tabs .nav-link').forEach(tab => {
                tab.classList.remove('active');
                tab.setAttribute('aria-selected', 'false');
            });

            // 隐藏所有选项卡内容
            document.querySelectorAll('.tab-pane').forEach(pane => {
                pane.classList.remove('show', 'active');
            });

            // 激活选中的选项卡
            tabButton.classList.add('active');
            tabButton.setAttribute('aria-selected', 'true');

            // 显示对应的选项卡内容
            const tabContent = document.getElementById(tabName);
            if (tabContent) {
                tabContent.classList.add('show', 'active');
            }

            // 触发Bootstrap的tab事件
            const tabInstance = new bootstrap.Tab(tabButton);
            tabInstance.show();

            return true;
        }
        return false;
    }

    // 密码显示/隐藏切换
    function togglePassword(inputId) {
        const input = document.getElementById(inputId);
        const button = input.nextElementSibling;
        const type = input.getAttribute('type') === 'password' ? 'text' : 'password';
        input.setAttribute('type', type);
        button.innerHTML = type === 'password' ? '<i class="fas fa-eye"></i>' : '<i class="fas fa-eye-slash"></i>';
    }

    // 密码匹配验证
    const newPasswordInput = document.getElementById('newPassword');
    const confirmPasswordInput = document.getElementById('confirmPassword');
    const passwordMatchText = document.getElementById('passwordMatchText');

    if (confirmPasswordInput) {
        confirmPasswordInput.addEventListener('input', function() {
            const newPassword = newPasswordInput.value;
            const confirmPassword = this.value;

            if (confirmPassword === '') {
                passwordMatchText.textContent = '';
                return;
            }

            if (newPassword === confirmPassword) {
                passwordMatchText.textContent = '密码匹配 ✓';
                passwordMatchText.style.color = '#4CAF50';
            } else {
                passwordMatchText.textContent = '密码不匹配 ✗';
                passwordMatchText.style.color = '#f44336';
            }
        });
    }

    // 表单提交验证
    const changePasswordForm = document.getElementById('changePasswordForm');
    if (changePasswordForm) {
        changePasswordForm.addEventListener('submit', function(e) {
            const newPassword = newPasswordInput.value;
            const confirmPassword = confirmPasswordInput.value;

            if (newPassword !== confirmPassword) {
                e.preventDefault();
                alert('两次输入的密码不一致，请重新输入');
                confirmPasswordInput.focus();
                return false;
            }

            if (newPassword.length < 6) {
                e.preventDefault();
                alert('密码长度不能少于6位');
                newPasswordInput.focus();
                return false;
            }

            // 显示提交确认
            if (!confirm('确定要修改密码吗？')) {
                e.preventDefault();
                return false;
            }
        });
    }

    // 地址管理相关函数
    function editAddress(addressId) {
        const modalTitle = document.getElementById('modalTitle');
        const addressIdInput = document.getElementById('addressId');

        modalTitle.textContent = '编辑收货地址';
        addressIdInput.value = addressId;

        // 模拟加载地址数据
        document.getElementById('recipient').value = '张三';
        document.getElementById('phone').value = '13800138000';
        document.getElementById('province').value = '广东省';
        document.getElementById('city').value = '广州市';
        document.getElementById('district').value = '天河区';
        document.getElementById('detailAddress').value = '天河路123号';
        document.getElementById('postalCode').value = '510000';
        document.getElementById('isDefault').checked = false;

        const modal = new bootstrap.Modal(document.getElementById('addressModal'));
        modal.show();
    }

    function deleteAddress(addressId) {
        if (confirm('确定要删除这个收货地址吗？')) {
            alert('地址删除功能需要后端支持');
        }
    }

    function setDefaultAddress(addressId) {
        if (confirm('确定要设为默认收货地址吗？')) {
            alert('设置默认地址功能需要后端支持');
        }
    }

    // 初始化地址表单（添加新地址）
    document.getElementById('addressModal').addEventListener('show.bs.modal', function(event) {
        if (!event.relatedTarget || !event.relatedTarget.classList.contains('btn-add-address')) {
            return;
        }

        const modalTitle = document.getElementById('modalTitle');
        const addressIdInput = document.getElementById('addressId');

        modalTitle.textContent = '添加收货地址';
        addressIdInput.value = '';
        document.getElementById('addressForm').reset();
        document.getElementById('isDefault').checked = false;
    });

    // 地址表单提交验证
    document.getElementById('addressForm').addEventListener('submit', function(e) {
        const phone = document.getElementById('phone').value;
        const phoneRegex = /^[0-9]{11}$/;

        if (!phoneRegex.test(phone)) {
            e.preventDefault();
            alert('请输入正确的11位手机号码');
            return false;
        }
    });

    // 页面加载完成后绑定快捷操作点击事件
    document.addEventListener('DOMContentLoaded', function() {
        // 页面加载后根据URL参数激活对应选项卡
        const urlParams = new URLSearchParams(window.location.search);
        const tab = urlParams.get('tab');

        if (tab && ['address', 'account'].includes(tab)) {
            // 延迟执行，确保Bootstrap已完全加载
            setTimeout(() => {
                switchToTab(tab);
            }, 100);
        }

        // 清除消息提示
        setTimeout(() => {
            const messages = document.querySelectorAll('.message');
            messages.forEach(message => {
                message.style.display = 'none';
            });
        }, 5000);

        // 调整footer位置
        function adjustFooter() {
            const windowHeight = window.innerHeight;
            const bodyHeight = document.body.offsetHeight;

            if (bodyHeight < windowHeight) {
                document.querySelector('footer').classList.add('sticky-footer');
            } else {
                document.querySelector('footer').classList.remove('sticky-footer');
            }
        }

        adjustFooter();
        window.addEventListener('resize', adjustFooter);
    });
</script>
</body>
</html>