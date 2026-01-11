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
    <title>添加店铺 - 运营商后台</title>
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
            background: linear-gradient(135deg, #f5f7fa 0%, #e4e8f0 100%);
            min-height: 100vh;
            padding: 20px;
        }

        .container-wrapper {
            max-width: 900px;
            margin: 0 auto;
        }

        .header-card {
            background: white;
            border-radius: 15px 15px 0 0;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.08);
            margin-bottom: 0;
            border-bottom: 1px solid #e3e6f0;
            padding: 25px 30px;
        }

        .form-card {
            background: white;
            border-radius: 0 0 15px 15px;
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.08);
            padding: 30px;
        }

        .form-section {
            margin-bottom: 35px;
            padding-bottom: 25px;
            border-bottom: 1px solid #e3e6f0;
        }

        .form-section:last-child {
            border-bottom: none;
            margin-bottom: 0;
        }

        .section-header {
            color: var(--primary);
            font-weight: 600;
            margin-bottom: 25px;
            padding-bottom: 10px;
            border-bottom: 2px solid #e3e6f0;
            display: flex;
            align-items: center;
        }

        .section-header i {
            margin-right: 10px;
            font-size: 1.2rem;
        }

        .form-label {
            font-weight: 600;
            color: #4a5568;
            margin-bottom: 8px;
            display: flex;
            align-items: center;
        }

        .form-label .required {
            color: var(--danger);
            margin-left: 4px;
        }

        .form-control, .form-select, .form-textarea {
            border-radius: 8px;
            border: 1px solid #d1d3e2;
            padding: 10px 15px;
            transition: all 0.3s;
        }

        .form-control:focus, .form-select:focus, .form-textarea:focus {
            border-color: var(--primary);
            box-shadow: 0 0 0 0.25rem rgba(78, 115, 223, 0.25);
        }

        .form-textarea {
            resize: vertical;
            min-height: 100px;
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
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(78, 115, 223, 0.2);
        }

        .btn-submit {
            background: linear-gradient(135deg, var(--success) 0%, #17a673 100%);
            color: white;
            border: none;
            padding: 12px 30px;
        }

        .btn-submit:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 12px rgba(28, 200, 138, 0.3);
        }

        .input-group-text {
            background-color: #f8f9fc;
            border: 1px solid #d1d3e2;
            border-right: none;
            color: var(--secondary);
        }

        .status-badge {
            display: inline-flex;
            align-items: center;
            padding: 6px 15px;
            border-radius: 20px;
            font-size: 14px;
            font-weight: 500;
        }

        .status-pending {
            background-color: #fef3e2;
            color: #f59e0b;
        }

        .status-approved {
            background-color: #d1f7e5;
            color: var(--success);
        }

        .status-rejected {
            background-color: #fde8e8;
            color: var(--danger);
        }

        .info-box {
            background-color: #f0f9ff;
            border-left: 4px solid var(--info);
            padding: 15px;
            border-radius: 8px;
            margin-top: 15px;
        }

        .info-box i {
            color: var(--info);
            margin-right: 8px;
        }

        .warning-box {
            background-color: #fff7ed;
            border-left: 4px solid var(--warning);
            padding: 15px;
            border-radius: 8px;
            margin-top: 15px;
        }

        .warning-box i {
            color: var(--warning);
            margin-right: 8px;
        }

        .form-hint {
            color: #718096;
            font-size: 13px;
            margin-top: 5px;
        }

        .header-title {
            color: var(--primary);
            font-weight: 700;
            margin: 0;
        }

        .back-link {
            color: var(--primary);
            text-decoration: none;
            font-weight: 500;
            display: inline-flex;
            align-items: center;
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

            .header-card {
                padding: 20px;
            }
        }

        .user-info-box {
            background-color: #f8f9fc;
            border: 1px solid #e3e6f0;
            border-radius: 8px;
            padding: 15px;
            margin-top: 10px;
            display: none;
        }

        .user-info-box.show {
            display: block;
        }

        .user-info-icon {
            color: var(--primary);
            font-size: 20px;
        }
    </style>
