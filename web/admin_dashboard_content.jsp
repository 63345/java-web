<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<div class="container-fluid">
    <!-- 页面标题 -->
    <div class="page-header">
        <h4><i class="fas fa-tachometer-alt me-2"></i>系统仪表盘</h4>
        <p class="text-muted">系统数据概览与统计</p>
    </div>

    <!-- 统计卡片 -->
    <div class="row mb-4">
        <div class="col-xl-3 col-md-6 mb-4">
            <div class="card border-left-primary shadow h-100 py-2">
                <div class="card-body">
                    <div class="row no-gutters align-items-center">
                        <div class="col mr-2">
                            <div class="text-xs font-weight-bold text-primary text-uppercase mb-1">总销售额</div>
                            <div class="h5 mb-0 font-weight-bold text-gray-800">￥<fmt:formatNumber value="${stats.totalAmount}" pattern="#,##0.00"/></div>
                            <div class="mt-2 mb-0 text-muted text-xs">
                                <span class="text-success mr-2">今日：￥<fmt:formatNumber value="${stats.todayAmount}" pattern="#,##0.00"/></span>
                            </div>
                        </div>
                        <div class="col-auto">
                            <i class="fas fa-dollar-sign fa-2x text-gray-300"></i>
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
                            <div class="text-xs font-weight-bold text-success text-uppercase mb-1">总订单数</div>
                            <div class="h5 mb-0 font-weight-bold text-gray-800">${stats.orderCount}</div>
                            <div class="mt-2 mb-0 text-muted text-xs">
                                <span class="text-success mr-2">今日：${stats.todayOrders} 单</span>
                            </div>
                        </div>
                        <div class="col-auto">
                            <i class="fas fa-shopping-cart fa-2x text-gray-300"></i>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="col-xl-3 col-md-6 mb-4">
            <div class="card border-left-info shadow h-100 py-2">
                <div class="card-body">
                    <div class="row no-gutters align-items-center">
                        <div class="col mr-2">
                            <div class="text-xs font-weight-bold text-info text-uppercase mb-1">店铺总数</div>
                            <div class="row no-gutters align-items-center">
                                <div class="col-auto">
                                    <div class="h5 mb-0 mr-3 font-weight-bold text-gray-800">${stats.totalShops}</div>
                                </div>
                                <div class="col">
                                    <div class="progress progress-sm mr-2">
                                        <div class="progress-bar bg-info" role="progressbar"
                                             style="width: ${stats.totalShops > 0 ? (stats.normalShops * 100 / stats.totalShops) : 0}%"
                                             aria-valuenow="${stats.normalShops}" aria-valuemin="0" aria-valuemax="${stats.totalShops}"></div>
                                    </div>
                                </div>
                            </div>
                            <div class="mt-2 mb-0 text-muted text-xs">
                                正常：<span class="text-success">${stats.normalShops}</span> |
                                待审：<span class="text-warning">${stats.pendingShops}</span>
                            </div>
                        </div>
                        <div class="col-auto">
                            <i class="fas fa-store fa-2x text-gray-300"></i>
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
                            <div class="text-xs font-weight-bold text-warning text-uppercase mb-1">用户总数</div>
                            <div class="h5 mb-0 font-weight-bold text-gray-800">${stats.totalUsers}</div>
                            <div class="mt-2 mb-0 text-muted text-xs">
                                活跃：<span class="text-success">${stats.activeUsers}</span> |
                                禁用：<span class="text-danger">${stats.inactiveUsers}</span>
                            </div>
                        </div>
                        <div class="col-auto">
                            <i class="fas fa-users fa-2x text-gray-300"></i>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- 待处理店铺 -->
    <c:if test="${not empty pendingShops && pendingShops.size() > 0}">
        <div class="row mb-4">
            <div class="col-12">
                <div class="card shadow">
                    <div class="card-header py-3 d-flex flex-row align-items-center justify-content-between">
                        <h6 class="m-0 font-weight-bold text-primary">
                            <i class="fas fa-clock me-2"></i>待审核店铺
                            <span class="badge bg-warning ms-2">${pendingShops.size()} 个</span>
                        </h6>
                        <a href="admin?action=shops&status=pending" class="btn btn-sm btn-primary">
                            查看全部 <i class="fas fa-arrow-right ms-1"></i>
                        </a>
                    </div>
                    <div class="card-body">
                        <div class="table-responsive">
                            <table class="table table-hover">
                                <thead>
                                <tr>
                                    <th>店铺ID</th>
                                    <th>店铺名称</th>
                                    <th>店主</th>
                                    <th>申请时间</th>
                                    <th>操作</th>
                                </tr>
                                </thead>
                                <tbody>
                                <c:forEach var="shop" items="${pendingShops}" end="4">
                                    <tr>
                                        <td class="fw-bold">#${shop.id}</td>
                                        <td>
                                            <div class="d-flex align-items-center">
                                                <c:if test="${not empty shop.logo}">
                                                    <img src="${shop.logo}" alt="店铺Logo"
                                                         class="rounded me-3"
                                                         style="width: 40px; height: 40px; object-fit: cover;">
                                                </c:if>
                                                <span>${shop.name}</span>
                                            </div>
                                        </td>
                                        <td>${shop.ownerName}</td>
                                        <td><fmt:formatDate value="${shop.createTime}" pattern="yyyy-MM-dd HH:mm"/></td>
                                        <td>
                                            <div class="btn-group btn-group-sm">
                                                <button class="btn btn-success" onclick="approveShop(${shop.id})">
                                                    <i class="fas fa-check me-1"></i>通过
                                                </button>
                                                <button class="btn btn-outline-secondary" onclick="showRejectModal(${shop.id})">
                                                    <i class="fas fa-times me-1"></i>拒绝
                                                </button>
                                                <button class="btn btn-info" onclick="viewShopDetail(${shop.id})">
                                                    <i class="fas fa-eye me-1"></i>查看
                                                </button>
                                            </div>
                                        </td>
                                    </tr>
                                </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </c:if>

    <!-- 快捷操作 -->
    <div class="row">
        <div class="col-lg-6 mb-4">
            <div class="card shadow">
                <div class="card-header py-3">
                    <h6 class="m-0 font-weight-bold text-primary"><i class="fas fa-store me-2"></i>店铺管理</h6>
                </div>
                <div class="card-body">
                    <div class="row g-3">
                        <div class="col-6">
                            <a href="admin?action=shops&status=pending" class="btn btn-warning w-100 d-flex flex-column align-items-center py-3">
                                <i class="fas fa-clock fa-2x mb-2"></i>
                                <span>待审核</span>
                                <small class="text-muted">${stats.pendingShops} 个</small>
                            </a>
                        </div>
                        <div class="col-6">
                            <a href="admin?action=shops&status=normal" class="btn btn-success w-100 d-flex flex-column align-items-center py-3">
                                <i class="fas fa-check-circle fa-2x mb-2"></i>
                                <span>正常店铺</span>
                                <small class="text-muted">${stats.normalShops} 个</small>
                            </a>
                        </div>
                        <div class="col-6">
                            <a href="admin?action=shops&status=closed" class="btn btn-danger w-100 d-flex flex-column align-items-center py-3">
                                <i class="fas fa-times-circle fa-2x mb-2"></i>
                                <span>已关闭</span>
                                <small class="text-muted">${stats.closedShops} 个</small>
                            </a>
                        </div>
                        <div class="col-6">
                            <a href="admin?action=shops&status=rejected" class="btn btn-secondary w-100 d-flex flex-column align-items-center py-3">
                                <i class="fas fa-ban fa-2x mb-2"></i>
                                <span>已拒绝</span>
                                <small class="text-muted">${stats.rejectedShops} 个</small>
                            </a>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="col-lg-6 mb-4">
            <div class="card shadow">
                <div class="card-header py-3">
                    <h6 class="m-0 font-weight-bold text-primary"><i class="fas fa-users me-2"></i>用户管理</h6>
                </div>
                <div class="card-body">
                    <div class="row g-3">
                        <div class="col-6">
                            <a href="admin?action=customers&status=active" class="btn btn-success w-100 d-flex flex-column align-items-center py-3">
                                <i class="fas fa-user-check fa-2x mb-2"></i>
                                <span>活跃用户</span>
                                <small class="text-muted">${stats.activeUsers} 人</small>
                            </a>
                        </div>
                        <div class="col-6">
                            <a href="admin?action=customers&status=inactive" class="btn btn-danger w-100 d-flex flex-column align-items-center py-3">
                                <i class="fas fa-user-times fa-2x mb-2"></i>
                                <span>禁用用户</span>
                                <small class="text-muted">${stats.inactiveUsers} 人</small>
                            </a>
                        </div>
                        <div class="col-6">
                            <a href="admin?action=customers" class="btn btn-primary w-100 d-flex flex-column align-items-center py-3">
                                <i class="fas fa-users fa-2x mb-2"></i>
                                <span>所有用户</span>
                                <small class="text-muted">${stats.totalUsers} 人</small>
                            </a>
                        </div>
                        <div class="col-6">
                            <button type="button" onclick="window.location.href='admin?action=addCustomer'"
                                    class="btn btn-outline-primary w-100 d-flex flex-column align-items-center py-3">
                                <i class="fas fa-user-plus fa-2x mb-2"></i>
                                <span>添加用户</span>
                                <small class="text-muted">新用户</small>
                            </button>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- 拒绝原因模态框 -->
