<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>用户注册</title>
    <link rel="stylesheet" href="https://unpkg.com/bootstrap@5.3.0/dist/css/bootstrap.min.css" 
          onerror="this.onerror=null; this.href='https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css'">
</head>
<body class="bg-light">
<div class="container mt-5">
    <div class="row justify-content-center">
        <div class="col-md-4">
            <h3 class="mb-3 text-center">注册</h3>
            <form method="post" action="auth">
                <input type="hidden" name="action" value="register"/>
                <div class="mb-3">
                    <label class="form-label">用户名</label>
                    <input type="text" name="username" class="form-control" required>
                </div>
                <div class="mb-3">
                    <label class="form-label">密码</label>
                    <input type="password" name="password" class="form-control" required>
                </div>
                <div class="mb-3">
                    <label class="form-label">邮箱</label>
                    <input type="email" name="email" class="form-control">
                </div>
                <div class="mb-3">
                    <label class="form-label">注册类型</label>
                    <select name="role" class="form-select">
                        <option value="CUSTOMER">顾客</option>
                        <option value="SHOP">店铺</option>
                    </select>
                </div>
                <div class="mb-3 text-danger">
                    ${msg}
                </div>
                <button type="submit" class="btn btn-primary w-100">注册</button>
            </form>
        </div>
    </div>
</div>
</body>
</html>



