<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<div class="container-fluid">
    <!-- 消息提示 -->
    <c:if test="${not empty param.success}">
        <div class="alert alert-success alert-dismissible fade show" role="alert">
            <c:choose>
                <c:when test="${param.success == 'customer_added'}">
                    <i class="fas fa-check-circle me-2"></i>顾客添加成功！
                </c:when>
                <c:when test="${param.success == 'shop_added'}">
                    <i class="fas fa-check-circle me-2"></i>店铺添加成功！
                </c:when>
                <c:when test="${param.success == 'user_deleted'}">
                    <i class="fas fa-check-circle me-2"></i>顾客删除成功！
                </c:when>
                <c:when test="${param.success == 'shop_deleted'}">
                    <i class="fas fa-check-circle me-2"></i>店铺删除成功！
                </c:when>
            </c:choose>
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>

    <c:if test="${not empty param.error}">
        <div class="alert alert-danger alert-dismissible fade show" role="alert">
            <c:choose>
                <c:when test="${param.error == 'user_delete_failed'}">
                    <i class="fas fa-exclamation-circle me-2"></i>顾客删除失败，请重试！
                </c:when>
                <c:when test="${param.error == 'shop_delete_failed'}">
                    <i class="fas fa-exclamation-circle me-2"></i>店铺删除失败，请重试！
                </c:when>
                <c:when test="${param.error == 'system_error'}">
                    <i class="fas fa-exclamation-circle me-2"></i>系统错误，请稍后重试！
                </c:when>
                <c:when test="${param.error == 'customer_add_failed'}">
                    <i class="fas fa-exclamation-circle me-2"></i>顾客添加失败，请重试！
                </c:when>
                <c:when test="${param.error == 'shop_add_failed'}">
                    <i class="fas fa-exclamation-circle me-2"></i>店铺添加失败，请重试！
                </c:when>
                <c:when test="${param.error == 'owner_not_found'}">
                    <i class="fas fa-exclamation-circle me-2"></i>店主用户不存在，请检查邮箱地址！
                </c:when>
                <c:when test="${param.error == 'owner_has_shop'}">
                    <i class="fas fa-exclamation-circle me-2"></i>该用户已经拥有店铺！
                </c:when>
            </c:choose>
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>

    <!-- 页面标题和搜索 -->
    <div class="page-header mb-4">
        <div class="row align-items-center">
            <div class="col">
                <h4><i class="fas fa-users me-2"></i>顾客管理</h4>
                <p class="text-muted mb-0">管理系统中的所有顾客，包括启用、禁用、删除等操作</p>
            </div>
            <div class="col-auto">
                <div class="input-group search-box">
                    <input type="text" class="form-control" id="searchKeyword"
                           placeholder="搜索用户名/邮箱/手机" value="${param.keyword}">
                    <button class="btn btn-outline-primary" type="button" onclick="searchCustomers()">
                        <i class="fas fa-search"></i>
                    </button>
                </div>
            </div>
        </div>
    </div>

    <!-- 统计卡片 -->
    <div class="row mb-4">
        <div class="col-xl-3 col-md-6 mb-4">
            <div class="card border-left-primary shadow h-100 py-2">
                <div class="card-body">
                    <div class="row no-gutters align-items-center">
                        <div class="col mr-2">
                            <div class="text-xs font-weight-bold text-primary text-uppercase mb-1">总顾客数</div>
                            <div class="h5 mb-0 font-weight-bold text-gray-800">${stats.totalCustomers}</div>
                            <div class="mt-2 mb-0 text-muted text-xs">
                                <span class="text-muted">CUSTOMER: ${stats.CUSTOMERCount}</span>
                            </div>
                        </div>
                        <div class="col-auto">
                            <i class="fas fa-users fa-2x text-gray-300"></i>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="col-xl-3 col-md-6 mb-4">
            <div class="card border-left-success shadow h-100 py-2">
                <div class="card-body">
                    <div class="row no-gutters align-items-center">
                        <div class="col mr-2">
                            <div class="text-xs font-weight-bold text-success text-uppercase mb-1">活跃顾客</div>
                            <div class="h5 mb-0 font-weight-bold text-gray-800">${stats.activeCustomers}</div>
                            <div class="mt-2 mb-0 text-muted text-xs">
                                <span class="text-success">占比:
                                    <fmt:formatNumber value="${stats.totalCustomers > 0 ? (stats.activeCustomers * 100 / stats.totalCustomers) : 0}" pattern="#,##0" />%
                                </span>
                            </div>
                        </div>
                        <div class="col-auto">
                            <i class="fas fa-user-check fa-2x text-gray-300"></i>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="col-xl-3 col-md-6 mb-4">
            <div class="card border-left-danger shadow h-100 py-2">
                <div class="card-body">
                    <div class="row no-gutters align-items-center">
                        <div class="col mr-2">
                            <div class="text-xs font-weight-bold text-danger text-uppercase mb-1">禁用顾客</div>
                            <div class="h5 mb-0 font-weight-bold text-gray-800">${stats.inactiveCustomers}</div>
                            <div class="mt-2 mb-0 text-muted text-xs">
                                <span class="text-danger">占比:
                                    <fmt:formatNumber value="${stats.totalCustomers > 0 ? (stats.inactiveCustomers * 100 / stats.totalCustomers) : 0}" pattern="#,##0" />%
                                </span>
                            </div>
                        </div>
                        <div class="col-auto">
                            <i class="fas fa-user-times fa-2x text-gray-300"></i>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="col-xl-3 col-md-6 mb-4">
            <div class="card border-left-warning shadow h-100 py-2">
                <div class="card-body">
                    <div class="row no-gutters align-items-center">
                        <div class="col mr-2">
                            <div class="text-xs font-weight-bold text-warning text-uppercase mb-1">总消费额</div>
                            <div class="h5 mb-0 font-weight-bold text-gray-800">￥<fmt:formatNumber value="${stats.totalOrderAmount}" pattern="#,##0.00"/></div>
                            <div class="mt-2 mb-0 text-muted text-xs">
                                <span class="text-warning">人均:
                                    ￥<fmt:formatNumber value="${stats.totalCustomers > 0 ? (stats.totalAmount / stats.totalCustomers) : 0}" pattern="#,##0.00"/>
                                </span>
                            </div>
                        </div>
                        <div class="col-auto">
                            <i class="fas fa-dollar-sign fa-2x text-gray-300"></i>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- 筛选标签 -->
    <div class="filter-tabs mb-4">
        <div class="btn-group" role="group">
            <a href="admin?action=customers" class="btn ${empty param.status ? 'btn-primary' : 'btn-outline-primary'}">
                <i class="fas fa-th me-1"></i>全部
            </a>
            <a href="admin?action=customers&status=active" class="btn ${param.status == 'active' ? 'btn-success' : 'btn-outline-success'}">
                <i class="fas fa-user-check me-1"></i>活跃
            </a>
            <a href="admin?action=customers&status=inactive" class="btn ${param.status == 'inactive' ? 'btn-danger' : 'btn-outline-danger'}">
                <i class="fas fa-user-times me-1"></i>禁用
            </a>
            <a href="admin?action=addCustomer" class="btn btn-outline-primary">
                <i class="fas fa-user-plus me-1"></i>添加顾客
            </a>
        </div>
    </div>

    <!-- 顾客列表 -->
    <div class="card shadow">
        <div class="card-header py-3 d-flex flex-row align-items-center justify-content-between">
            <h6 class="m-0 font-weight-bold text-primary">
                <i class="fas fa-list me-1"></i>顾客列表
                <span class="text-muted fw-normal ms-2">(共 ${totalCount} 位顾客)</span>
            </h6>
            <div class="text-muted">
                第 ${page} / ${totalPages} 页
            </div>
        </div>

        <div class="card-body p-0">
            <c:if test="${empty customers}">
                <div class="empty-state">
                    <i class="fas fa-users"></i>
                    <h5 class="mt-3">暂无顾客数据</h5>
                    <p class="text-muted">暂时没有找到符合条件的顾客</p>
                </div>
            </c:if>

            <c:if test="${not empty customers}">
                <div class="table-responsive">
                    <table class="table table-hover mb-0">
                        <thead>
                        <tr>
                            <th width="80">用户ID</th>
                            <th>用户名</th>
                            <th>联系方式</th>
                            <th>角色</th>
                            <th>状态</th>
                            <th>消费统计</th>
                            <th>注册时间</th>
                            <th width="180">操作</th>
                        </tr>
                        </thead>
                        <tbody>
                        <c:forEach var="customer" items="${customers}">
                            <tr>
                                <td class="fw-bold">#${customer.id}</td>
                                <td>
                                    <div class="fw-bold mb-1">${customer.username}</div>
                                    <div class="text-muted small">
                                        <i class="fas fa-envelope me-1"></i>${customer.email}
                                    </div>
                                </td>
                                <td>
                                    <c:if test="${not empty customer.phone}">
                                        <div class="mb-1">
                                            <i class="fas fa-phone me-1"></i>${customer.phone}
                                        </div>
                                    </c:if>
                                </td>
                                <td>
                                    <c:choose>
                                        <c:when test="${customer.role == 'CUSTOMER'}">
                                            <span class="badge bg-primary">顾客</span>
                                        </c:when>
                                        <c:when test="${customer.role == 'SHOP'}">
                                            <span class="badge bg-success">店主</span>
                                        </c:when>
                                        <c:when test="${empty customer.role}">
                                            <span class="badge bg-secondary">未设置</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="badge bg-info">${customer.role}</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td>
                                    <c:choose>
                                        <c:when test="${customer.status == 1}">
                                            <span class="badge bg-success">活跃</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="badge bg-danger">禁用</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td>
                                    <div class="mb-1">
                                        <span>${customer.orderCount} 订单</span>
                                    </div>
                                    <div>
                                        ￥<fmt:formatNumber value="${customer.totalSpent}" pattern="#,##0.00"/>
                                    </div>
                                </td>
                                <td>
                                    <fmt:formatDate value="${customer.createTime}" pattern="yyyy-MM-dd"/>
                                    <br>
                                    <small class="text-muted">
                                        <fmt:formatDate value="${customer.createTime}" pattern="HH:mm"/>
                                    </small>
                                </td>
                                <td>
                                    <div class="btn-group btn-group-sm">
                                        <button type="button" class="btn btn-info btn-sm" onclick="viewCustomerDetail(${customer.id})"
                                                title="查看详情">
                                            <i class="fas fa-eye"></i>
                                        </button>

                                        <c:if test="${customer.status == 1}">
                                            <button type="button" class="btn btn-danger btn-sm" onclick="disableCustomer(${customer.id})"
                                                    title="禁用用户">
                                                <i class="fas fa-user-times"></i>
                                            </button>
                                        </c:if>

                                        <c:if test="${customer.status == 0}">
                                            <button type="button" class="btn btn-success btn-sm" onclick="enableCustomer(${customer.id})"
                                                    title="启用用户">
                                                <i class="fas fa-user-check"></i>
                                            </button>
                                        </c:if>

                                        <button type="button" class="btn btn-outline-danger btn-sm" onclick="deleteCustomer(${customer.id})"
                                                title="删除用户">
                                            <i class="fas fa-trash"></i>
                                        </button>
                                    </div>
                                </td>
                            </tr>
                        </c:forEach>
                        </tbody>
                    </table>
                </div>
            </c:if>
        </div>

        <!-- 分页 -->
        <c:if test="${not empty customers and totalPages > 1}">
            <div class="card-footer">
                <nav aria-label="顾客列表分页">
                    <ul class="pagination justify-content-center mb-0">
                        <li class="page-item ${page <= 1 ? 'disabled' : ''}">
                            <a class="page-link" href="admin?action=customers&status=${param.status}&keyword=${param.keyword}&page=${page - 1}">
                                <i class="fas fa-chevron-left"></i>
                            </a>
                        </li>

                        <c:forEach begin="1" end="${totalPages}" var="i">
                            <c:if test="${i == 1 || i == totalPages || (i >= page - 2 && i <= page + 2)}">
                                <li class="page-item ${i == page ? 'active' : ''}">
                                    <a class="page-link" href="admin?action=customers&status=${param.status}&keyword=${param.keyword}&page=${i}">${i}</a>
                                </li>
                            </c:if>
                            <c:if test="${i == page - 3 || i == page + 3}">
                                <li class="page-item disabled">
                                    <span class="page-link">...</span>
                                </li>
                            </c:if>
                        </c:forEach>

                        <li class="page-item ${page >= totalPages ? 'disabled' : ''}">
                            <a class="page-link" href="admin?action=customers&status=${param.status}&keyword=${param.keyword}&page=${page + 1}">
                                <i class="fas fa-chevron-right"></i>
                            </a>
                        </li>
                    </ul>
                </nav>
            </div>
        </c:if>
    </div>
