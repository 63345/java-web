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
    function uploadLogo() {
        const fileInput = document.getElementById('logoFile');
        if (!fileInput.files.length) {
            alert('请选择文件');
            return;
        }
        const formData = new FormData();
        formData.append('file', fileInput.files[0]);
        fetch('upload', {
            method: 'POST',
            body: formData
        })
        .then(res => res.text())
        .then(url => {
            document.getElementById('logoUrl').value = url;
            alert('上传成功');
        })
        .catch(() => alert('上传失败'));
    }
</script>
</body>
</html>