<div class="modal fade" id="rejectModal" tabindex="-1">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">拒绝店铺申请</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <form id="rejectForm" method="post" action="admin">
                <input type="hidden" name="action" value="shopStatus">
                <input type="hidden" name="status" value="REJECTED">
                <input type="hidden" name="shopId" id="rejectShopId">
                <input type="hidden" name="redirect" value="?action=dashboard">

                <div class="modal-body">
                    <div class="mb-3">
                        <label for="rejectReason" class="form-label">拒绝原因</label>
                        <textarea class="form-control" id="rejectReason" name="rejectReason" rows="4" required
                                  placeholder="请填写拒绝原因（至少10个字符）..." minlength="10"></textarea>
                        <div class="form-text">请详细说明拒绝的原因，这将会通知给店主</div>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">取消</button>
                    <button type="submit" class="btn btn-danger">确认拒绝</button>
                </div>
            </form>
        </div>
    </div>
</div>

<!-- 店铺详情模态框 -->
<div class="modal fade" id="shopDetailModal" tabindex="-1">
    <div class="modal-dialog modal-lg">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">店铺详情</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body" id="shopDetailContent">
                <!-- 内容将通过AJAX加载 -->
            </div>
        </div>
    </div>
</div>

<script>
    // 通过店铺申请
    function approveShop(shopId) {
        if (confirm('确定要通过该店铺的申请吗？通过后店铺即可正常营业。')) {
            const form = document.createElement('form');
            form.method = 'post';
            form.action = 'admin';
            form.style.display = 'none';

            const actionInput = document.createElement('input');
            actionInput.type = 'hidden';
            actionInput.name = 'action';
            actionInput.value = 'shopStatus';
            form.appendChild(actionInput);

            const shopIdInput = document.createElement('input');
            shopIdInput.type = 'hidden';
            shopIdInput.name = 'shopId';
            shopIdInput.value = shopId;
            form.appendChild(shopIdInput);

            const statusInput = document.createElement('input');
            statusInput.type = 'hidden';
            statusInput.name = 'status';
            statusInput.value = 'NORMAL';
            form.appendChild(statusInput);

            const redirectInput = document.createElement('input');
            redirectInput.type = 'hidden';
            redirectInput.name = 'redirect';
            redirectInput.value = window.location.search || '?action=dashboard';
            form.appendChild(redirectInput);

            document.body.appendChild(form);
            form.submit();
        }
    }

    // 显示拒绝模态框
    function showRejectModal(shopId) {
        document.getElementById('rejectShopId').value = shopId;
        new bootstrap.Modal(document.getElementById('rejectModal')).show();
    }

    // 查看店铺详情
    function viewShopDetail(shopId) {
        fetch('admin?action=shopDetail&shopId=' + shopId)
            .then(response => response.text())
            .then(html => {
                document.getElementById('shopDetailContent').innerHTML = html;
                new bootstrap.Modal(document.getElementById('shopDetailModal')).show();
            })
            .catch(error => {
                console.error('加载店铺详情失败:', error);
                alert('加载店铺详情失败，请稍后重试');
            });
    }
</script>