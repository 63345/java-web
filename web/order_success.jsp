<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>订单提交成功 - 哇塞淘宝大卖场</title>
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
            background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            font-family: 'Segoe UI', 'Microsoft YaHei', sans-serif;
            padding: 20px;
        }

        .success-container {
            background: var(--white);
            border-radius: 20px;
            box-shadow: 0 25px 50px rgba(0, 0, 0, 0.15);
            padding: 60px 50px;
            max-width: 650px;
            width: 100%;
            text-align: center;
            position: relative;
            overflow: hidden;
        }

        .success-container:before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 8px;
            background: linear-gradient(to right, #4facfe 0%, #00f2fe 100%);
        }

        .success-icon {
            position: relative;
            width: 120px;
            height: 120px;
            margin: 0 auto 35px;
        }

        .success-icon-circle {
            width: 120px;
            height: 120px;
            border-radius: 50%;
            background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 50px;
            color: white;
            animation: pulse 2s infinite;
        }

        .success-icon-check {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .success-title {
            font-size: 2.5rem;
            font-weight: 700;
            margin-bottom: 20px;
            background: linear-gradient(to right, #4facfe 0%, #00f2fe 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .success-message {
            color: var(--text-light);
            font-size: 1.15rem;
            line-height: 1.6;
            margin-bottom: 15px;
        }

        .order-number {
            background: linear-gradient(135deg, #fdfcfb 0%, #e2d1c3 100%);
            border-radius: var(--radius);
            padding: 25px;
            margin: 35px 0;
            position: relative;
            border: 2px dashed #e2d1c3;
        }

        .order-number-label {
            font-weight: 500;
            color: var(--text-light);
            margin-bottom: 10px;
            font-size: 1rem;
        }

        .order-number-value {
            font-family: 'Courier New', monospace;
            font-size: 1.8rem;
            font-weight: 700;
            color: #4facfe;
            letter-spacing: 2px;
            word-break: break-all;
        }

        .order-number:before {
            content: '\f07a';
            font-family: 'Font Awesome 6 Free';
            font-weight: 900;
            position: absolute;
            top: -15px;
            left: 30px;
            background: var(--white);
            color: #4facfe;
            padding: 0 15px;
            font-size: 1.2rem;
        }

        .next-steps {
            background: #f8f9fa;
            border-radius: var(--radius);
            padding: 25px;
            margin: 30px 0;
            text-align: left;
        }

        .next-steps-title {
            font-weight: 600;
            color: var(--text-dark);
            margin-bottom: 20px;
            font-size: 1.2rem;
            display: flex;
            align-items: center;
        }

        .next-steps-title i {
            color: #4facfe;
            margin-right: 10px;
        }

        .step-item {
            display: flex;
            align-items: flex-start;
            margin-bottom: 20px;
            padding-bottom: 20px;
            border-bottom: 1px solid var(--border-color);
        }

        .step-item:last-child {
            margin-bottom: 0;
            padding-bottom: 0;
            border-bottom: none;
        }

        .step-number {
            background: #4facfe;
            color: white;
            width: 30px;
            height: 30px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 600;
            font-size: 0.9rem;
            margin-right: 15px;
            flex-shrink: 0;
        }

        .step-content {
            flex: 1;
        }

        .step-title {
            font-weight: 600;
            color: var(--text-dark);
            margin-bottom: 5px;
        }

        .step-description {
            color: var(--text-light);
            font-size: 0.95rem;
            line-height: 1.5;
        }

        .btn-pay {
            background: linear-gradient(135deg, var(--primary-color), var(--primary-light));
            color: white;
            border: none;
            padding: 16px 45px;
            border-radius: 30px;
            font-weight: 600;
            font-size: 1.2rem;
            transition: var(--transition);
            display: inline-flex;
            align-items: center;
            justify-content: center;
            width: 100%;
            max-width: 300px;
            margin: 20px auto;
            box-shadow: 0 6px 20px rgba(255, 68, 0, 0.25);
        }

        .btn-pay:hover {
            transform: translateY(-3px);
            box-shadow: 0 10px 30px rgba(255, 68, 0, 0.35);
            color: white;
        }

        .btn-pay i {
            margin-right: 12px;
            font-size: 1.3rem;
        }

        .btn-home {
            background: transparent;
            color: var(--primary-color);
            border: 2px solid var(--primary-color);
            padding: 14px 35px;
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
        }

        .btn-home:hover {
            background: var(--primary-color);
            color: white;
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(255, 68, 0, 0.2);
        }

        .btn-home i {
            margin-right: 10px;
        }

        .action-buttons {
            display: flex;
            flex-direction: column;
            gap: 15px;
            margin-top: 40px;
        }

        .order-tips {
            margin-top: 30px;
            padding-top: 20px;
            border-top: 1px solid var(--border-color);
        }

        .tip-item {
            display: inline-flex;
            align-items: center;
            margin: 0 15px 10px;
            color: var(--text-light);
            font-size: 0.9rem;
        }

        .tip-item i {
            color: #4facfe;
            margin-right: 8px;
            font-size: 0.9rem;
        }

        @keyframes pulse {
            0% {
                transform: scale(1);
                box-shadow: 0 0 0 0 rgba(79, 172, 254, 0.7);
            }
            70% {
                transform: scale(1.05);
                box-shadow: 0 0 0 10px rgba(79, 172, 254, 0);
            }
            100% {
                transform: scale(1);
                box-shadow: 0 0 0 0 rgba(79, 172, 254, 0);
            }
        }

        @media (max-width: 576px) {
            .success-container {
                padding: 40px 25px;
            }

            .success-icon {
                width: 100px;
                height: 100px;
            }

            .success-icon-circle {
                width: 100px;
                height: 100px;
                font-size: 40px;
            }

            .success-title {
                font-size: 2rem;
            }

            .order-number {
                padding: 20px;
            }

            .order-number-value {
                font-size: 1.4rem;
            }

            .next-steps {
                padding: 20px;
            }

            .btn-pay, .btn-home {
                max-width: 100%;
            }
        }
    </style>
</head>
<body>
<div class="success-container">
    <div class="success-icon">
        <div class="success-icon-circle">
            <div class="success-icon-check">
                <i class="fas fa-check"></i>
            </div>
        </div>
    </div>

    <h1 class="success-title">订单提交成功！</h1>
    <p class="success-message">您的订单已成功创建，请及时完成支付</p>

    <div class="order-number">
        <div class="order-number-label">订单号</div>
        <div class="order-number-value">${orderNo}</div>
    </div>

    <div class="next-steps">
        <div class="next-steps-title">
            <i class="fas fa-list-ol"></i>下一步操作
        </div>
        <div class="step-item">
            <div class="step-number">1</div>
            <div class="step-content">
                <div class="step-title">完成支付</div>
                <div class="step-description">请在30分钟内完成支付，超时订单将自动取消</div>
            </div>
        </div>
        <div class="step-item">
            <div class="step-number">2</div>
            <div class="step-content">
                <div class="step-title">等待发货</div>
                <div class="step-description">支付成功后，商家将在24小时内为您发货</div>
            </div>
        </div>
        <div class="step-item">
            <div class="step-number">3</div>
            <div class="step-content">
                <div class="step-title">确认收货</div>
                <div class="step-description">收到商品后请及时确认收货，确保资金安全</div>
            </div>
        </div>
    </div>

    <form method="post" action="order" class="mb-4">
        <input type="hidden" name="action" value="pay"/>
        <input type="hidden" name="orderNo" value="${orderNo}"/>
        <button type="submit" class="btn-pay">
            <i class="fas fa-credit-card"></i>去支付（模拟）
        </button>
    </form>

    <div class="action-buttons">
        <a href="index.jsp" class="btn-home">
            <i class="fas fa-home"></i>返回首页
        </a>
    </div>

    <div class="order-tips">
        <div class="tip-item">
            <i class="fas fa-shield-alt"></i>平台担保交易
        </div>
        <div class="tip-item">
            <i class="fas fa-shipping-fast"></i>极速发货
        </div>
        <div class="tip-item">
            <i class="fas fa-undo-alt"></i>7天无理由退货
        </div>
    </div>
</div>
</body>
</html>
