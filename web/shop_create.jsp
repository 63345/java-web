<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.taobao.model.User" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%
    User currentUser = (User) session.getAttribute("currentUser");
    if (currentUser == null || !"SHOP".equals(currentUser.getRole())) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>店铺入驻</title>
    <link rel="stylesheet" href="https://unpkg.com/bootstrap@5.3.0/dist/css/bootstrap.min.css"
          onerror="this.onerror=null; this.href='https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css'">
    <style>
        :root {
            --primary-color: #4361ee;
            --secondary-color: #3a0ca3;
            --success-color: #2ec4b6;
            --danger-color: #e71d36;
            --light-color: #f8f9fa;
            --dark-color: #212529;
            --card-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
            --transition: all 0.3s ease;
        }

        body {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            display: flex;
            flex-direction: column;
            justify-content: center;
            padding: 20px;
        }

        .navbar {
            background: rgba(255, 255, 255, 0.95) !important;
            backdrop-filter: blur(10px);
            box-shadow: 0 2px 20px rgba(0, 0, 0, 0.1);
            border-radius: 15px;
            margin-bottom: 30px;
            padding: 10px 20px;
        }

        .navbar-brand {
            color: var(--primary-color) !important;
            font-weight: 700;
            font-size: 1.5rem;
        }

        .navbar-text {
            color: var(--dark-color) !important;
            font-weight: 500;
        }

        .btn-outline-secondary, .btn-outline-danger {
            border-width: 2px;
            font-weight: 600;
            transition: var(--transition);
        }

        .btn-outline-secondary {
            color: var(--primary-color);
            border-color: var(--primary-color);
        }

        .btn-outline-secondary:hover {
            background: var(--primary-color);
            color: white;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(67, 97, 238, 0.3);
        }

        .btn-outline-danger {
            color: var(--danger-color);
            border-color: var(--danger-color);
        }

        .btn-outline-danger:hover {
            background: var(--danger-color);
            color: white;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(231, 29, 54, 0.3);
        }

        .card {
            border: none;
            border-radius: 20px;
            box-shadow: var(--card-shadow);
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            overflow: hidden;
            animation: fadeInUp 0.6s ease-out;
        }

        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .card-header {
            background: linear-gradient(90deg, var(--primary-color), var(--secondary-color));
            color: white;
            border: none;
            padding: 25px 30px;
            border-radius: 20px 20px 0 0 !important;
        }

        .card-header h4 {
            margin: 0;
            font-weight: 700;
            font-size: 1.75rem;
        }

        .card-body {
            padding: 30px;
        }

        .form-control {
            border: 2px solid #e9ecef;
            border-radius: 12px;
            padding: 12px 18px;
            font-size: 1rem;
            transition: var(--transition);
            background: rgba(255, 255, 255, 0.9);
        }

        .form-control:focus {
            border-color: var(--primary-color);
            box-shadow: 0 0 0 0.25rem rgba(67, 97, 238, 0.25);
            background: white;
        }

        .form-label {
            font-weight: 600;
            color: var(--dark-color);
            margin-bottom: 8px;
        }

        .text-danger {
            color: var(--danger-color) !important;
        }

        .input-group {
            border-radius: 12px;
            overflow: hidden;
        }

        .input-group .form-control {
            border-radius: 12px 0 0 12px;
        }

        .input-group .btn-outline-secondary {
            border-radius: 0 12px 12px 0;
            background: var(--primary-color);
            color: white;
            border-color: var(--primary-color);
            padding: 12px 20px;
            font-weight: 600;
        }

        .input-group .btn-outline-secondary:hover {
            background: var(--secondary-color);
            transform: none;
            box-shadow: none;
        }

        .btn-primary {
            background: linear-gradient(90deg, var(--primary-color), var(--secondary-color));
            border: none;
            border-radius: 12px;
            padding: 15px 30px;
            font-weight: 700;
            font-size: 1.1rem;
            letter-spacing: 0.5px;
            transition: var(--transition);
            margin-top: 10px;
        }

        .btn-primary:hover {
            transform: translateY(-3px);
            box-shadow: 0 10px 25px rgba(67, 97, 238, 0.4);
            background: linear-gradient(90deg, var(--secondary-color), var(--primary-color));
        }

        .btn-secondary {
            background: linear-gradient(90deg, #6c757d, #5a6268);
            border: none;
            border-radius: 12px;
            padding: 15px 30px;
            font-weight: 600;
            transition: var(--transition);
            margin-top: 10px;
        }

        .btn-secondary:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(108, 117, 125, 0.3);
        }

        .d-grid {
            gap: 15px;
        }

        .alert {
            border-radius: 12px;
            border: none;
            padding: 15px 20px;
            font-weight: 500;
            margin-bottom: 25px;
            animation: shake 0.5s ease;
        }

        @keyframes shake {
            0%, 100% { transform: translateX(0); }
            25% { transform: translateX(-5px); }
            75% { transform: translateX(5px); }
        }

        .alert-danger {
            background: linear-gradient(90deg, #f8d7da, #f5c6cb);
            color: #721c24;
            box-shadow: 0 4px 12px rgba(231, 29, 54, 0.15);
        }

        .text-muted {
            font-size: 0.9rem;
            color: #6c757d !important;
        }

        /* 响应式调整 */
        @media (max-width: 768px) {
            .card-body {
                padding: 20px;
            }

            .card-header {
                padding: 20px;
            }

            .card-header h4 {
                font-size: 1.5rem;
            }

            .btn-primary, .btn-secondary {
                padding: 12px 20px;
                font-size: 1rem;
            }

            body {
                padding: 10px;
            }
        }

        /* 加载动画 */
        @keyframes pulse {
            0% { transform: scale(1); }
            50% { transform: scale(1.05); }
            100% { transform: scale(1); }
        }

        .btn:active {
            animation: pulse 0.3s ease;
        }

        /* 输入框占位符样式 */
        ::placeholder {
            color: #adb5bd;
            opacity: 1;
        }

        :-ms-input-placeholder {
            color: #adb5bd;
        }

        ::-ms-input-placeholder {
            color: #adb5bd;
        }

        /* 文件输入样式 */
        input[type="file"] {
            cursor: pointer;
        }

        input[type="file"]::-webkit-file-upload-button {
            background: linear-gradient(90deg, var(--primary-color), var(--secondary-color));
            color: white;
            border: none;
            padding: 8px 16px;
            border-radius: 8px;
            cursor: pointer;
            transition: var(--transition);
        }

        input[type="file"]::-webkit-file-upload-button:hover {
            background: linear-gradient(90deg, var(--secondary-color), var(--primary-color));
        }
    </style>
</head>
<body>
<nav class="navbar navbar-expand-lg navbar-light">
    <div class="container-fluid">
        <a class="navbar-brand" href="index.jsp">哇塞淘宝大卖场</a>
        <div class="d-flex">
            <span class="navbar-text me-3">欢迎，<%= currentUser.getUsername() %></span>
            <a href="index.jsp" class="btn btn-outline-secondary me-2">返回首页</a>
            <form method="post" action="auth" class="d-inline">
                <input type="hidden" name="action" value="logout">
                <button type="submit" class="btn btn-outline-danger">退出</button>
            </form>
        </div>
    </div>
</nav>
<div class="container">
    <div class="row justify-content-center">
        <div class="col-md-8 col-lg-6">
            <div class="card">
                <div class="card-header">
                    <h4>店铺入驻申请</h4>
                </div>
                <div class="card-body">
                    <c:if test="${param.error == '1'}">
                        <div class="alert alert-danger">店铺创建失败，请重试</div>
                    </c:if>
                    <form method="post" action="shop">
                        <input type="hidden" name="action" value="create">
                        <div class="mb-4">
                            <label class="form-label">店铺名称 <span class="text-danger">*</span></label>
                            <input type="text" name="name" class="form-control" required maxlength="100">
                        </div>
                        <div class="mb-4">
                            <label class="form-label">店铺描述 <span class="text-danger">*</span></label>
                            <textarea name="description" class="form-control" rows="5" required></textarea>
                        </div>
                        <div class="mb-4">
                            <label class="form-label">店铺Logo</label>
                            <div class="input-group">
                                <input type="text" name="logo" id="logoUrl" class="form-control" placeholder="Logo URL">
                                <input type="file" id="logoFile" class="form-control" accept="image/*">
                                <button class="btn btn-outline-secondary" type="button" onclick="uploadLogo()">上传Logo</button>
                            </div>
                            <small class="form-text text-muted mt-2 d-block">支持上传图片或输入图片URL</small>
                        </div>
                        <div class="d-grid gap-2">
                            <button type="submit" class="btn btn-primary">提交申请</button>
                            <a href="index.jsp" class="btn btn-secondary">取消</a>
                        </div>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>
<script>
    // 改进的uploadLogo函数
    function uploadLogo() {
        const fileInput = document.getElementById('logoFile');
        if (!fileInput.files.length) {
            alert('请选择文件');
            return;
        }

        const file = fileInput.files[0];

        // 验证文件类型
        const allowedTypes = ['image/jpeg', 'image/jpg', 'image/png', 'image/gif', 'image/bmp', 'image/webp'];
        if (!allowedTypes.includes(file.type)) {
            alert('请选择图片文件（支持jpg, png, gif, bmp, webp格式）');
            return;
        }

        // 验证文件大小（限制为5MB）
        if (file.size > 5 * 1024 * 1024) {
            alert('图片大小不能超过5MB');
            return;
        }

        const formData = new FormData();
        formData.append('file', file);

        // 显示上传中提示
        const uploadBtn = document.querySelector('button[onclick="uploadLogo()"]');
        const originalBtnText = uploadBtn.textContent;
        uploadBtn.textContent = '上传中...';
        uploadBtn.disabled = true;

        fetch('upload', {
            method: 'POST',
            body: formData
        })
            .then(res => {
                if (!res.ok) {
                    throw new Error('上传失败: ' + res.status);
                }
                return res.text();
            })
            .then(url => {
                if (url && url !== 'fail') {
                    document.getElementById('logoUrl').value = url;
                    alert('上传成功');
                } else {
                    alert('上传失败');
                }
            })
            .catch(err => {
                console.error('上传错误:', err);
                alert('上传失败: ' + err.message);
            })
            .finally(() => {
                // 恢复按钮状态
                uploadBtn.textContent = originalBtnText;
                uploadBtn.disabled = false;
                // 清空文件选择
                fileInput.value = '';
            });
    }
</script>
</body>
</html>