</head>
<body>
<div class="container-wrapper">
    <!-- 头部卡片 -->
    <div class="header-card">
        <div class="row align-items-center">
            <div class="col-md-4">
                <a href="admin?action=shops" class="back-link">
                    <i class="fas fa-arrow-left me-2"></i>返回店铺列表
                </a>
            </div>
            <div class="col-md-4 text-center">
                <h3 class="header-title">
                    <i class="fas fa-store me-2"></i>添加新店铺
                </h3>
            </div>
            <div class="col-md-4 text-end">
                <span class="text-muted">管理员: <%= currentUser.getUsername() %></span>
            </div>
        </div>
    </div>

    <!-- 错误消息显示 -->
    <c:if test="${not empty param.error}">
        <div class="alert alert-danger alert-dismissible fade show mt-3" role="alert">
            <c:choose>
                <c:when test="${param.error == 'owner_not_found'}">
                    <i class="fas fa-exclamation-circle me-2"></i>店主用户不存在，请检查邮箱地址！
                </c:when>
                <c:when test="${param.error == 'owner_has_shop'}">
                    <i class="fas fa-exclamation-circle me-2"></i>该用户已经拥有店铺！
                </c:when>
                <c:when test="${param.error == 'admin_cannot_own_shop'}">
                    <i class="fas fa-exclamation-circle me-2"></i>管理员不能拥有店铺！
                </c:when>
                <c:when test="${param.error == 'shop_name_required'}">
                    <i class="fas fa-exclamation-circle me-2"></i>店铺名称不能为空！
                </c:when>
                <c:when test="${param.error == 'owner_email_required'}">
                    <i class="fas fa-exclamation-circle me-2"></i>店主邮箱不能为空！
                </c:when>
                <c:when test="${param.error == 'shop_add_failed'}">
                    <i class="fas fa-exclamation-circle me-2"></i>店铺添加失败，请重试！
                </c:when>
                <c:when test="${param.error == 'system_error'}">
                    <i class="fas fa-exclamation-circle me-2"></i>系统错误，请稍后重试！
                </c:when>
                <c:otherwise>
                    <i class="fas fa-exclamation-circle me-2"></i>${param.error}
                </c:otherwise>
            </c:choose>
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>

    <!-- 成功消息显示 -->
    <c:if test="${not empty param.msg}">
        <div class="alert alert-success alert-dismissible fade show mt-3" role="alert">
            <c:choose>
                <c:when test="${param.msg == 'shop_added'}">
                    <i class="fas fa-check-circle me-2"></i>店铺添加成功！
                </c:when>
            </c:choose>
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>

    <!-- 表单卡片 -->
    <div class="card form-card">
        <form id="addShopForm" method="post" action="${pageContext.request.contextPath}/admin">
            <input type="hidden" name="action" value="addShop">

            <!-- 店铺信息 -->
            <div class="form-section">
                <h5 class="section-header">
                    <i class="fas fa-store"></i>店铺信息
                </h5>

                <div class="row">
                    <div class="col-md-8 mb-3">
                        <label for="shopName" class="form-label">
                            店铺名称 <span class="required">*</span>
                        </label>
                        <div class="input-group">
                            <span class="input-group-text">
                                <i class="fas fa-signature"></i>
                            </span>
                            <input type="text" class="form-control" id="shopName" name="shopName"
                                   required placeholder="请输入店铺名称">
                        </div>
                    </div>

                    <div class="col-md-4 mb-3">
                        <label for="shopCategory" class="form-label">
                            店铺分类 <span class="required">*</span>
                        </label>
                        <select class="form-select" id="shopCategory" name="shopCategory" required>
                            <option value="">选择分类</option>
                            <option value="fashion">服装服饰</option>
                            <option value="electronics">电子产品</option>
                            <option value="home">家居用品</option>
                            <option value="beauty">美妆护肤</option>
                            <option value="food">食品饮料</option>
                            <option value="sports">运动户外</option>
                            <option value="books">图书音像</option>
                            <option value="others">其他</option>
                        </select>
                    </div>
                </div>

                <div class="mb-3">
                    <label for="shopDescription" class="form-label">店铺描述</label>
                    <textarea class="form-control form-textarea" id="shopDescription" name="shopDescription"
                              rows="4" placeholder="请输入店铺描述，让顾客了解您的店铺..."></textarea>
                    <div class="form-hint">建议描述店铺特色、主营商品等信息</div>
                </div>
            </div>

            <!-- 店主信息 -->
            <div class="form-section">
                <h5 class="section-header">
                    <i class="fas fa-user-tie"></i>店主信息
                </h5>

                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label for="ownerEmail" class="form-label">
                            店主邮箱 <span class="required">*</span>
                        </label>
                        <div class="input-group">
                            <input type="email" class="form-control" id="ownerEmail" name="ownerEmail"
                                   required placeholder="请输入店主邮箱">
                            <button class="btn btn-outline-primary" type="button" onclick="findUserByEmail()">
                                <i class="fas fa-search"></i> 查找
                            </button>
                        </div>
                        <div class="form-hint">请输入已在系统中注册的用户邮箱</div>
                    </div>

                    <div class="col-md-6 mb-3">
                        <label for="ownerPhone" class="form-label">
                            联系电话
                        </label>
                        <div class="input-group">
                            <span class="input-group-text">
                                <i class="fas fa-phone"></i>
                            </span>
                            <input type="tel" class="form-control" id="ownerPhone" name="ownerPhone"
                                   placeholder="请输入联系电话">
                        </div>
                    </div>
                </div>

                <!-- 显示查找到的用户信息 -->
                <div id="userInfoBox" class="user-info-box">
                    <div class="row align-items-center">
                        <div class="col-auto">
                            <i class="fas fa-user-circle user-info-icon"></i>
                        </div>
                        <div class="col">
                            <div class="fw-bold" id="foundUsername">未找到用户</div>
                            <div class="text-muted small">
                                用户ID: <span id="foundUserId">-</span> |
                                角色: <span id="foundUserRole">-</span>
                            </div>
                        </div>
                        <div class="col-auto">
                            <span class="badge bg-success" id="userStatusBadge" style="display: none;">已验证</span>
                        </div>
                    </div>
                </div>

                <input type="hidden" id="foundUserIdHidden" name="ownerId">

                <div class="info-box">
                    <i class="fas fa-info-circle"></i>
                    输入店主邮箱后点击"查找"按钮，系统会自动验证用户信息。确保用户已注册且不是管理员。
                </div>
            </div>

            <!-- 审核设置 -->
            <div class="form-section">
                <h5 class="section-header">
                    <i class="fas fa-clipboard-check"></i>审核设置
                </h5>

                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label for="shopStatus" class="form-label">
                            审核状态 <span class="required">*</span>
                        </label>
                        <select class="form-select" id="shopStatus" name="shopStatus" required>
                            <option value="PENDING" selected>待审核</option>
                            <option value="NORMAL">直接通过</option>
                            <option value="REJECTED">直接拒绝</option>
                        </select>
                        <div class="mt-2">
                            <span class="status-badge status-pending" id="statusBadge">
                                <i class="fas fa-clock me-1"></i> 待审核状态
                            </span>
                        </div>
                    </div>

                    <div class="col-md-6 mb-3">
                        <label for="rejectReason" class="form-label">拒绝原因</label>
                        <textarea class="form-control form-textarea" id="rejectReason" name="rejectReason"
                                  rows="2" placeholder="如果拒绝店铺申请，请填写拒绝原因..."
                                  style="display: none;"></textarea>
                        <div class="form-hint" id="rejectReasonHint">仅在拒绝时需要填写</div>
                    </div>
                </div>

                <div class="warning-box">
                    <i class="fas fa-exclamation-triangle"></i>
                    注意：直接通过的店铺将立即可以营业，店主角色会自动更新为SHOP。直接拒绝的店铺将无法申请。
                </div>
            </div>

            <!-- 表单按钮 -->
            <div class="d-flex justify-content-between mt-4 pt-4 border-top">
                <a href="admin?action=shops" class="btn btn-back">
                    <i class="fas fa-times me-2"></i>取消返回
                </a>
                <button type="submit" class="btn btn-submit" id="submitBtn" disabled>
                    <i class="fas fa-check me-2"></i>确认添加店铺
                </button>
            </div>
        </form>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
    document.addEventListener('DOMContentLoaded', function() {
        const shopStatusSelect = document.getElementById('shopStatus');
        const rejectReasonTextarea = document.getElementById('rejectReason');
        const statusBadge = document.getElementById('statusBadge');
        const rejectReasonHint = document.getElementById('rejectReasonHint');
        const submitBtn = document.getElementById('submitBtn');
        const userInfoBox = document.getElementById('userInfoBox');
        const foundUsername = document.getElementById('foundUsername');
        const foundUserId = document.getElementById('foundUserId');
        const foundUserRole = document.getElementById('foundUserRole');
        const userStatusBadge = document.getElementById('userStatusBadge');
        const foundUserIdHidden = document.getElementById('foundUserIdHidden');

        // 审核状态变化处理
        shopStatusSelect.addEventListener('change', function() {
            const status = this.value;

            // 更新状态徽章
            switch(status) {
                case 'PENDING':
                    statusBadge.className = 'status-badge status-pending';
                    statusBadge.innerHTML = '<i class="fas fa-clock me-1"></i> 待审核状态';
                    rejectReasonTextarea.style.display = 'none';
                    rejectReasonHint.textContent = '店铺创建后将进入待审核队列';
                    break;
                case 'NORMAL':
                    statusBadge.className = 'status-badge status-approved';
                    statusBadge.innerHTML = '<i class="fas fa-check-circle me-1"></i> 直接通过';
                    rejectReasonTextarea.style.display = 'none';
                    rejectReasonHint.textContent = '店铺将直接通过审核，可以立即营业';
                    break;
                case 'REJECTED':
                    statusBadge.className = 'status-badge status-rejected';
                    statusBadge.innerHTML = '<i class="fas fa-times-circle me-1"></i> 直接拒绝';
                    rejectReasonTextarea.style.display = 'block';
                    rejectReasonHint.textContent = '请填写拒绝原因（至少10个字符）';
                    break;
            }
        });

        // 根据邮箱查找用户
        window.findUserByEmail = function() {
            const email = document.getElementById('ownerEmail').value.trim();
            if (!email) {
                alert('请输入邮箱地址');
                return;
            }

            // 验证邮箱格式
            const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
            if (!emailRegex.test(email)) {
                alert('请输入有效的邮箱地址');
                return;
            }

            // 显示加载状态
            submitBtn.disabled = true;
            submitBtn.innerHTML = '<i class="fas fa-spinner fa-spin me-2"></i>正在查找...';

            fetch('admin?action=searchUsers&keyword=' + encodeURIComponent(email))
                .then(response => {
                    if (!response.ok) {
                        throw new Error('网络响应异常');
                    }
                    return response.json();
                })
                .then(users => {
                    if (users.length > 0) {
                        const user = users[0];

                        // 显示用户信息
                        foundUsername.textContent = user.username;
                        foundUserId.textContent = user.id;
                        foundUserRole.textContent = user.role;
                        foundUserIdHidden.value = user.id;

                        // 检查用户是否可以拥有店铺
                        if (user.role === 'ADMIN') {
                            userStatusBadge.className = 'badge bg-danger';
                            userStatusBadge.textContent = '管理员不能拥有店铺';
                            userInfoBox.className = 'user-info-box show alert alert-danger';
                            submitBtn.disabled = true;
                        } else {
                            userStatusBadge.className = 'badge bg-success';
                            userStatusBadge.textContent = '已验证';
                            userInfoBox.className = 'user-info-box show alert alert-success';
                            submitBtn.disabled = false;
                        }

                        userStatusBadge.style.display = 'inline-block';

                        // 如果用户有手机号，自动填充
                        if (user.phone && !document.getElementById('ownerPhone').value) {
                            document.getElementById('ownerPhone').value = user.phone;
                        }
                    } else {
                        foundUsername.textContent = '未找到用户';
                        foundUserId.textContent = '-';
                        foundUserRole.textContent = '-';
                        foundUserIdHidden.value = '';
                        userStatusBadge.style.display = 'none';
                        userInfoBox.className = 'user-info-box show alert alert-warning';
                        submitBtn.disabled = true;
                        alert('未找到该邮箱对应的用户，请先让用户注册');
                    }
                })
                .catch(error => {
                    console.error('查找用户失败:', error);
                    foundUsername.textContent = '查找失败';
                    foundUserId.textContent = '-';
                    foundUserRole.textContent = '-';
                    foundUserIdHidden.value = '';
                    userStatusBadge.style.display = 'none';
                    userInfoBox.className = 'user-info-box show alert alert-danger';
                    submitBtn.disabled = true;
                    alert('查找用户失败，请检查网络连接');
                })
                .finally(() => {
                    submitBtn.innerHTML = '<i class="fas fa-check me-2"></i>确认添加店铺';
                });
        };

        // 邮箱输入时重新验证
        document.getElementById('ownerEmail').addEventListener('blur', function() {
            const email = this.value.trim();
            if (email && email.includes('@')) {
                findUserByEmail();
            }
        });

        // 表单验证
        document.getElementById('addShopForm').addEventListener('submit', function(e) {
            const shopName = document.getElementById('shopName').value.trim();
            const ownerEmail = document.getElementById('ownerEmail').value.trim();
            const ownerId = document.getElementById('foundUserIdHidden').value;
            const shopStatus = document.getElementById('shopStatus').value;
            const rejectReason = document.getElementById('rejectReason').value;

            if (!shopName) {
                e.preventDefault();
                alert('请输入店铺名称');
                document.getElementById('shopName').focus();
                return;
            }

            if (!ownerEmail) {
                e.preventDefault();
                alert('请输入店主邮箱');
                document.getElementById('ownerEmail').focus();
                return;
            }

            if (!ownerId) {
                e.preventDefault();
                alert('请先通过邮箱查找并验证店主信息');
                return;
            }

            // 如果是拒绝状态，需要填写原因
            if (shopStatus === 'REJECTED' && (!rejectReason || rejectReason.trim().length < 10)) {
                e.preventDefault();
                alert('拒绝店铺申请需要填写拒绝原因（至少10个字符）');
                document.getElementById('rejectReason').focus();
                return;
            }

            // 防止重复提交
            submitBtn.disabled = true;
            submitBtn.innerHTML = '<i class="fas fa-spinner fa-spin me-2"></i>正在提交...';
        });
    });
</script>
</body>
</html>