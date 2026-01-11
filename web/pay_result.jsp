<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.taobao.model.Order" %>
<%
    Order order = (Order) request.getAttribute("order");
    String payResult = (String) request.getAttribute("payResult");
%>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>支付结果 - 哇塞淘宝大卖场</title>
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
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            font-family: 'Segoe UI', 'Microsoft YaHei', sans-serif;
            padding: 20px;
        }

        .result-container {
            background: var(--white);
            border-radius: 20px;
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.1);
            padding: 50px 40px;
            max-width: 600px;
            width: 100%;
            text-align: center;
            position: relative;
            overflow: hidden;
        }

        .result-container:before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 6px;
            background: linear-gradient(to right, var(--primary-color), var(--primary-light));
        }

        .result-icon {
            width: 100px;
            height: 100px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 30px;
            font-size: 48px;
        }

        .result-icon.success {
            background: rgba(76, 175, 80, 0.1);
            color: #4CAF50;
            border: 3px solid #4CAF50;
        }

        .result-icon.error {
            background: rgba(244, 67, 54, 0.1);
            color: #f44336;
            border: 3px solid #f44336;
        }

        .result-title {
            font-size: 2.2rem;
            font-weight: 700;
            margin-bottom: 15px;
            color: var(--text-dark);
        }

        .result-title.success {
            color: #2e7d32;
        }

        .result-title.error {
            color: #c62828;
        }

        .result-message {
            color: var(--text-light);
            font-size: 1.1rem;
            line-height: 1.6;
            margin-bottom: 30px;
        }

        .order-info {
            background: #f9f9f9;
            border-radius: var(--radius);
            padding: 25px;
            margin: 30px 0;
            text-align: left;
        }

        .info-item {
            display: flex;
            justify-content: space-between;
            margin-bottom: 12px;
            padding-bottom: 12px;
            border-bottom: 1px solid var(--border-color);
        }

        .info-item:last-child {
            border-bottom: none;
            margin-bottom: 0;
            padding-bottom: 0;
        }

        .info-label {
            font-weight: 500;
            color: var(--text-light);
        }

        .info-value {
            font-weight: 600;
            color: var(--text-dark);
        }

        .info-value.amount {
            color: var(--primary-color);
            font-size: 1.2rem;
        }

        .info-value:before {
            content: "¥";
            font-size: 0.9em;
            margin-right: 2px;
        }

        .btn-action {
            background: linear-gradient(135deg, var(--primary-color), var(--primary-light));
            color: white;
            border: none;
            padding: 14px 35px;
            border-radius: 30px;
            font-weight: 600;
            font-size: 1.1rem;
            transition: var(--transition);
            display: inline-flex;
            align-items: center;
            justify-content: center;
            text-decoration: none;
            margin: 10px;
            min-width: 200px;
        }

        .btn-action:hover {
            transform: translateY(-3px);
            box-shadow: 0 10px 25px rgba(255, 68, 0, 0.3);
            color: white;
        }

        .btn-action i {
            margin-right: 10px;
        }

        .btn-secondary {
            background: #6c757d;
            color: white;
            border: none;
            padding: 12px 30px;
            border-radius: 30px;
            font-weight: 500;
            transition: var(--transition);
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            margin: 10px;
        }

        .btn-secondary:hover {
            background: #5a6268;
            color: white;
            transform: translateY(-2px);
        }

        .btn-secondary i {
            margin-right: 8px;
        }

        .action-buttons {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            gap: 15px;
            margin-top: 30px;
        }

        .success-animation {
            animation: bounceIn 0.8s ease;
        }

        @keyframes bounceIn {
            0% {
                opacity: 0;
                transform: scale(0.5);
            }
            70% {
                opacity: 1;
                transform: scale(1.05);
            }
            100% {
                transform: scale(1);
            }
        }

        .pulse-animation {
            animation: pulse 2s infinite;
        }

        @keyframes pulse {
            0% {
                transform: scale(1);
            }
            50% {
                transform: scale(1.05);
            }
            100% {
                transform: scale(1);
            }
        }

        @media (max-width: 576px) {
            .result-container {
                padding: 40px 25px;
            }

            .result-icon {
                width: 80px;
                height: 80px;
                font-size: 36px;
            }

            .result-title {
                font-size: 1.8rem;
            }

            .order-info {
                padding: 20px;
            }

            .btn-action, .btn-secondary {
                min-width: 100%;
                margin: 5px 0;
            }

            .action-buttons {
                flex-direction: column;
                gap: 10px;
            }
        }
    </style>
</head>
<body>
<div class="result-container success-animation">
    <%
        if ("success".equals(payResult)) {
    %>
    <div class="result-icon success pulse-animation">
        <i class="fas fa-check-circle"></i>
    </div>
    <h1 class="result-title success">支付成功！</h1>
    <p class="result-message">您的订单已支付成功，我们将尽快为您处理发货</p>

    <div class="order-info">
        <div class="info-item">
            <span class="info-label">订单号：</span>
            <span class="info-value"><%= order.getOrderNo() %></span>
        </div>
        <div class="info-item">
            <span class="info-label">支付金额：</span>
            <span class="info-value amount"><%= order.getTotalAmount() %></span>
        </div>
        <div class="info-item">
            <span class="info-label">支付时间：</span>
            <span class="info-value">
                    <%= order.getPayTime() != null ? order.getPayTime() : "刚刚" %>
                </span>
        </div>
        <div class="info-item">
            <span class="info-label">订单状态：</span>
            <span class="info-value text-success">已支付</span>
        </div>
    </div>

    <div class="action-buttons">
        <a href="order?action=detail&orderNo=<%= order.getOrderNo() %>" class="btn-action">
            <i class="fas fa-eye"></i>查看订单详情
        </a>
        <a href="user-center" class="btn-secondary">
            <i class="fas fa-user-circle"></i>返回个人中心
        </a>
    </div>
    <%
    } else {
    %>
    <div class="result-icon error">
        <i class="fas fa-times-circle"></i>
    </div>
    <h1 class="result-title error">支付失败</h1>
    <p class="result-message">很抱歉，支付过程中出现问题，请稍后重试或联系客服</p>

    <div class="order-info">
        <div class="info-item">
            <span class="info-label">订单号：</span>
            <span class="info-value"><%= order != null ? order.getOrderNo() : "未知" %></span>
        </div>
        <div class="info-item">
            <span class="info-label">失败原因：</span>
            <span class="info-value text-danger">支付系统异常</span>
        </div>
    </div>

    <div class="action-buttons">
        <a href="user-center" class="btn-action">
            <i class="fas fa-redo"></i>重新支付
        </a>
        <a href="index.jsp" class="btn-secondary">
            <i class="fas fa-home"></i>返回首页
        </a>
    </div>
    <%
        }
    %>

    <div class="mt-4 pt-3 border-top">
        <p class="text-muted mb-2">
            如有问题，请联系客服：400-123-4567
        </p>
        <p class="text-muted small">
            订单处理时间：9:00-21:00
        </p>
    </div>
</div>
</body>
</html>
