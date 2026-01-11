<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>收货结果 - 哇塞淘宝大卖场</title>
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
            --radius: 8px;
            --transition: all 0.3s ease;
        }

        body {
            background: linear-gradient(135deg, #fad961 0%, #f76b1c 100%);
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
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.15);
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
            height: 8px;
            background: linear-gradient(to right, #fad961 0%, #f76b1c 100%);
        }

        .result-icon {
            width: 110px;
            height: 110px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 30px;
            font-size: 48px;
            position: relative;
            z-index: 1;
        }

        .result-icon:before {
            content: '';
            position: absolute;
            top: -10px;
            left: -10px;
            right: -10px;
            bottom: -10px;
            border-radius: 50%;
            z-index: -1;
        }

        .result-icon.success {
            background: linear-gradient(135deg, #56ab2f 0%, #a8e063 100%);
            color: white;
            box-shadow: 0 10px 30px rgba(86, 171, 47, 0.3);
        }

        .result-icon.success:before {
            background: linear-gradient(135deg, #56ab2f 0%, #a8e063 100%);
            opacity: 0.2;
        }

        .result-icon.error {
            background: linear-gradient(135deg, #ff416c 0%, #ff4b2b 100%);
            color: white;
            box-shadow: 0 10px 30px rgba(255, 65, 108, 0.3);
        }

        .result-icon.error:before {
            background: linear-gradient(135deg, #ff416c 0%, #ff4b2b 100%);
            opacity: 0.2;
        }

        .result-title {
            font-size: 2.2rem;
            font-weight: 700;
            margin-bottom: 15px;
            background: linear-gradient(to right, #fad961 0%, #f76b1c 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .result-title.success {
            background: linear-gradient(to right, #56ab2f 0%, #a8e063 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .result-title.error {
            background: linear-gradient(to right, #ff416c 0%, #ff4b2b 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .result-message {
            color: var(--text-light);
            font-size: 1.1rem;
            line-height: 1.6;
            margin-bottom: 30px;
        }

        .order-card {
            background: linear-gradient(135deg, #fdfcfb 0%, #e2d1c3 100%);
            border-radius: var(--radius);
            padding: 30px;
            margin: 35px 0;
            position: relative;
            border: 2px solid #e2d1c3;
            text-align: left;
        }

        .order-card:before {
            content: '\f466';
            font-family: 'Font Awesome 6 Free';
            font-weight: 900;
            position: absolute;
            top: -15px;
            left: 30px;
            background: var(--white);
            color: #f76b1c;
            padding: 0 15px;
            font-size: 1.2rem;
        }

        .card-title {
            font-weight: 600;
            color: var(--text-dark);
            margin-bottom: 20px;
            font-size: 1.2rem;
            display: flex;
            align-items: center;
        }

        .card-title i {
            color: #f76b1c;
            margin-right: 10px;
        }

        .order-detail {
            margin-bottom: 25px;
        }

        .detail-item {
            display: flex;
            justify-content: space-between;
            margin-bottom: 15px;
            padding-bottom: 15px;
            border-bottom: 1px solid rgba(0, 0, 0, 0.05);
        }

        .detail-item:last-child {
            margin-bottom: 0;
            padding-bottom: 0;
            border-bottom: none;
        }

        .detail-label {
            font-weight: 500;
            color: var(--text-light);
        }

        .detail-value {
            font-weight: 600;
            color: var(--text-dark);
        }

        .order-status {
            display: inline-flex;
            align-items: center;
            padding: 8px 20px;
            border-radius: 20px;
            font-weight: 500;
            font-size: 0.9rem;
        }

        .status-success {
            background: rgba(86, 171, 47, 0.1);
            color: #56ab2f;
        }

        .status-error {
            background: rgba(255, 65, 108, 0.1);
            color: #ff416c;
        }

        .btn-home {
            background: linear-gradient(135deg, var(--primary-color), var(--primary-light));
            color: white;
            border: none;
            padding: 16px 40px;
            border-radius: 30px;
            font-weight: 600;
            font-size: 1.1rem;
            transition: var(--transition);
            display: inline-flex;
            align-items: center;
            justify-content: center;
            text-decoration: none;
            width: 100%;
            max-width: 300px;
            margin: 10px auto;
            box-shadow: 0 6px 20px rgba(255, 68, 0, 0.25);
        }

        .btn-home:hover {
            transform: translateY(-3px);
            box-shadow: 0 10px 30px rgba(255, 68, 0, 0.35);
            color: white;
        }

        .btn-home i {
            margin-right: 12px;
            font-size: 1.2rem;
        }

        .btn-secondary {
            background: transparent;
            color: var(--primary-color);
            border: 2px solid var(--primary-color);
            padding: 14px 35px;
            border-radius: 30px;
            font-weight: 600;
            font-size: 1rem;
            transition: var(--transition);
            display: inline-flex;
            align-items: center;
            justify-content: center;
            text-decoration: none;
            width: 100%;
            max-width: 300px;
            margin: 10px auto;
        }

        .btn-secondary:hover {
            background: var(--primary-color);
            color: white;
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(255, 68, 0, 0.2);
        }

        .btn-secondary i {
            margin-right: 10px;
        }

        .action-buttons {
            display: flex;
            flex-direction: column;
            gap: 15px;
            margin-top: 30px;
        }

        .feedback-section {
            background: #f8f9fa;
            border-radius: var(--radius);
            padding: 25px;
            margin-top: 30px;
            text-align: left;
        }

        .feedback-title {
            font-weight: 600;
            color: var(--text-dark);
            margin-bottom: 15px;
            font-size: 1.1rem;
            display: flex;
            align-items: center;
        }

        .feedback-title i {
            color: var(--primary-color);
            margin-right: 10px;
        }

        .feedback-message {
            color: var(--text-light);
            font-size: 0.95rem;
            line-height: 1.5;
            margin-bottom: 20px;
        }

        .feedback-actions {
            display: flex;
            gap: 15px;
            flex-wrap: wrap;
        }

        .feedback-btn {
            padding: 10px 25px;
            border-radius: 20px;
            font-weight: 500;
            font-size: 0.95rem;
            transition: var(--transition);
            text-decoration: none;
            display: inline-flex;
            align-items: center;
        }

        .feedback-btn.positive {
            background: rgba(86, 171, 47, 0.1);
            color: #56ab2f;
            border: 1px solid rgba(86, 171, 47, 0.3);
        }

        .feedback-btn.positive:hover {
            background: #56ab2f;
            color: white;
        }

        .feedback-btn.negative {
            background: rgba(255, 65, 108, 0.1);
            color: #ff416c;
            border: 1px solid rgba(255, 65, 108, 0.3);
        }

        .feedback-btn.negative:hover {
            background: #ff416c;
            color: white;
        }

        .feedback-btn i {
            margin-right: 8px;
        }

        .success-animation {
            animation: slideIn 0.8s ease;
        }

        @keyframes slideIn {
            0% {
                opacity: 0;
                transform: translateY(30px);
            }
            100% {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .bounce-animation {
            animation: bounce 2s infinite;
        }

        @keyframes bounce {
            0%, 20%, 50%, 80%, 100% {
                transform: translateY(0);
            }
            40% {
                transform: translateY(-10px);
            }
            60% {
                transform: translateY(-5px);
            }
        }

        @media (max-width: 576px) {
            .result-container {
                padding: 40px 25px;
            }

            .result-icon {
                width: 90px;
                height: 90px;
                font-size: 40px;
            }

            .result-title {
                font-size: 1.8rem;
            }

            .order-card {
                padding: 25px;
            }

            .btn-home, .btn-secondary {
                max-width: 100%;
            }

            .feedback-actions {
                flex-direction: column;
                gap: 10px;
            }
        }
    </style>
</head>
<body>
<div class="result-container success-animation">
    <c:choose>
        <c:when test="${receiveResult == 'success'}">
            <div class="result-icon success bounce-animation">
                <i class="fas fa-check"></i>
            </div>
            <h1 class="result-title success">已确认收货！</h1>
            <p class="result-message">感谢您的确认，订单已完成。期待您的下次光临！</p>

            <div class="order-card">
                <div class="card-title">
                    <i class="fas fa-receipt"></i>订单信息
                </div>
                <div class="order-detail">
                    <div class="detail-item">
                        <span class="detail-label">订单号：</span>
                        <span class="detail-value">${order.orderNo}</span>
                    </div>
                    <div class="detail-item">
                        <span class="detail-label">订单状态：</span>
                        <span class="order-status status-success">
                                <i class="fas fa-check-circle me-1"></i>交易完成
                            </span>
                    </div>
                    <div class="detail-item">
                        <span class="detail-label">收货时间：</span>
                        <span class="detail-value">刚刚</span>
                    </div>
                    <div class="detail-item">
                        <span class="detail-label">商品总额：</span>
                        <span class="detail-value">¥${order.totalAmount}</span>
                    </div>
                </div>
            </div>

            <div class="feedback-section">
                <div class="feedback-title">
                    <i class="fas fa-star"></i>商品评价
                </div>
                <p class="feedback-message">
                    您已成功收货，可以对本次购买的商品进行评价，分享您的购物体验
                </p>
                <div class="feedback-actions">
                    <a href="user-center" class="feedback-btn positive">
                        <i class="fas fa-pen"></i>去评价
                    </a>
                    <a href="product" class="feedback-btn negative">
                        <i class="fas fa-shopping-bag"></i>再逛逛
                    </a>
                </div>
            </div>
        </c:when>
        <c:otherwise>
            <div class="result-icon error">
                <i class="fas fa-times"></i>
            </div>
            <h1 class="result-title error">确认收货失败</h1>
            <p class="result-message">很抱歉，确认收货操作失败，请稍后重试或联系客服</p>

            <div class="order-card">
                <div class="card-title">
                    <i class="fas fa-exclamation-triangle"></i>失败信息
                </div>
                <div class="order-detail">
                    <div class="detail-item">
                        <span class="detail-label">可能原因：</span>
                        <span class="detail-value">系统异常或订单状态不符</span>
                    </div>
                    <div class="detail-item">
                        <span class="detail-label">订单状态：</span>
                        <span class="order-status status-error">
                                <i class="fas fa-exclamation-circle me-1"></i>操作失败
                            </span>
                    </div>
                    <div class="detail-item">
                        <span class="detail-label">建议操作：</span>
                        <span class="detail-value">刷新页面后重试</span>
                    </div>
                </div>
            </div>
        </c:otherwise>
    </c:choose>

    <div class="action-buttons">
        <a href="index.jsp" class="btn-home">
            <i class="fas fa-home"></i>返回首页
        </a>
        <c:if test="${receiveResult != 'success'}">
            <a href="user-center" class="btn-secondary">
                <i class="fas fa-redo"></i>重新尝试
            </a>
        </c:if>
    </div>

    <div class="mt-4 pt-3 border-top">
        <p class="text-muted mb-2 small">
            如有问题，请联系客服：400-123-4567
        </p>
        <p class="text-muted small">
            服务时间：每天 8:00-22:00
        </p>
    </div>
</div>
</body>
</html>
