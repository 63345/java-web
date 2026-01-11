<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>用户注册 - 哇塞淘宝大卖场</title>
    <link rel="stylesheet" href="https://unpkg.com/bootstrap@5.3.0/dist/css/bootstrap.min.css"
          onerror="this.onerror=null; this.href='https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css'">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        :root {
            --primary-color: #ff4400;
            --primary-light: #ff6a33;
            --primary-gradient: linear-gradient(135deg, #ff4400 0%, #ff6a33 100%);
            --success-gradient: linear-gradient(135deg, #4CAF50 0%, #45a049 100%);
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

        .register-container {
            width: 100%;
            max-width: 500px;
        }

        .register-card {
            background: var(--white);
            border-radius: var(--radius);
            box-shadow: var(--shadow);
            padding: 40px;
            position: relative;
            overflow: hidden;
            border: none;
        }

        .register-card:before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: var(--success-gradient);
        }

        .register-header {
            text-align: center;
            margin-bottom: 35px;
        }

        .register-logo {
            color: var(--primary-color);
            font-size: 2.5rem;
            margin-bottom: 15px;
        }

        .register-title {
            color: var(--text-dark);
            font-weight: 600;
            font-size: 1.8rem;
            margin-bottom: 10px;
        }

        .register-subtitle {
            color: var(--text-light);
            font-size: 0.95rem;
            margin-bottom: 0;
        }

        .form-group {
            margin-bottom: 22px;
            position: relative;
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

        .form-control, .form-select {
            border: 2px solid var(--border-color);
            border-radius: 8px;
            padding: 12px 16px;
            font-size: 1rem;
            transition: var(--transition);
            height: 48px;
        }

        .form-control:focus, .form-select:focus {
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
            color: var(--text-light);
        }

        .input-group .form-control {
            border-left: none;
            border-radius: 0 8px 8px 0;
        }

        .input-group:focus-within .input-group-text {
            border-color: var(--primary-color);
            color: var(--primary-color);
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
            display: none;
        }

        .error-message.show {
            display: flex;
        }

        .error-message i {
            margin-right: 10px;
            font-size: 1.1rem;
        }

        .success-message {
            background: #e8f5e9;
            border-left: 4px solid #4CAF50;
            color: #2e7d32;
            padding: 12px 16px;
            border-radius: 4px;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            animation: fadeIn 0.3s ease;
            display: none;
        }

        .success-message.show {
            display: flex;
        }

        .success-message i {
            margin-right: 10px;
            font-size: 1.1rem;
        }

        .btn-register {
            background: var(--success-gradient);
            border: none;
            border-radius: 8px;
            color: white;
            font-weight: 600;
            font-size: 1.1rem;
            padding: 14px;
            height: 52px;
            width: 100%;
            transition: var(--transition);
            margin-top: 15px;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
        }

        .btn-register:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(76, 175, 80, 0.3);
            color: white;
        }

        .btn-register:active {
            transform: translateY(0);
        }

        .register-footer {
            text-align: center;
            margin-top: 30px;
            padding-top: 20px;
            border-top: 1px solid var(--border-color);
            color: var(--text-light);
            font-size: 0.9rem;
        }

        .register-footer a {
            color: var(--primary-color);
            text-decoration: none;
            font-weight: 500;
            transition: var(--transition);
        }

        .register-footer a:hover {
            color: var(--primary-light);
            text-decoration: underline;
        }

        .role-badge {
            display: inline-flex;
            align-items: center;
            padding: 4px 12px;
            border-radius: 20px;
            font-size: 0.85rem;
            font-weight: 500;
            margin-left: 10px;
        }

        .role-customer {
            background: rgba(255, 68, 0, 0.1);
            color: var(--primary-color);
        }

        .role-shop {
            background: rgba(33, 150, 243, 0.1);
            color: #2196F3;
        }

        .form-select {
            background-image: url("data:image/svg+xml,%3csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 16 16'%3e%3cpath fill='none' stroke='%23ff4400' stroke-linecap='round' stroke-linejoin='round' stroke-width='2' d='M2 5l6 6 6-6'/%3e%3c/svg%3e");
            background-repeat: no-repeat;
            background-position: right 12px center;
            background-size: 16px 12px;
            padding-right: 40px;
        }

        .password-strength {
            margin-top: 8px;
        }

        .strength-meter {
            height: 4px;
            background: #e0e0e0;
            border-radius: 2px;
            margin-top: 5px;
            overflow: hidden;
        }

        .strength-fill {
            height: 100%;
            width: 0%;
            transition: width 0.3s ease;
            border-radius: 2px;
        }

        .strength-text {
            font-size: 0.8rem;
            color: var(--text-light);
            margin-top: 4px;
        }

        .terms-check {
            display: flex;
            align-items: flex-start;
            margin-bottom: 25px;
            padding: 10px;
            background: #f9f9f9;
            border-radius: 6px;
        }

        .terms-check input[type="checkbox"] {
            width: 18px;
            height: 18px;
            margin-right: 10px;
            margin-top: 2px;
            accent-color: var(--primary-color);
            flex-shrink: 0;
        }

        .terms-check label {
            color: var(--text-light);
            font-size: 0.9rem;
            line-height: 1.4;
            cursor: pointer;
        }

        .terms-check a {
            color: var(--primary-color);
            text-decoration: none;
        }

        .terms-check a:hover {
            text-decoration: underline;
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
            background: rgba(76, 175, 80, 0.05);
            border-radius: 50%;
            animation: float 20s infinite linear;
        }

        .decoration-1 {
            width: 100px;
            height: 100px;
            top: -50px;
            right: -50px;
            background: rgba(255, 68, 0, 0.06);
        }

        .decoration-2 {
            width: 60px;
            height: 60px;
            bottom: -30px;
            left: -30px;
            background: rgba(76, 175, 80, 0.05);
        }

        @keyframes float {
            0% {
                transform: rotate(0deg) translate(0, 0);
            }
            25% {
                transform: rotate(90deg) translate(8px, -8px);
            }
            50% {
                transform: rotate(180deg) translate(0, 0);
            }
            75% {
                transform: rotate(270deg) translate(-8px, 8px);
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

        .validation-icon {
            position: absolute;
            right: 12px;
            top: 50%;
            transform: translateY(-50%);
            font-size: 1.2rem;
            opacity: 0;
            transition: opacity 0.3s ease;
        }

        .validation-icon.valid {
            color: #4CAF50;
            opacity: 1;
        }

        .validation-icon.invalid {
            color: #f44336;
            opacity: 1;
        }

        @media (max-width: 576px) {
            .register-card {
                padding: 30px 25px;
            }

            .register-logo {
                font-size: 2rem;
            }

            .register-title {
                font-size: 1.5rem;
            }

            .form-control, .form-select {
                padding: 10px 14px;
                height: 44px;
            }

            .btn-register {
                height: 48px;
                font-size: 1rem;
            }
        }
    </style>
</head>
<body>
<div class="register-container">
    <div class="register-card">
        <!-- 装饰元素 -->
        <div class="floating-decoration decoration-1"></div>
        <div class="floating-decoration decoration-2"></div>

        <div class="register-header">
            <div class="register-logo">
                <i class="fas fa-user-plus"></i>
            </div>
            <h1 class="register-title">加入哇塞淘宝大卖场</h1>
            <p class="register-subtitle">注册账号，开始您的购物之旅</p>
        </div>

        <form method="post" action="auth" id="registerForm">
            <input type="hidden" name="action" value="register"/>

            <!-- 错误提示 -->
            <%
                String errorMsg = (String) request.getAttribute("msg");
                boolean hasError = errorMsg != null && !errorMsg.trim().isEmpty();
            %>
            <c:if test="<%= hasError %>">
                <div class="error-message show">
                    <i class="fas fa-exclamation-circle"></i>
                        ${msg}
                </div>
            </c:if>

            <!-- 成功提示 -->
            <%
                String successMsg = (String) request.getAttribute("success");
                boolean hasSuccess = successMsg != null && !successMsg.trim().isEmpty();
            %>
            <c:if test="<%= hasSuccess %>">
                <div class="success-message show">
                    <i class="fas fa-check-circle"></i>
                        ${success}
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
                           id="username"
                           class="form-control"
                           placeholder="请输入用户名"
                           required
                           autocomplete="username"
                           autofocus>
                    <span class="validation-icon" id="usernameIcon">
                        <i class="fas fa-check"></i>
                    </span>
                </div>
                <small class="form-text text-muted">用户名由3-20位字母、数字或下划线组成</small>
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
                           autocomplete="new-password">
                    <button type="button" class="password-toggle" id="togglePassword">
                        <i class="fas fa-eye"></i>
                    </button>
                    <span class="validation-icon" id="passwordIcon">
                        <i class="fas fa-check"></i>
                    </span>
                </div>
                <div class="password-strength">
                    <div class="strength-meter">
                        <div class="strength-fill" id="strengthFill"></div>
                    </div>
                    <div class="strength-text" id="strengthText">密码强度：弱</div>
                </div>
            </div>

            <!-- 确认密码 -->
            <div class="form-group">
                <label class="form-label">
                    <i class="fas fa-lock"></i>确认密码
                </label>
                <div class="input-group" style="position: relative;">
                    <span class="input-group-text">
                        <i class="fas fa-lock"></i>
                    </span>
                    <input type="password"
                           id="confirmPassword"
                           class="form-control"
                           placeholder="请再次输入密码"
                           required>
                    <button type="button" class="password-toggle" id="toggleConfirmPassword">
                        <i class="fas fa-eye"></i>
                    </button>
                    <span class="validation-icon" id="confirmPasswordIcon">
                        <i class="fas fa-check"></i>
                    </span>
                </div>
                <small class="form-text text-muted" id="passwordMatchText"></small>
            </div>

            <!-- 邮箱输入 -->
            <div class="form-group">
                <label class="form-label">
                    <i class="fas fa-envelope"></i>邮箱
                </label>
                <div class="input-group">
                    <span class="input-group-text">
                        <i class="fas fa-envelope"></i>
                    </span>
                    <input type="email"
                           name="email"
                           id="email"
                           class="form-control"
                           placeholder="请输入邮箱地址"
                           autocomplete="email">
                    <span class="validation-icon" id="emailIcon">
                        <i class="fas fa-check"></i>
                    </span>
                </div>
                <small class="form-text text-muted">用于找回密码和接收重要通知</small>
            </div>

            <!-- 注册类型选择 -->
            <div class="form-group">
                <label class="form-label">
                    <i class="fas fa-user-tag"></i>注册类型
                </label>
                <select name="role" class="form-select" id="roleSelect">
                    <option value="CUSTOMER">顾客
                        <span class="role-badge role-customer">普通用户</span>
                    </option>
                    <option value="SHOP">店铺
                        <span class="role-badge role-shop">商家用户</span>
                    </option>
                </select>
                <small class="form-text text-muted">顾客可以购买商品，店铺可以发布商品</small>
            </div>

            <!-- 服务条款 -->
            <div class="terms-check">
                <input type="checkbox" id="agreeTerms" name="agreeTerms" required>
                <label for="agreeTerms">
                    我已阅读并同意
                    <a href="#" onclick="showTerms()">《用户服务协议》</a>
                    和
                    <a href="#" onclick="showPrivacy()">《隐私政策》</a>
                </label>
            </div>

            <!-- 注册按钮 -->
            <button type="submit" class="btn-register" id="registerBtn">
                <i class="fas fa-user-plus"></i>
                立即注册
            </button>
        </form>

        <div class="register-footer">
            <p>已有账号？<a href="login.jsp">立即登录</a></p>
            <p class="mb-0">© 2025 哇塞淘宝大卖场</p>
        </div>
    </div>
</div>

<script>
    // 密码显示/隐藏切换
    const togglePassword = document.getElementById('togglePassword');
    const toggleConfirmPassword = document.getElementById('toggleConfirmPassword');
    const passwordInput = document.getElementById('password');
    const confirmPasswordInput = document.getElementById('confirmPassword');

    togglePassword.addEventListener('click', function() {
        const type = passwordInput.getAttribute('type') === 'password' ? 'text' : 'password';
        passwordInput.setAttribute('type', type);
        this.innerHTML = type === 'password' ? '<i class="fas fa-eye"></i>' : '<i class="fas fa-eye-slash"></i>';
    });

    toggleConfirmPassword.addEventListener('click', function() {
        const type = confirmPasswordInput.getAttribute('type') === 'password' ? 'text' : 'password';
        confirmPasswordInput.setAttribute('type', type);
        this.innerHTML = type === 'password' ? '<i class="fas fa-eye"></i>' : '<i class="fas fa-eye-slash"></i>';
    });

    // 密码强度检测
    function checkPasswordStrength(password) {
        let strength = 0;
        const fill = document.getElementById('strengthFill');
        const text = document.getElementById('strengthText');

        if (password.length >= 8) strength++;
        if (/[a-z]/.test(password)) strength++;
        if (/[A-Z]/.test(password)) strength++;
        if (/[0-9]/.test(password)) strength++;
        if (/[^a-zA-Z0-9]/.test(password)) strength++;

        let strengthPercent = (strength / 5) * 100;
        fill.style.width = strengthPercent + '%';

        if (strength <= 2) {
            fill.style.background = '#f44336';
            text.textContent = '密码强度：弱';
            text.style.color = '#f44336';
            return 'weak';
        } else if (strength <= 4) {
            fill.style.background = '#ff9800';
            text.textContent = '密码强度：中等';
            text.style.color = '#ff9800';
            return 'medium';
        } else {
            fill.style.background = '#4CAF50';
            text.textContent = '密码强度：强';
            text.style.color = '#4CAF50';
            return 'strong';
        }
    }

    // 密码匹配验证
    function checkPasswordMatch() {
        const password = passwordInput.value;
        const confirm = confirmPasswordInput.value;
        const matchText = document.getElementById('passwordMatchText');
        const icon = document.getElementById('confirmPasswordIcon');

        if (confirm === '') {
            matchText.textContent = '';
            icon.classList.remove('valid', 'invalid');
            return false;
        }

        if (password === confirm) {
            matchText.textContent = '密码匹配 ✓';
            matchText.style.color = '#4CAF50';
            icon.classList.remove('invalid');
            icon.classList.add('valid');
            return true;
        } else {
            matchText.textContent = '密码不匹配 ✗';
            matchText.style.color = '#f44336';
            icon.classList.remove('valid');
            icon.classList.add('invalid');
            return false;
        }
    }

    // 用户名验证
    function validateUsername() {
        const username = document.getElementById('username').value;
        const icon = document.getElementById('usernameIcon');
        const regex = /^[a-zA-Z0-9_]{3,20}$/;

        if (username === '') {
            icon.classList.remove('valid', 'invalid');
            return false;
        }

        if (regex.test(username)) {
            icon.classList.remove('invalid');
            icon.classList.add('valid');
            return true;
        } else {
            icon.classList.remove('valid');
            icon.classList.add('invalid');
            return false;
        }
    }

    // 邮箱验证
    function validateEmail() {
        const email = document.getElementById('email').value;
        const icon = document.getElementById('emailIcon');
        const regex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;

        if (email === '') {
            icon.classList.remove('valid', 'invalid');
            return true; // 邮箱可选，空值通过
        }

        if (regex.test(email)) {
            icon.classList.remove('invalid');
            icon.classList.add('valid');
            return true;
        } else {
            icon.classList.remove('valid');
            icon.classList.add('invalid');
            return false;
        }
    }

    // 表单验证事件监听
    passwordInput.addEventListener('input', function() {
        checkPasswordStrength(this.value);
        checkPasswordMatch();

        const icon = document.getElementById('passwordIcon');
        if (this.value.length >= 6) {
            icon.classList.remove('invalid');
            icon.classList.add('valid');
        } else {
            icon.classList.remove('valid');
            icon.classList.add('invalid');
        }
    });

    confirmPasswordInput.addEventListener('input', checkPasswordMatch);
    document.getElementById('username').addEventListener('input', validateUsername);
    document.getElementById('email').addEventListener('input', validateEmail);

    // 表单提交验证
    const registerForm = document.getElementById('registerForm');
    const registerBtn = document.getElementById('registerBtn');

    registerForm.addEventListener('submit', function(e) {
        e.preventDefault();

        // 验证所有必填字段
        const username = document.getElementById('username').value;
        const password = passwordInput.value;
        const confirm = confirmPasswordInput.value;
        const agreeTerms = document.getElementById('agreeTerms').checked;

        // 基本验证
        if (!username || !password || !confirm || !agreeTerms) {
            alert('请填写所有必填字段并同意服务条款');
            return false;
        }

        // 用户名格式验证
        if (!validateUsername()) {
            alert('用户名格式不正确，请使用3-20位字母、数字或下划线');
            document.getElementById('username').focus();
            return false;
        }

        // 密码强度验证
        if (password.length < 6) {
            alert('密码长度不能少于6位');
            passwordInput.focus();
            return false;
        }

        // 密码匹配验证
        if (!checkPasswordMatch()) {
            alert('两次输入的密码不一致');
            confirmPasswordInput.focus();
            return false;
        }

        // 邮箱验证（可选）
        if (!validateEmail()) {
            alert('邮箱格式不正确');
            document.getElementById('email').focus();
            return false;
        }

        // 显示加载状态
        registerBtn.innerHTML = '<i class="fas fa-spinner fa-spin"></i>注册中...';
        registerBtn.disabled = true;

        // 提交表单
        setTimeout(() => {
            this.submit();
        }, 500);
    });

    // 输入框焦点效果
    document.querySelectorAll('.form-control, .form-select').forEach(input => {
        input.addEventListener('focus', function() {
            this.parentElement.classList.add('focused');
        });

        input.addEventListener('blur', function() {
            this.parentElement.classList.remove('focused');
        });
    });

    // 角色选择效果
    const roleSelect = document.getElementById('roleSelect');
    roleSelect.addEventListener('change', function() {
        // 可以在这里添加切换效果
        console.log('选择角色:', this.value);
    });

    // 服务条款弹窗（示例）
    function showTerms() {
        alert('用户服务协议内容\n\n1. 用户注册与账户\n2. 商品购买规则\n3. 售后服务\n4. 免责声明\n\n详细内容请查看完整协议。');
    }

    function showPrivacy() {
        alert('隐私政策内容\n\n1. 信息收集与使用\n2. 信息保护措施\n3. Cookie使用说明\n4. 用户权利\n\n详细内容请查看完整隐私政策。');
    }

    // 初始化验证
    document.addEventListener('DOMContentLoaded', function() {
        // 初始检查
        validateUsername();
        validateEmail();
    });
</script>
</body>
</html>