</div>

<!-- 顾客详情模态框 -->
<div class="modal fade" id="customerDetailModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-lg">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">
                    <i class="fas fa-user me-2"></i>顾客详情
                </h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body p-0" id="customerDetailContent">
                <!-- AJAX加载的内容将显示在这里 -->
                <div class="text-center p-5">
                    <div class="spinner-border text-primary" role="status">
                        <span class="visually-hidden">加载中...</span>
                    </div>
                    <p class="mt-3">正在加载顾客详情...</p>
                </div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">
                    <i class="fas fa-times me-1"></i>关闭
                </button>
            </div>
        </div>
    </div>
</div>

<!-- 删除确认模态框 -->
<div class="modal fade" id="deleteCustomerModal" tabindex="-1">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">确认删除</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body">
                <p>您确定要删除这个顾客吗？此操作无法撤销，且会删除顾客的所有相关数据。</p>
                <div class="alert alert-warning">
                    <i class="fas fa-exclamation-triangle me-2"></i>
                    警告：删除顾客将同时删除该顾客的所有订单和评价数据！
                </div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">取消</button>
                <form id="deleteCustomerForm" method="post" action="${pageContext.request.contextPath}/admin" style="display: inline;">
                    <input type="hidden" name="action" value="deleteUser">
                    <input type="hidden" name="userId" id="deleteUserId">
                    <input type="hidden" name="redirect" value="${pageContext.request.queryString}">
                    <button type="submit" class="btn btn-danger">确认删除</button>
                </form>
            </div>
        </div>
    </div>
