<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>用户登录 - 哇塞淘宝大卖场</title>
    <link rel="stylesheet" href="https://unpkg.com/bootstrap@5.3.0/dist/css/bootstrap.min.css"
          onerror="this.onerror=null; this.href='https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css'">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        :root {
            --primary-color: #ff4400;
            --primary-light: #ff6a33;
            --primary-gradient: linear-gradient(135deg, #ff4400 0%, #ff6a33 100%);
            --bg-light: #f8f8f8;
            --text-dark: #333;
            --text-light: #666;
            --border-color: #e0e0e0;
            --white: #ffffff;
            --shadow: 0 4px 12px rgba(255, 68, 0, 0.1);
            --shadow-light: 0 2px 8px rgba(0, 0, 0, 0.05);
            --radius: 12px;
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

        .login-container {
            width: 100%;
            max-width: 450px;
        }

        .login-card {
            background: var(--white);
            border-radius: var(--radius);
            box-shadow: var(--shadow);
            padding: 40px;
            position: relative;
            overflow: hidden;
            border: none;
        }

        .login-card:before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: var(--primary-gradient);
        }

        .login-header {
            text-align: center;
            margin-bottom: 40px;
        }

        .login-logo {
            color: var(--primary-color);
            font-size: 2.5rem;
            margin-bottom: 15px;
        }

        .login-title {
            color: var(--text-dark);
            font-weight: 600;
            font-size: 1.8rem;
            margin-bottom: 10px;
        }

        .login-subtitle {
            color: var(--text-light);
            font-size: 0.95rem;
            margin-bottom: 0;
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
            font-size: 1.1rem;
        }

        .form-control {
            border: 2px solid var(--border-color);
            border-radius: 8px;
            padding: 12px 16px;
            font-size: 1rem;
            transition: var(--transition);
            height: 48px;
        }

        .form-control:focus {
            border-color: var(--primary-color);
            box-shadow: 0 0 0 0.25rem rgba(255, 68, 0, 0.15);
        }

        .input-group {
            position: relative;
        }

        .input-group-text {
            background: transparent;
            border: 2px solid var(--border-color);
            border-right: none;
            border-radius: 8px 0 0 8px;
            padding: 12px 16px;
        }

        .input-group .form-control {
            border-left: none;
            border-radius: 0 8px 8px 0;
        }

        .input-group:focus-within .input-group-text {
            border-color: var(--primary-color);
        }

        .error-message {
            background: #ffe6e6;
            border-left: 4px solid #ff3333;
            color: #cc0000;
            padding: 12px 16px;
            border-radius: 4px;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            animation: fadeIn 0.3s ease;
            display: none; /* 默认隐藏 */
        }

        .error-message.show {
            display: flex; /* 有内容时显示 */
        }

        .error-message i {
            margin-right: 10px;
            font-size: 1.1rem;
        }

        .btn-login {
            background: var(--primary-gradient);
            border: none;
            border-radius: 8px;
            color: white;
            font-weight: 600;
            font-size: 1.1rem;
            padding: 14px;
            height: 52px;
            width: 100%;
            transition: var(--transition);
            margin-top: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
        }

        .btn-login:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(255, 68, 0, 0.3);
            color: white;
        }

        .btn-login:active {
            transform: translateY(0);
        }

        .login-footer {
            text-align: center;
            margin-top: 30px;
            padding-top: 20px;
            border-top: 1px solid var(--border-color);
            color: var(--text-light);
            font-size: 0.9rem;
        }

        .login-footer a {
            color: var(--primary-color);
            text-decoration: none;
            font-weight: 500;
            transition: var(--transition);
        }

        .login-footer a:hover {
            color: var(--primary-light);
            text-decoration: underline;
        }

        .remember-me {
            display: flex;
            align-items: center;
            margin-bottom: 25px;
        }

        .remember-me input[type="checkbox"] {
            width: 18px;
            height: 18px;
            margin-right: 10px;
            accent-color: var(--primary-color);
        }

        .remember-me label {
            color: var(--text-light);
            font-size: 0.95rem;
            cursor: pointer;
        }

        @keyframes fadeIn {
            from {
                opacity: 0;
                transform: translateY(-10px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .floating-decoration {
            position: absolute;
            background: rgba(255, 68, 0, 0.05);
            border-radius: 50%;
            animation: float 15s infinite linear;
        }

        .decoration-1 {
            width: 120px;
            height: 120px;
            top: -60px;
            right: -60px;
            background: rgba(255, 68, 0, 0.08);
        }

        .decoration-2 {
            width: 80px;
            height: 80px;
            bottom: -40px;
            left: -40px;
            background: rgba(255, 106, 51, 0.05);
        }

        @keyframes float {
            0% {
                transform: rotate(0deg) translate(0, 0);
            }
            25% {
                transform: rotate(90deg) translate(10px, -10px);
            }
            50% {
                transform: rotate(180deg) translate(0, 0);
            }
            75% {
                transform: rotate(270deg) translate(-10px, 10px);
            }
            100% {
                transform: rotate(360deg) translate(0, 0);
            }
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
            z-index: 2;
            padding: 0;
            font-size: 1.2rem;
        }

        .password-toggle:hover {
            color: var(--primary-color);
        }

        @media (max-width: 576px) {
            .login-card {
                padding: 30px 25px;
            }

            .login-logo {
                font-size: 2rem;
            }

            .login-title {
                font-size: 1.5rem;
            }

            .form-control {
                padding: 10px 14px;
                height: 44px;
            }

            .btn-login {
                height: 48px;
                font-size: 1rem;
            }
        }
    </style>
</head>
<body>
<body>
<div class="login-container">
    <div class="login-card">
        <!-- 装饰元素 -->
        <div class="floating-decoration decoration-1"></div>
        <div class="floating-decoration decoration-2"></div>

        <div class="login-header">
            <div class="login-logo">
                <i class="fas fa-shopping-bag"></i>
            </div>
            <h1 class="login-title">欢迎回来</h1>
            <p class="login-subtitle">登录哇塞淘宝大卖场，畅享购物乐趣</p>
        </div>

        <form method="post" action="auth" id="loginForm">
            <input type="hidden" name="action" value="login"/>

            <!-- 错误提示 - 只有有错误消息时才显示 -->
            <%
                // 检查是否有错误消息
                String errorMsg = (String) request.getAttribute("msg");
                boolean hasError = errorMsg != null && !errorMsg.trim().isEmpty();
            %>
            <c:if test="<%= hasError %>">
                <div class="error-message show">
                    <i class="fas fa-exclamation-circle"></i>
                        ${msg}
                </div>
            </c:if>

            <!-- 用户名输入 -->
            <div class="form-group">
                <label class="form-label">
                    <i class="fas fa-user"></i>用户名
                </label>
                <div class="input-group">
                    <span class="input-group-text">
                        <i class="fas fa-user"></i>
                    </span>
                    <input type="text"
                           name="username"
                           class="form-control"
                           placeholder="请输入用户名"
                           required
                           autocomplete="username"
                           autofocus>
                </div>
            </div>

            <!-- 密码输入 -->
            <div class="form-group">
                <label class="form-label">
                    <i class="fas fa-lock"></i>密码
                </label>
                <div class="input-group" style="position: relative;">
                    <span class="input-group-text">
                        <i class="fas fa-lock"></i>
                    </span>
                    <input type="password"
                           name="password"
                           id="password"
                           class="form-control"
                           placeholder="请输入密码"
                           required
                           autocomplete="current-password">
                    <button type="button" class="password-toggle" id="togglePassword">
                        <i class="fas fa-eye"></i>
                    </button>
                </div>
            </div>

            <!-- 记住我选项 -->
            <div class="remember-me">
                <input type="checkbox" id="remember" name="remember">
                <label for="remember">记住登录状态</label>
            </div>

            <!-- 登录按钮 -->
            <button type="submit" class="btn-login">
                <i class="fas fa-sign-in-alt"></i>
                登录
            </button>
        </form>

        <div class="login-footer">
            <p>还没有账号？<a href="register.jsp">立即注册</a></p>
            <p class="mb-0">© 2025 哇塞淘宝大卖场</p>
        </div>
    </div>
</div>

<script>
    // 密码显示/隐藏切换
    const togglePassword = document.getElementById('togglePassword');
    const passwordInput = document.getElementById('password');

    togglePassword.addEventListener('click', function() {
        const type = passwordInput.getAttribute('type') === 'password' ? 'text' : 'password';
        passwordInput.setAttribute('type', type);
        this.innerHTML = type === 'password' ? '<i class="fas fa-eye"></i>' : '<i class="fas fa-eye-slash"></i>';
    });

    // 表单提交动画
    const loginForm = document.getElementById('loginForm');
    loginForm.addEventListener('submit', function(e) {
        const submitBtn = this.querySelector('.btn-login');
        const originalText = submitBtn.innerHTML;

        if (this.checkValidity()) {
            submitBtn.innerHTML = '<i class="fas fa-spinner fa-spin"></i>登录中...';
            submitBtn.disabled = true;
        }
    });

    // 输入框焦点效果
    document.querySelectorAll('.form-control').forEach(input => {
        input.addEventListener('focus', function() {
            this.parentElement.classList.add('focused');
        });

        input.addEventListener('blur', function() {
            this.parentElement.classList.remove('focused');
        });
    });

    // 自动填充样式优化
    setTimeout(() => {
        document.querySelectorAll('.form-control').forEach(input => {
            if (input.value) {
                input.classList.add('has-value');
            }
        });
    }, 100);
</script>
</body>
</html>