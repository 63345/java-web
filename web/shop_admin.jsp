<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page import="com.taobao.model.User" %>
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
    <title>店铺后台</title>
    <link rel="stylesheet" href="https://unpkg.com/bootstrap@5.3.0/dist/css/bootstrap.min.css" 
          onerror="this.onerror=null; this.href='https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css'">
    <script src="https://cdn.jsdelivr.net/npm/ckeditor4@4.17.1/standard/ckeditor.js"></script>
</head>
<body>
<div class="container mt-4">
    <h3>店铺后台 - ${shop.name}</h3>
    <p>状态：${shop.status}</p>

    <div class="row">
        <div class="col-md-6">
            <h4>新增商品</h4>
            <form method="post" action="shop-admin">
                <input type="hidden" name="action" value="createProduct">
                <div class="mb-2">
                    <label>商品名称</label>
                    <input type="text" name="name" class="form-control" required>
                </div>
                <div class="mb-2">
                    <label>价格</label>
                    <input type="number" name="price" step="0.01" class="form-control" required>
                </div>
                <div class="mb-2">
                    <label>库存</label>
                    <input type="number" name="stock" class="form-control" required>
                </div>
                <div class="mb-2">
                    <label>主图 URL</label>
                    <div class="input-group">
                        <input type="text" name="mainImage" id="mainImage" class="form-control">
                        <input type="file" id="imageFile" class="form-control">
                        <button class="btn btn-outline-secondary" type="button" onclick="uploadImage()">上传</button>
                    </div>
                </div>
                <div class="mb-2">
                    <label>描述</label>
                    <textarea name="description" id="descEditor" class="form-control"></textarea>
                </div>
                <button type="submit" class="btn btn-primary">上架</button>
            </form>
        </div>
        <div class="col-md-6">
            <h4>现有商品</h4>
            <c:forEach var="p" items="${products}">
                <div class="border p-2 mb-2">
                    <strong>${p.name}</strong> ￥${p.price} 库存：${p.stock} 状态：${p.status}
                </div>
            </c:forEach>
        </div>
    </div>

    <h4 class="mt-4">订单管理</h4>
    <c:forEach var="order" items="${orders}">
        <div class="border rounded p-3 mb-3">
            <div>订单号：${order.orderNo}</div>
            <div>金额：￥${order.totalAmount}</div>
            <div>状态：${order.status}</div>
            <c:if test="${order.status == 'PAID'}">
                <form method="post" action="shop-admin" class="row g-2 mt-2">
                    <input type="hidden" name="action" value="ship">
                    <input type="hidden" name="orderNo" value="${order.orderNo}">
                    <div class="col-md-4">
                        <input type="text" name="company" class="form-control" placeholder="物流公司" required>
                    </div>
                    <div class="col-md-4">
                        <input type="text" name="trackingNo" class="form-control" placeholder="运单号" required>
                    </div>
                    <div class="col-md-4">
                        <button type="submit" class="btn btn-success">发货</button>
                    </div>
                </form>
            </c:if>
        </div>
    </c:forEach>
</div>
<script>
    CKEDITOR.replace('descEditor');
    function uploadImage() {
        const fileInput = document.getElementById('imageFile');
        if (!fileInput.files.length) {
            alert('请选择文件');
            return;
        }
        const formData = new FormData();
        formData.append('file', fileInput.files[0]);
        fetch('upload', {method: 'POST', body: formData})
            .then(res => res.text())
            .then(url => {
                document.getElementById('mainImage').value = url;
                alert('上传成功');
            }).catch(() => alert('上传失败'));
    }
</script>
</body>
</html>
</body>
</html>

