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

        .logo-preview {
            width: 120px;
            height: 120px;
            border-radius: 10px;
            background: linear-gradient(135deg, #f0f4f8 0%, #dfe6f0 100%);
            border: 2px dashed #cbd5e0;
            display: flex;
            align-items: center;
            justify-content: center;
            color: #a0aec0;
            cursor: pointer;
            transition: all 0.3s;
            margin: 0 auto 15px;
            overflow: hidden;
        }

        .logo-preview:hover {
            border-color: var(--primary);
            background: linear-gradient(135deg, #e8edf7 0%, #d5def0 100%);
        }

        .logo-preview img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            display: none;
        }

        .logo-upload-text {
            text-align: center;
        }

        .logo-upload-text i {
            font-size: 30px;
            margin-bottom: 8px;
        }

        .logo-upload-text span {
            display: block;
            font-size: 14px;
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

        .category-tags {
            display: flex;
            flex-wrap: wrap;
            gap: 8px;
            margin-top: 10px;
        }

        .category-tag {
            padding: 4px 12px;
            background-color: #edf2f7;
            border-radius: 15px;
            font-size: 13px;
            cursor: pointer;
            transition: all 0.3s;
        }

        .category-tag:hover {
            background-color: #e2e8f0;
        }

        .category-tag.selected {
            background-color: var(--primary);
            color: white;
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

        .form-step {
            display: flex;
            justify-content: center;
            margin-bottom: 30px;
        }

        .step-item {
            display: flex;
            flex-direction: column;
            align-items: center;
            position: relative;
            flex: 1;
        }

        .step-number {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            background-color: #e2e8f0;
            color: #718096;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 600;
            margin-bottom: 8px;
            z-index: 1;
            transition: all 0.3s;
        }

        .step-item.active .step-number {
            background-color: var(--primary);
            color: white;
        }

        .step-item.completed .step-number {
            background-color: var(--success);
            color: white;
        }

        .step-title {
            font-size: 14px;
            color: #718096;
            text-align: center;
        }

        .step-item.active .step-title {
            color: var(--primary);
            font-weight: 600;
        }

        .step-line {
            position: absolute;
            top: 20px;
            left: 50%;
            right: -50%;
            height: 2px;
            background-color: #e2e8f0;
            z-index: 0;
        }

        .step-item:last-child .step-line {
            display: none;
        }

        .step-item.completed .step-line {
            background-color: var(--success);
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

    <!-- 步骤指示器 -->
    <div class="form-step">
        <div class="step-item active">
            <div class="step-number">1</div>
            <div class="step-title">店铺信息</div>
            <div class="step-line"></div>
        </div>
        <div class="step-item">
            <div class="step-number">2</div>
            <div class="step-title">店主信息</div>
            <div class="step-line"></div>
        </div>
        <div class="step-item">
            <div class="step-number">3</div>
            <div class="step-title">审核设置</div>
            <div class="step-line"></div>
        </div>
    </div>

    <!-- 表单卡片 -->
    <div class="card form-card">
        <form id="addShopForm" method="post" action="admin">
            <input type="hidden" name="action" value="addShop">

            <!-- 店铺信息 -->
            <div class="form-section">
                <h5 class="section-header">
                    <i class="fas fa-store"></i>店铺信息
                </h5>

                <!-- Logo上传 -->
                <div class="mb-4">
                    <label class="form-label">店铺Logo</label>
                    <div class="logo-preview" id="logoPreview" onclick="document.getElementById('logoInput').click()">
                        <div class="logo-upload-text">
                            <i class="fas fa-cloud-upload-alt"></i>
                            <span>点击上传Logo</span>
                            <small>建议尺寸: 400×400px</small>
                        </div>
                        <img id="logoImage" alt="Logo预览">
                    </div>
                    <input type="file" id="logoInput" name="logo" accept="image/*" style="display: none;"
                           onchange="previewLogo(event)">
                    <input type="hidden" id="logoUrl" name="logoUrl" value="">
                    <div class="form-hint text-center">支持 JPG, PNG, GIF 格式，最大 2MB</div>
                </div>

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
                        <div class="invalid-feedback" id="shopNameFeedback"></div>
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
                        <div class="invalid-feedback" id="categoryFeedback"></div>
                    </div>
                </div>

                <div class="mb-3">
                    <label for="shopDescription" class="form-label">店铺描述</label>
                    <textarea class="form-control form-textarea" id="shopDescription" name="shopDescription"
                              rows="4" placeholder="请输入店铺描述，让顾客了解您的店铺..."></textarea>
                    <div class="form-hint">建议描述店铺特色、主营商品等信息</div>
                </div>

                <div class="info-box">
                    <i class="fas fa-info-circle"></i>
                    店铺名称和Logo是店铺的重要标识，请认真填写和上传。
                </div>
            </div>

            <!-- 店主信息 -->
            <div class="form-section">
                <h5 class="section-header">
                    <i class="fas fa-user-tie"></i>店主信息
                </h5>

                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label for="ownerName" class="form-label">
                            店主姓名 <span class="required">*</span>
                        </label>
                        <div class="input-group">
                                <span class="input-group-text">
                                    <i class="fas fa-user"></i>
                                </span>
                            <input type="text" class="form-control" id="ownerName" name="ownerName"
                                   required placeholder="请输入店主真实姓名">
                        </div>
                        <div class="invalid-feedback" id="ownerNameFeedback"></div>
                    </div>

                    <div class="col-md-6 mb-3">
                        <label for="ownerId" class="form-label">
                            店主用户ID <span class="required">*</span>
                        </label>
                        <div class="input-group">
                                <span class="input-group-text">
                                    <i class="fas fa-id-card"></i>
                                </span>
                            <input type="text" class="form-control" id="ownerId" name="ownerId"
                                   required placeholder="请输入店主用户ID">
                            <button class="btn btn-outline-secondary" type="button" id="searchOwnerBtn">
                                <i class="fas fa-search"></i> 查找
                            </button>
                        </div>
                        <div class="form-hint">请输入已在系统中注册的用户ID</div>
                        <div class="invalid-feedback" id="ownerIdFeedback"></div>
                    </div>
                </div>

                <div class="row">
                    <div class="col-md-6 mb-3">
                        <label for="ownerEmail" class="form-label">
                            联系邮箱 <span class="required">*</span>
                        </label>
                        <div class="input-group">
                                <span class="input-group-text">
                                    <i class="fas fa-envelope"></i>
                                </span>
                            <input type="email" class="form-control" id="ownerEmail" name="ownerEmail"
                                   required placeholder="请输入联系邮箱">
                        </div>
                        <div class="invalid-feedback" id="ownerEmailFeedback"></div>
                    </div>

                    <div class="col-md-6 mb-3">
                        <label for="ownerPhone" class="form-label">
                            联系电话 <span class="required">*</span>
                        </label>
                        <div class="input-group">
                                <span class="input-group-text">
                                    <i class="fas fa-phone"></i>
                                </span>
                            <input type="tel" class="form-control" id="ownerPhone" name="ownerPhone"
                                   required placeholder="请输入联系电话">
                        </div>
                        <div class="invalid-feedback" id="ownerPhoneFeedback"></div>
                    </div>
                </div>

                <div class="info-box">
                    <i class="fas fa-info-circle"></i>
                    店主信息用于店铺管理和联系，请确保信息准确。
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
                    注意：直接通过的店铺将立即可以营业，直接拒绝的店铺将无法申请。
                </div>
            </div>

            <!-- 表单按钮 -->
            <div class="d-flex justify-content-between mt-4 pt-4 border-top">
                <a href="admin?action=shops" class="btn btn-back">
                    <i class="fas fa-times me-2"></i>取消返回
                </a>
                <button type="submit" class="btn btn-submit">
                    <i class="fas fa-check me-2"></i>确认添加店铺
                </button>
            </div>
        </form>
    </div>
</div>

<!-- 用户查找模态框 -->
<div class="modal fade" id="searchUserModal" tabindex="-1">
    <div class="modal-dialog modal-lg">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">查找用户</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body">
                <div class="mb-3">
                    <div class="input-group">
                        <input type="text" class="form-control" id="userSearchInput"
                               placeholder="输入用户名、邮箱或手机号搜索用户">
                        <button class="btn btn-primary" type="button" id="searchUserBtn">
                            <i class="fas fa-search"></i> 搜索
                        </button>
                    </div>
                </div>

                <div class="table-responsive">
                    <table class="table table-hover">
                        <thead>
                        <tr>
                            <th>用户ID</th>
                            <th>用户名</th>
                            <th>邮箱</th>
                            <th>手机</th>
                            <th>操作</th>
                        </tr>
                        </thead>
                        <tbody id="userSearchResults">
                        <tr>
                            <td colspan="5" class="text-center text-muted py-4">
                                <i class="fas fa-search fa-2x mb-3"></i><br>
                                请输入搜索条件查找用户
                            </td>
                        </tr>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script>
    document.addEventListener('DOMContentLoaded', function() {
        // 元素引用
        const form = document.getElementById('addShopForm');
        const shopNameInput = document.getElementById('shopName');
        const shopCategorySelect = document.getElementById('shopCategory');
        const ownerNameInput = document.getElementById('ownerName');
        const ownerIdInput = document.getElementById('ownerId');
        const ownerEmailInput = document.getElementById('ownerEmail');
        const ownerPhoneInput = document.getElementById('ownerPhone');
        const shopStatusSelect = document.getElementById('shopStatus');
        const rejectReasonTextarea = document.getElementById('rejectReason');
        const statusBadge = document.getElementById('statusBadge');
        const searchOwnerBtn = document.getElementById('searchOwnerBtn');
        const searchUserModal = new bootstrap.Modal(document.getElementById('searchUserModal'));

        // 步骤指示器更新
        function updateSteps() {
            const steps = document.querySelectorAll('.step-item');
            steps.forEach((step, index) => {
                step.classList.remove('active', 'completed');
                if (index === 0) {
                    step.classList.add('active');
                } else if (index < 3) {
                    step.classList.add('completed');
                }
            });
        }

        // Logo预览
        function previewLogo(event) {
            const input = event.target;
            const preview = document.getElementById('logoImage');
            const logoPreview = document.getElementById('logoPreview');
            const uploadText = logoPreview.querySelector('.logo-upload-text');

            if (input.files && input.files[0]) {
                const file = input.files[0];

                // 文件大小检查（2MB）
                if (file.size > 2 * 1024 * 1024) {
                    alert('文件大小不能超过2MB');
                    input.value = '';
                    return;
                }

                // 文件类型检查
                if (!file.type.match('image.*')) {
                    alert('请选择图片文件');
                    input.value = '';
                    return;
                }

                const reader = new FileReader();
                reader.onload = function(e) {
                    preview.src = e.target.result;
                    preview.style.display = 'block';
                    uploadText.style.display = 'none';
                    // 这里可以添加上传到服务器的代码
                    // 模拟上传成功，设置logoUrl
                    document.getElementById('logoUrl').value = e.target.result;
                };
                reader.readAsDataURL(file);
            }
        }

        // 审核状态变化处理
        shopStatusSelect.addEventListener('change', function() {
            const status = this.value;
            const rejectReasonHint = document.getElementById('rejectReasonHint');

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

        // 查找用户按钮点击
        searchOwnerBtn.addEventListener('click', function() {
            searchUserModal.show();
        });

        // 用户搜索功能
        document.getElementById('searchUserBtn').addEventListener('click', function() {
            const searchInput = document.getElementById('userSearchInput').value.trim();
            const resultsTable = document.getElementById('userSearchResults');

            if (!searchInput) {
                alert('请输入搜索条件');
                return;
            }

            // 显示加载状态
            resultsTable.innerHTML = `
                    <tr>
                        <td colspan="5" class="text-center py-4">
                            <i class="fas fa-spinner fa-spin fa-2x"></i><br>
                            <span class="text-muted mt-2">正在搜索用户...</span>
                        </td>
                    </tr>
                `;

            // 模拟AJAX搜索（实际项目中需要替换为真实的API调用）
            setTimeout(() => {
                // 模拟搜索结果
                const mockUsers = [
                    { id: 1001, username: '张三', email: 'zhangsan@example.com', phone: '13800138001' },
                    { id: 1002, username: '李四', email: 'lisi@example.com', phone: '13800138002' },
                    { id: 1003, username: '王五', email: 'wangwu@example.com', phone: '13800138003' }
                ];

                if (mockUsers.length === 0) {
                    resultsTable.innerHTML = `
                            <tr>
                                <td colspan="5" class="text-center text-muted py-4">
                                    <i class="fas fa-search fa-2x mb-3"></i><br>
                                    没有找到匹配的用户
                                </td>
                            </tr>
                        `;
                } else {
                    let html = '';
                    mockUsers.forEach(user => {
                        html += `
                                <tr>
                                    <td>${user.id}</td>
                                    <td>${user.username}</td>
                                    <td>${user.email}</td>
                                    <td>${user.phone}</td>
                                    <td>
                                        <button class="btn btn-sm btn-primary" onclick="selectUser(${user.id}, '${user.username}', '${user.email}', '${user.phone}')">
                                            <i class="fas fa-check"></i> 选择
                                        </button>
                                    </td>
                                </tr>
                            `;
                    });
                    resultsTable.innerHTML = html;
                }
            }, 1000);
        });

        // 选择用户函数（需要在全局作用域中）
        window.selectUser = function(userId, username, email, phone) {
            ownerIdInput.value = userId;
            ownerNameInput.value = username;
            ownerEmailInput.value = email;
            ownerPhoneInput.value = phone;
            searchUserModal.hide();

            // 验证所有者ID是否存在（实际项目中需要服务器端验证）
            validateOwnerId(userId);
        };

        // 验证所有者ID
        function validateOwnerId(ownerId) {
            // 这里应该发起AJAX请求验证用户是否存在
            // 现在只是简单验证
            if (ownerId && ownerId.length > 0) {
                ownerIdInput.classList.remove('is-invalid');
                return true;
            }
            return false;
        }

        // 手机号码验证
        ownerPhoneInput.addEventListener('blur', function() {
            const phone = this.value.trim();
            const feedback = document.getElementById('ownerPhoneFeedback');

            if (!/^1[3-9]\d{9}$/.test(phone)) {
                this.classList.add('is-invalid');
                feedback.textContent = '请输入有效的11位手机号码';
            } else {
                this.classList.remove('is-invalid');
            }
        });

        // 邮箱验证
        ownerEmailInput.addEventListener('blur', function() {
            const email = this.value.trim();
            const feedback = document.getElementById('ownerEmailFeedback');
            const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;

            if (!emailRegex.test(email)) {
                this.classList.add('is-invalid');
                feedback.textContent = '请输入有效的邮箱地址';
            } else {
                this.classList.remove('is-invalid');
            }
        });

        // 表单提交验证
        form.addEventListener('submit', function(e) {
            e.preventDefault();

            let isValid = true;

            // 验证店铺名称
            if (!shopNameInput.value.trim()) {
                shopNameInput.classList.add('is-invalid');
                isValid = false;
            }

            // 验证店铺分类
            if (!shopCategorySelect.value) {
                shopCategorySelect.classList.add('is-invalid');
                isValid = false;
            }

            // 验证店主姓名
            if (!ownerNameInput.value.trim()) {
                ownerNameInput.classList.add('is-invalid');
                isValid = false;
            }

            // 验证店主ID
            if (!ownerIdInput.value.trim() || !validateOwnerId(ownerIdInput.value)) {
                ownerIdInput.classList.add('is-invalid');
                isValid = false;
            }

            // 验证邮箱
            const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
            if (!emailRegex.test(ownerEmailInput.value)) {
                ownerEmailInput.classList.add('is-invalid');
                isValid = false;
            }

            // 验证手机
            if (!/^1[3-9]\d{9}$/.test(ownerPhoneInput.value)) {
                ownerPhoneInput.classList.add('is-invalid');
                isValid = false;
            }

            // 如果是拒绝状态，需要验证拒绝原因
            if (shopStatusSelect.value === 'REJECTED' && rejectReasonTextarea.value.trim().length < 10) {
                rejectReasonTextarea.classList.add('is-invalid');
                isValid = false;
            }

            if (isValid) {
                if (confirm('确定要添加这个店铺吗？')) {
                    // 显示加载状态
                    const submitBtn = form.querySelector('button[type="submit"]');
                    const originalText = submitBtn.innerHTML;
                    submitBtn.innerHTML = '<i class="fas fa-spinner fa-spin me-2"></i>正在创建店铺...';
                    submitBtn.disabled = true;

                    // 这里可以添加实际的表单提交逻辑
                    // 对于文件上传，需要使用FormData
                    setTimeout(() => {
                        // 创建FormData对象（如果有文件上传）
                        const formData = new FormData(form);

                        // 模拟提交（实际项目中需要替换为真实的AJAX提交）
                        console.log('提交数据:', Object.fromEntries(formData));

                        // 显示成功消息
                        alert('店铺创建成功！');

                        // 跳转到店铺列表
                        window.location.href = 'admin?action=shops';
                    }, 1500);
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
        const inputs = form.querySelectorAll('input, select, textarea');
        inputs.forEach(input => {
            input.addEventListener('input', function() {
                this.classList.remove('is-invalid');
            });
        });

        // 初始化
        updateSteps();
    });
</script>
</body>
</html>