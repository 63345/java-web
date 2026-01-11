<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page import="com.taobao.model.User" %>
<%
    User currentUser = (User) session.getAttribute("currentUser");
    if (currentUser == null || !"ADMIN".equals(currentUser.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>添加顾客 - 运营商后台</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <style>
        :root {
            --primary: #4e73df;
            --success: #1cc88a;
            --info: #36b9cc;
            --warning: #f6c23e;
            --danger: #e74a3b;
            --secondary: #858796;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
            min-height: 100vh;
            padding: 20px;
        }

        .container-wrapper {
            max-width: 800px;
            margin: 0 auto;
        }

        .header-card {
            background: white;
            border-radius: 15px 15px 0 0;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
            margin-bottom: 0;
            border-bottom: 1px solid #e3e6f0;
        }

        .form-card {
            background: white;
            border-radius: 0 0 15px 15px;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
            padding: 30px;
        }

        .header-title {
            color: var(--primary);
            font-weight: 700;
            margin: 0;
        }

        .form-section {
            margin-bottom: 30px;
            padding-bottom: 20px;
            border-bottom: 1px solid #e3e6f0;
        }

        .form-section:last-child {
            border-bottom: none;
            margin-bottom: 0;
        }

        .form-label {
            font-weight: 600;
            color: #4a4a4a;
            margin-bottom: 8px;
        }

        .form-control, .form-select {
            border-radius: 8px;
            border: 1px solid #d1d3e2;
            padding: 10px 15px;
            transition: all 0.3s;
        }

        .form-control:focus, .form-select:focus {
            border-color: var(--primary);
            box-shadow: 0 0 0 0.25rem rgba(78, 115, 223, 0.25);
        }

        .btn {
            border-radius: 8px;
            padding: 10px 25px;
            font-weight: 500;
            transition: all 0.3s;
        }

        .btn-back {
            background-color: #f8f9fc;
            color: var(--primary);
            border: 1px solid var(--primary);
        }

        .btn-back:hover {
            background-color: var(--primary);
            color: white;
        }

        .btn-submit {
            background-color: var(--success);
            color: white;
            border: none;
        }

        .btn-submit:hover {
            background-color: #17a673;
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(28, 200, 138, 0.3);
        }

        .input-group-text {
            background-color: #f8f9fc;
            border: 1px solid #d1d3e2;
            border-right: none;
        }

        .input-with-icon .form-control {
            border-left: none;
        }

        .info-box {
            background-color: #f8f9fc;
            border-left: 4px solid var(--primary);
            padding: 15px;
            border-radius: 5px;
            margin-top: 10px;
        }

        .info-box i {
            color: var(--primary);
            margin-right: 8px;
        }

        .password-strength {
            height: 5px;
            background-color: #eee;
            border-radius: 3px;
            margin-top: 5px;
            overflow: hidden;
        }

        .password-strength-bar {
            height: 100%;
            width: 0%;
            transition: width 0.3s;
        }

        .strength-weak {
            background-color: #e74a3b;
        }

        .strength-medium {
            background-color: #f6c23e;
        }

        .strength-strong {
            background-color: #1cc88a;
        }

        .avatar-preview {
            width: 100px;
            height: 100px;
            border-radius: 50%;
            background: linear-gradient(135deg, var(--primary), var(--info));
            color: white;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 40px;
            font-weight: bold;
            margin: 0 auto 20px;
        }

        .status-badge {
            display: inline-flex;
            align-items: center;
            padding: 5px 12px;
            border-radius: 20px;
            font-size: 14px;
            font-weight: 500;
        }

        .status-active {
            background-color: #d1f7e5;
            color: var(--success);
        }

        .status-inactive {
            background-color: #fde8e8;
            color: var(--danger);
        }

        .required-star {
            color: var(--danger);
        }

        .back-link {
            color: var(--primary);
            text-decoration: none;
            font-weight: 500;
        }

        .back-link:hover {
            color: #224abe;
        }

        @media (max-width: 768px) {
            body {
                padding: 10px;
            }

            .form-card {
                padding: 20px;
            }
        }
    </style>
</head>
<body>
<div class="container-wrapper">
    <!-- 头部卡片 -->
    <div class="card header-card">
        <div class="card-body">
            <div class="row align-items-center">
                <div class="col-auto">
                    <a href="admin?action=customers" class="back-link">
                        <i class="fas fa-arrow-left me-2"></i>返回顾客列表
                    </a>
                </div>
                <div class="col text-center">
                    <h3 class="header-title">
                        <i class="fas fa-user-plus me-2"></i>添加新顾客
                    </h3>
                </div>
                <div class="col-auto">
                    <span class="text-muted">管理员: <%= currentUser.getUsername() %></span>
                </div>
            </div>
        </div>
    </div>

    <!-- 表单卡片 -->
    <div class="card form-card">
        <form id="addCustomerForm" method="post" action="${pageContext.request.contextPath}/admin">
            <input type="hidden" name="action" value="addCustomer">

            <!-- 用户基本信息 -->
            <div class="form-section">
                <h5 class="mb-4">
                    <i class="fas fa-user-circle me-2 text-primary"></i>基本信息
                </h5>

                <!-- 头像预览 -->
                <div class="avatar-preview" id="avatarPreview">
                    <i class="fas fa-user"></i>
                </div>

                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label for="username" class="form-label">
                            用户名 <span class="required-star">*</span>
                        </label>
                        <div class="input-group input-with-icon">
                                <span class="input-group-text">
                                    <i class="fas fa-user"></i>
                                </span>
                            <input type="text" class="form-control" id="username" name="username"
                                   required placeholder="请输入用户名（3-20个字符）">
                        </div>
                        <small class="text-muted">用户名必须是3-20个字符，只能包含字母、数字和下划线</small>
                        <div class="invalid-feedback" id="usernameFeedback"></div>
                    </div>

                    <div class="col-md-6 mb-3">
                        <label for="email" class="form-label">
                            邮箱地址 <span class="required-star">*</span>
                        </label>
                        <div class="input-group input-with-icon">
                                <span class="input-group-text">
                                    <i class="fas fa-envelope"></i>
                                </span>
                            <input type="email" class="form-control" id="email" name="email"
                                   required placeholder="请输入邮箱地址">
                        </div>
                        <small class="text-muted">请输入有效的邮箱地址，用于接收系统通知</small>
                        <div class="invalid-feedback" id="emailFeedback"></div>
                    </div>
                </div>
            </div>

            <!-- 安全设置 -->
            <div class="form-section">
                <h5 class="mb-4">
                    <i class="fas fa-lock me-2 text-primary"></i>安全设置
                </h5>

                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label for="password" class="form-label">
                            密码 <span class="required-star">*</span>
                        </label>
                        <div class="input-group input-with-icon">
                                <span class="input-group-text">
                                    <i class="fas fa-key"></i>
                                </span>
                            <input type="password" class="form-control" id="password" name="password"
                                   required placeholder="请输入密码（至少6位）">
                            <button class="btn btn-outline-secondary" type="button" id="togglePassword">
                                <i class="fas fa-eye"></i>
                            </button>
                        </div>
                        <div class="password-strength" id="passwordStrength">
                            <div class="password-strength-bar" id="passwordStrengthBar"></div>
                        </div>
                        <small class="text-muted">密码强度：<span id="strengthText">未输入</span></small>
                        <div class="invalid-feedback" id="passwordFeedback"></div>
                    </div>

                    <div class="col-md-6 mb-3">
                        <label for="confirmPassword" class="form-label">
                            确认密码 <span class="required-star">*</span>
                        </label>
                        <div class="input-group input-with-icon">
                                <span class="input-group-text">
                                    <i class="fas fa-key"></i>
                                </span>
                            <input type="password" class="form-control" id="confirmPassword" name="confirmPassword"
                                   required placeholder="请再次输入密码">
                        </div>
                        <div class="invalid-feedback" id="confirmPasswordFeedback"></div>
                    </div>
                </div>
            </div>

            <!-- 联系方式 -->
            <div class="form-section">
                <h5 class="mb-4">
                    <i class="fas fa-phone me-2 text-primary"></i>联系方式
                </h5>

                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label for="phone" class="form-label">手机号码</label>
                        <div class="input-group input-with-icon">
                                <span class="input-group-text">
                                    <i class="fas fa-mobile-alt"></i>
                                </span>
                            <input type="tel" class="form-control" id="phone" name="phone"
                                   placeholder="请输入11位手机号码">
                        </div>
                        <small class="text-muted">用于订单通知和账户安全验证</small>
                        <div class="invalid-feedback" id="phoneFeedback"></div>
                    </div>
                </div>
            </div>

            <!-- 账户设置 -->
            <div class="form-section">
                <h5 class="mb-4">
                    <i class="fas fa-cog me-2 text-primary"></i>账户设置
                </h5>

                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label for="status" class="form-label">账户状态</label>
                        <select class="form-select" id="status" name="status" required>
                            <option value="1" selected>激活账户</option>
                            <option value="0">禁用账户</option>
                        </select>
                        <div class="mt-2">
                                <span class="status-badge status-active" id="statusBadge">
                                    <i class="fas fa-check-circle me-1"></i> 激活状态
                                </span>
                        </div>
                    </div>

                    <div class="col-md-6 mb-3">
                        <label class="form-label">用户角色</label>
                        <div class="form-control bg-light">
                            <i class="fas fa-user-tag me-2 text-primary"></i>
                            <span>顾客 (CUSTOMER)</span>
                            <input type="hidden" name="role" value="CUSTOMER">
                        </div>
                        <small class="text-muted">新用户默认角色为顾客</small>
                    </div>
                </div>
            </div>

            <!-- 信息提示 -->
            <div class="info-box mb-4">
                <i class="fas fa-info-circle"></i>
                添加用户后，系统会自动发送欢迎邮件到用户邮箱，并通知用户可以开始使用系统。
            </div>

            <!-- 表单按钮 -->
            <div class="d-flex justify-content-between mt-4 pt-3 border-top">
                <a href="admin?action=customers" class="btn btn-back">
                    <i class="fas fa-times me-2"></i>取消返回
                </a>
                <button type="submit" class="btn btn-submit">
                    <i class="fas fa-check me-2"></i>确认添加
                </button>
            </div>
        </form>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
    document.addEventListener('DOMContentLoaded', function() {
        // 元素引用
        const form = document.getElementById('addCustomerForm');
        const usernameInput = document.getElementById('username');
        const emailInput = document.getElementById('email');
        const passwordInput = document.getElementById('password');
        const confirmPasswordInput = document.getElementById('confirmPassword');
        const phoneInput = document.getElementById('phone');
        const statusSelect = document.getElementById('status');
        const statusBadge = document.getElementById('statusBadge');
        const togglePasswordBtn = document.getElementById('togglePassword');
        const passwordStrengthBar = document.getElementById('passwordStrengthBar');
        const strengthText = document.getElementById('strengthText');
        const avatarPreview = document.getElementById('avatarPreview');

        // 切换密码显示/隐藏
        togglePasswordBtn.addEventListener('click', function() {
            const type = passwordInput.getAttribute('type') === 'password' ? 'text' : 'password';
            passwordInput.setAttribute('type', type);
            this.querySelector('i').classList.toggle('fa-eye');
            this.querySelector('i').classList.toggle('fa-eye-slash');
        });

        // 实时密码强度检测
        passwordInput.addEventListener('input', function() {
            const password = this.value;
            let strength = 0;

            // 长度检查
            if (password.length >= 6) strength += 1;
            if (password.length >= 8) strength += 1;

            // 包含数字
            if (/\d/.test(password)) strength += 1;

            // 包含小写字母
            if (/[a-z]/.test(password)) strength += 1;

            // 包含大写字母
            if (/[A-Z]/.test(password)) strength += 1;

            // 包含特殊字符
            if (/[^A-Za-z0-9]/.test(password)) strength += 1;

            // 更新UI
            let width = 0;
            let text = '';
            let className = '';

            if (password.length === 0) {
                width = 0;
                text = '未输入';
            } else if (strength <= 2) {
                width = 33;
                text = '弱';
                className = 'strength-weak';
            } else if (strength <= 4) {
                width = 66;
                text = '中';
                className = 'strength-medium';
            } else {
                width = 100;
                text = '强';
                className = 'strength-strong';
            }

            passwordStrengthBar.style.width = width + '%';
            passwordStrengthBar.className = 'password-strength-bar ' + className;
            strengthText.textContent = text;
        });

        // 用户名输入时更新头像
        usernameInput.addEventListener('input', function() {
            const username = this.value.trim();
            if (username.length > 0) {
                const firstLetter = username.charAt(0).toUpperCase();
                avatarPreview.innerHTML = firstLetter;
            } else {
                avatarPreview.innerHTML = '<i class="fas fa-user"></i>';
            }
        });

        // 状态选择变化
        statusSelect.addEventListener('change', function() {
            const isActive = this.value === '1';
            if (isActive) {
                statusBadge.className = 'status-badge status-active';
                statusBadge.innerHTML = '<i class="fas fa-check-circle me-1"></i> 激活状态';
            } else {
                statusBadge.className = 'status-badge status-inactive';
                statusBadge.innerHTML = '<i class="fas fa-times-circle me-1"></i> 禁用状态';
            }
        });

        // 用户名验证
        usernameInput.addEventListener('blur', function() {
            const username = this.value.trim();
            const feedback = document.getElementById('usernameFeedback');

            if (username.length < 3) {
                this.classList.add('is-invalid');
                feedback.textContent = '用户名至少需要3个字符';
            } else if (username.length > 20) {
                this.classList.add('is-invalid');
                feedback.textContent = '用户名不能超过20个字符';
            } else if (!/^[a-zA-Z0-9_]+$/.test(username)) {
                this.classList.add('is-invalid');
                feedback.textContent = '用户名只能包含字母、数字和下划线';
            } else {
                this.classList.remove('is-invalid');
            }
        });

        // 邮箱验证
        emailInput.addEventListener('blur', function() {
            const email = this.value.trim();
            const feedback = document.getElementById('emailFeedback');
            const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;

            if (!emailRegex.test(email)) {
                this.classList.add('is-invalid');
                feedback.textContent = '请输入有效的邮箱地址';
            } else {
                this.classList.remove('is-invalid');
            }
        });

        // 手机号码验证
        phoneInput.addEventListener('blur', function() {
            const phone = this.value.trim();
            const feedback = document.getElementById('phoneFeedback');

            if (phone && !/^1[3-9]\d{9}$/.test(phone)) {
                this.classList.add('is-invalid');
                feedback.textContent = '请输入有效的11位手机号码';
            } else {
                this.classList.remove('is-invalid');
            }
        });

        // 确认密码验证
        confirmPasswordInput.addEventListener('input', function() {
            const password = passwordInput.value;
            const confirmPassword = this.value;
            const feedback = document.getElementById('confirmPasswordFeedback');

            if (confirmPassword !== password) {
                this.classList.add('is-invalid');
                feedback.textContent = '两次输入的密码不一致';
            } else {
                this.classList.remove('is-invalid');
            }
        });

        // 表单提交验证
        form.addEventListener('submit', function(e) {
            e.preventDefault();

            // 验证所有字段
            let isValid = true;

            // 用户名验证
            const username = usernameInput.value.trim();
            if (username.length < 3 || username.length > 20 || !/^[a-zA-Z0-9_]+$/.test(username)) {
                usernameInput.classList.add('is-invalid');
                isValid = false;
            }

            // 邮箱验证
            const email = emailInput.value.trim();
            const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
            if (!emailRegex.test(email)) {
                emailInput.classList.add('is-invalid');
                isValid = false;
            }

            // 密码验证
            const password = passwordInput.value;
            if (password.length < 6) {
                passwordInput.classList.add('is-invalid');
                document.getElementById('passwordFeedback').textContent = '密码至少需要6个字符';
                isValid = false;
            }

            // 确认密码验证
            const confirmPassword = confirmPasswordInput.value;
            if (confirmPassword !== password) {
                confirmPasswordInput.classList.add('is-invalid');
                isValid = false;
            }

            // 手机号码验证（可选）
            const phone = phoneInput.value.trim();
            if (phone && !/^1[3-9]\d{9}$/.test(phone)) {
                phoneInput.classList.add('is-invalid');
                isValid = false;
            }

            if (isValid) {
                if (confirm('确定要添加这个顾客吗？')) {
                    // 显示加载状态
                    const submitBtn = form.querySelector('button[type="submit"]');
                    const originalText = submitBtn.innerHTML;
                    submitBtn.innerHTML = '<i class="fas fa-spinner fa-spin me-2"></i>正在添加...';
                    submitBtn.disabled = true;

                    // 提交表单
                    setTimeout(() => {
                        form.submit();
                    }, 500);
                }
            } else {
                // 滚动到第一个错误字段
                const firstInvalid = form.querySelector('.is-invalid');
                if (firstInvalid) {
                    firstInvalid.scrollIntoView({ behavior: 'smooth', block: 'center' });
                    firstInvalid.focus();
                }
            }
        });

        // 输入时自动移除错误状态
        const inputs = [usernameInput, emailInput, passwordInput, confirmPasswordInput, phoneInput];
        inputs.forEach(input => {
            input.addEventListener('input', function() {
                this.classList.remove('is-invalid');
            });
        });
    });
</script>
</body>
</html>