</div>

<script>
    // 搜索顾客
    function searchCustomers() {
        const keyword = document.getElementById('searchKeyword').value.trim();
        const params = new URLSearchParams(window.location.search);
        if (keyword) {
            params.set('keyword', keyword);
            params.delete('page');
        } else {
            params.delete('keyword');
        }
        window.location.href = 'admin?action=customers&' + params.toString();
    }

    // 查看顾客详情
    function viewCustomerDetail(userId) {
        // 显示加载状态
        const modalContent = document.getElementById('customerDetailContent');
        modalContent.innerHTML = `
            <div class="text-center p-5">
                <div class="spinner-border text-primary" role="status">
                    <span class="visually-hidden">加载中...</span>
                </div>
                <p class="mt-3">正在加载顾客详情...</p>
            </div>
        `;

        const modal = new bootstrap.Modal(document.getElementById('customerDetailModal'));
        modal.show();

        fetch('admin?action=customerDetail&userId=' + userId)
            .then(response => {
                if (!response.ok) {
                    throw new Error('网络响应异常');
                }
                return response.text();
            })
            .then(html => {
                modalContent.innerHTML = html;
            })
            .catch(error => {
                console.error('加载顾客详情失败:', error);
                modalContent.innerHTML = `
                    <div class="alert alert-danger m-4">
                        <i class="fas fa-exclamation-triangle me-2"></i>
                        加载顾客详情失败，请稍后重试
                    </div>
                `;
            });
    }

    // 禁用顾客
    function disableCustomer(userId) {
        if (confirm('确定要禁用这个顾客吗？禁用后该顾客将无法登录系统。')) {
            const form = document.createElement('form');
            form.method = 'post';
            form.action = 'admin';
            form.style.display = 'none';

            const actionInput = document.createElement('input');
            actionInput.type = 'hidden';
            actionInput.name = 'action';
            actionInput.value = 'userStatus';
            form.appendChild(actionInput);

            const userIdInput = document.createElement('input');
            userIdInput.type = 'hidden';
            userIdInput.name = 'userId';
            userIdInput.value = userId;
            form.appendChild(userIdInput);

            const statusInput = document.createElement('input');
            statusInput.type = 'hidden';
            statusInput.name = 'status';
            statusInput.value = '0';
            form.appendChild(statusInput);

            const redirectInput = document.createElement('input');
            redirectInput.type = 'hidden';
            redirectInput.name = 'redirect';
            redirectInput.value = window.location.search || '?action=customers';
            form.appendChild(redirectInput);

            document.body.appendChild(form);
            form.submit();
        }
    }

    // 启用顾客
    function enableCustomer(userId) {
        if (confirm('确定要启用这个顾客吗？')) {
            const form = document.createElement('form');
            form.method = 'post';
            form.action = 'admin';
            form.style.display = 'none';

            const actionInput = document.createElement('input');
            actionInput.type = 'hidden';
            actionInput.name = 'action';
            actionInput.value = 'userStatus';
            form.appendChild(actionInput);

            const userIdInput = document.createElement('input');
            userIdInput.type = 'hidden';
            userIdInput.name = 'userId';
            userIdInput.value = userId;
            form.appendChild(userIdInput);

            const statusInput = document.createElement('input');
            statusInput.type = 'hidden';
            statusInput.name = 'status';
            statusInput.value = '1';
            form.appendChild(statusInput);

            const redirectInput = document.createElement('input');
            redirectInput.type = 'hidden';
            redirectInput.name = 'redirect';
            redirectInput.value = window.location.search || '?action=customers';
            form.appendChild(redirectInput);

            document.body.appendChild(form);
            form.submit();
        }
    }

    // 删除顾客
    function deleteCustomer(userId) {
        document.getElementById('deleteUserId').value = userId;
        new bootstrap.Modal(document.getElementById('deleteCustomerModal')).show();
    }

    // 顾客编辑相关函数 - 在主页面定义，确保全局可用
    function editCustomerInfo(userId) {
        console.log('editCustomerInfo called with userId:', userId);

        // 获取模态框内容区域
        const modalContent = document.querySelector('#customerDetailContent');
        if (!modalContent) {
            console.error('Customer modal content not found');
            return;
        }

        // 设置编辑状态
        window.isEditingCustomer = true;

        // 隐藏所有view元素
        modalContent.querySelectorAll('[id$="View"]').forEach(el => {
            el.classList.add('d-none');
        });

        // 显示所有edit元素
        modalContent.querySelectorAll('[id$="Edit"]').forEach(el => {
            el.classList.remove('d-none');
        });

        // 显示编辑控制按钮
        const editControls = modalContent.querySelector('#editControls');
        if (editControls) {
            editControls.classList.remove('d-none');
        }
    }

    function cancelCustomerEdit() {
        console.log('cancelCustomerEdit called');

        // 获取模态框内容区域
        const modalContent = document.querySelector('#customerDetailContent');
        if (!modalContent) return;

        // 重置编辑状态
        window.isEditingCustomer = false;

        // 显示所有view元素
        modalContent.querySelectorAll('[id$="View"]').forEach(el => {
            el.classList.remove('d-none');
        });

        // 隐藏所有edit元素
        modalContent.querySelectorAll('[id$="Edit"]').forEach(el => {
            el.classList.add('d-none');
        });

        // 隐藏编辑控制按钮
        const editControls = modalContent.querySelector('#editControls');
        if (editControls) {
            editControls.classList.add('d-none');
        }
    }

    function saveCustomerInfo(userId) {
        console.log('saveCustomerInfo called with userId:', userId);

        const modalContent = document.querySelector('#customerDetailContent');
        if (!modalContent) return;

        const username = modalContent.querySelector('#customerUsernameEdit') ? modalContent.querySelector('#customerUsernameEdit').value : '';
        const email = modalContent.querySelector('#customerEmailEdit') ? modalContent.querySelector('#customerEmailEdit').value : '';
        const phone = modalContent.querySelector('#customerPhoneEdit') ? modalContent.querySelector('#customerPhoneEdit').value : '';
        const status = modalContent.querySelector('#customerStatusEdit') ? modalContent.querySelector('#customerStatusEdit').value : '';
        const role = modalContent.querySelector('#customerRoleEdit') ? modalContent.querySelector('#customerRoleEdit').value : '';

        if (!username.trim()) {
            alert('用户名不能为空');
            return;
        }

        if (!email.trim() || !email.includes('@')) {
            alert('请输入有效的邮箱地址');
            return;
        }

        if (phone && !/^1[3-9]\d{9}$/.test(phone)) {
            alert('请输入有效的11位手机号码');
            return;
        }

        // 显示加载状态
        const saveBtn = event.target;
        const originalText = saveBtn.innerHTML;
        saveBtn.innerHTML = '<i class="fas fa-spinner fa-spin me-1"></i>保存中...';
        saveBtn.disabled = true;

        // 构建URL参数
        const params = new URLSearchParams();
        params.append('action', 'updateUser');
        params.append('userId', userId);
        params.append('username', username);
        params.append('email', email);
        params.append('phone', phone || '');
        params.append('status', status);
        params.append('role', role);

        // 发送请求
        fetch('admin', {
            method: 'POST',
            headers: {
                'Content-Type': 'application/x-www-form-urlencoded'
            },
            body: params.toString()
        })
            .then(response => {
                if (response.ok) {
                    alert('用户信息更新成功！');
                    // 关闭模态框并刷新页面
                    bootstrap.Modal.getInstance(document.getElementById('customerDetailModal')).hide();
                    // 延迟刷新以确保模态框完全关闭
                    setTimeout(() => {
                        location.reload();
                    }, 300);
                } else {
                    alert('更新失败，请重试！');
                }
            })
            .catch(error => {
                console.error('更新失败:', error);
                alert('更新失败，请重试！');
            })
            .finally(() => {
                saveBtn.innerHTML = originalText;
                saveBtn.disabled = false;
            });
    }
</script>