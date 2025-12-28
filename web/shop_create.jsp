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
</head>
<body>
<nav class="navbar navbar-expand-lg navbar-light bg-light">
    <div class="container-fluid">
        <a class="navbar-brand" href="index.jsp">简易淘宝</a>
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
<div class="container mt-4">
    <div class="row justify-content-center">
        <div class="col-md-8">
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
                        <div class="mb-3">
                            <label class="form-label">店铺名称 <span class="text-danger">*</span></label>
                            <input type="text" name="name" class="form-control" required maxlength="100">
                        </div>
                        <div class="mb-3">
                            <label class="form-label">店铺描述 <span class="text-danger">*</span></label>
                            <textarea name="description" class="form-control" rows="5" required></textarea>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">店铺Logo</label>
                            <div class="input-group">
                                <input type="text" name="logo" id="logoUrl" class="form-control" placeholder="Logo URL">
                                <input type="file" id="logoFile" class="form-control" accept="image/*">
                                <button class="btn btn-outline-secondary" type="button" onclick="uploadLogo()">上传Logo</button>
                            </div>
                            <small class="form-text text-muted">支持上传图片或输入图片URL</small>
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
        const originalBtnText = document.querySelector('#shop-info button[onclick="uploadLogo()"]').textContent;
        document.querySelector('#shop-info button[onclick="uploadLogo()"]').textContent = '上传中...';
        document.querySelector('#shop-info button[onclick="uploadLogo()"]').disabled = true;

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
                    // 显示预览
                    const imgPreview = document.querySelector('#shop-info img.img-thumbnail');
                    if (imgPreview) {
                        imgPreview.src = url;
                        imgPreview.style.display = 'block';
                    } else {
                        // 创建新的预览图片
                        const logoDiv = document.querySelector('#shop-info .mb-3:has(#logoUrl)');
                        if (logoDiv) {
                            const img = document.createElement('img');
                            img.src = url;
                            img.className = 'img-thumbnail mt-2';
                            img.style.maxWidth = '150px';
                            img.alt = '店铺Logo';
                            img.onerror = function() {
                                this.style.display = 'none';
                                const errorDiv = document.createElement('div');
                                errorDiv.className = 'text-danger mt-2';
                                errorDiv.textContent = '图片加载失败，请检查URL';
                                this.parentNode.insertBefore(errorDiv, this.nextSibling);
                            };
                            logoDiv.appendChild(img);
                        }
                    }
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
                document.querySelector('#shop-info button[onclick="uploadLogo()"]').textContent = originalBtnText;
                document.querySelector('#shop-info button[onclick="uploadLogo()"]').disabled = false;
                // 清空文件选择
                fileInput.value = '';
            });
    }
</script>
</body>
</html>

