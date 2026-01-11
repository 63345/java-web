<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<div class="container-fluid">
    <!-- 消息提示 -->
    <c:if test="${not empty param.success}">
        <div class="alert alert-success alert-dismissible fade show mt-3" role="alert">
            <c:choose>
                <c:when test="${param.success == 'shop_deleted'}">
                    <i class="fas fa-check-circle me-2"></i>店铺删除成功！
                </c:when>
                <c:when test="${param.success == 'user_deleted'}">
                    <i class="fas fa-check-circle me-2"></i>顾客删除成功！
                </c:when>
            </c:choose>
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>

    <c:if test="${not empty param.error}">
        <div class="alert alert-danger alert-dismissible fade show mt-3" role="alert">
            <c:choose>
                <c:when test="${param.error == 'shop_delete_failed'}">
                    <i class="fas fa-exclamation-circle me-2"></i>店铺删除失败，请重试！
                </c:when>
                <c:when test="${param.error == 'user_delete_failed'}">
                    <i class="fas fa-exclamation-circle me-2"></i>顾客删除失败，请重试！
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
                <h4><i class="fas fa-store me-2"></i>店铺管理</h4>
                <p class="text-muted mb-0">管理系统中的所有店铺，包括审核、启用、禁用等操作</p>
            </div>
            <div class="col-auto">
                <div class="input-group search-box">
                    <input type="text" class="form-control" id="searchKeyword"
                           placeholder="搜索店铺名称或店主" value="${param.keyword}">
                    <button class="btn btn-outline-primary" type="button" onclick="searchShops()">
                        <i class="fas fa-search"></i>
                    </button>
                </div>
            </div>
        </div>
    </div>

    <!-- 统计卡片 -->
    <div class="row mb-4">
        <div class="col-xl-2 col-md-4 col-6 mb-3">
            <div class="card border-left-primary shadow h-100 py-2">
                <div class="card-body">
                    <div class="row no-gutters align-items-center">
                        <div class="col mr-2">
                            <div class="text-xs font-weight-bold text-primary text-uppercase mb-1">总店铺数</div>
                            <div class="h5 mb-0 font-weight-bold text-gray-800">${stats.totalShops}</div>
                        </div>
                        <div class="col-auto">
                            <i class="fas fa-store fa-2x text-gray-300"></i>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="col-xl-2 col-md-4 col-6 mb-3">
            <div class="card border-left-success shadow h-100 py-2">
                <div class="card-body">
                    <div class="row no-gutters align-items-center">
                        <div class="col mr-2">
                            <div class="text-xs font-weight-bold text-success text-uppercase mb-1">正常店铺</div>
                            <div class="h5 mb-0 font-weight-bold text-gray-800">${stats.normalShops}</div>
                        </div>
                        <div class="col-auto">
                            <i class="fas fa-check-circle fa-2x text-gray-300"></i>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="col-xl-2 col-md-4 col-6 mb-3">
            <div class="card border-left-warning shadow h-100 py-2">
                <div class="card-body">
                    <div class="row no-gutters align-items-center">
                        <div class="col mr-2">
                            <div class="text-xs font-weight-bold text-warning text-uppercase mb-1">待审核</div>
                            <div class="h5 mb-0 font-weight-bold text-gray-800">${stats.pendingShops}</div>
                        </div>
                        <div class="col-auto">
                            <i class="fas fa-clock fa-2x text-gray-300"></i>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="col-xl-2 col-md-4 col-6 mb-3">
            <div class="card border-left-danger shadow h-100 py-2">
                <div class="card-body">
                    <div class="row no-gutters align-items-center">
                        <div class="col mr-2">
                            <div class="text-xs font-weight-bold text-danger text-uppercase mb-1">已关闭</div>
                            <div class="h5 mb-0 font-weight-bold text-gray-800">${stats.closedShops}</div>
                        </div>
                        <div class="col-auto">
                            <i class="fas fa-times-circle fa-2x text-gray-300"></i>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="col-xl-2 col-md-4 col-6 mb-3">
            <div class="card border-left-secondary shadow h-100 py-2">
                <div class="card-body">
                    <div class="row no-gutters align-items-center">
                        <div class="col mr-2">
                            <div class="text-xs font-weight-bold text-secondary text-uppercase mb-1">已拒绝</div>
                            <div class="h5 mb-0 font-weight-bold text-gray-800">${stats.rejectedShops}</div>
                        </div>
                        <div class="col-auto">
                            <i class="fas fa-ban fa-2x text-gray-300"></i>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- 筛选标签 -->
    <div class="filter-tabs mb-4">
        <div class="btn-group" role="group">
            <a href="admin?action=shops" class="btn ${empty param.status ? 'btn-primary' : 'btn-outline-primary'}">
                <i class="fas fa-th me-1"></i>全部
            </a>
            <a href="admin?action=shops&status=pending" class="btn ${param.status == 'pending' ? 'btn-warning' : 'btn-outline-warning'}">
                <i class="fas fa-clock me-1"></i>待审核
            </a>
            <a href="admin?action=shops&status=normal" class="btn ${param.status == 'normal' ? 'btn-success' : 'btn-outline-success'}">
                <i class="fas fa-check-circle me-1"></i>正常
            </a>
            <a href="admin?action=shops&status=closed" class="btn ${param.status == 'closed' ? 'btn-danger' : 'btn-outline-danger'}">
                <i class="fas fa-times-circle me-1"></i>已关闭
            </a>
            <a href="admin?action=shops&status=rejected" class="btn ${param.status == 'rejected' ? 'btn-secondary' : 'btn-outline-secondary'}">
                <i class="fas fa-ban me-1"></i>已拒绝
            </a>
            <a href="admin?action=addShop" class="btn btn-success">
                <i class="fas fa-plus me-1"></i>添加店铺
            </a>
        </div>
    </div>

    <!-- 店铺列表 -->
    <div class="card shadow">
        <div class="card-header py-3 d-flex flex-row align-items-center justify-content-between">
            <h6 class="m-0 font-weight-bold text-primary">
                <i class="fas fa-list me-1"></i>店铺列表
                <span class="text-muted fw-normal ms-2">(共 ${totalCount} 家店铺)</span>
            </h6>
            <div class="text-muted">
                第 ${page} / ${totalPages} 页
            </div>
        </div>

        <div class="card-body p-0">
            <c:if test="${empty shops}">
                <div class="empty-state">
                    <i class="fas fa-store"></i>
                    <h5 class="mt-3">暂无店铺数据</h5>
                    <p class="text-muted">暂时没有找到符合条件的店铺</p>
                </div>
            </c:if>

            <c:if test="${not empty shops}">
                <div class="table-responsive">
                    <table class="table table-hover mb-0">
                        <thead>
                        <tr>
                            <th width="100">店铺ID</th>
                            <th width="120">Logo</th>
                            <th>店铺名称</th>
                            <th>店主</th>
                            <th>状态</th>
                            <th>创建时间</th>
                            <th width="200">操作</th>
                        </tr>
                        </thead>
                        <tbody>
                        <c:forEach var="shop" items="${shops}">
                            <tr>
                                <td class="fw-bold">#${shop.id}</td>
                                <td>
                                    <c:choose>
                                        <c:when test="${not empty shop.logo}">
                                            <img src="${shop.logo}" alt="店铺Logo" class="rounded" style="width: 50px; height: 50px; object-fit: cover;"
                                                 onerror="this.src='data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iNTAiIGhlaWdodD0iNTAiIHhtbG5zPSJodHRwOi8vd3d3LnczLm9yZy8yMDAwL3N2ZyI+PHJlY3Qgd2lkdGg9IjUwIiBoZWlnaHQ9IjUwIiBmaWxsPSIjZjBmMGYwIi8+PHRleHQgeD0iNTAlIiB5PSI1MCUiIGZvbnQtZmFtaWx5PSJBcmlhbCIgZm9udC1zaXplPSIxMiIgZmlsbD0iIzk5OTk5OSIgdGV4dC1hbmNob3I9Im1pZGRsZSIgZHk9Ii4zZW0iPkxvZ288L3RleHQ+PC9zdmc+'">
                                        </c:when>
                                        <c:otherwise>
                                            <div class="rounded bg-light text-muted d-flex align-items-center justify-content-center"
                                                 style="width: 50px; height: 50px;">
                                                <i class="fas fa-store"></i>
                                            </div>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td>
                                    <div class="fw-bold mb-1">${shop.name}</div>
                                    <c:if test="${not empty shop.description}">
                                        <small class="text-muted text-truncate d-block" style="max-width: 200px;">
                                                ${shop.description}
                                        </small>
                                    </c:if>
                                </td>
                                <td>
                                    <div class="mb-1">${shop.ownerName}</div>
                                    <c:if test="${not empty shop.ownerEmail}">
                                        <small class="text-muted d-block">
                                            <i class="fas fa-envelope me-1"></i>${shop.ownerEmail}
                                        </small>
                                    </c:if>
                                </td>
                                <td>
                                    <c:choose>
                                        <c:when test="${shop.status == 'PENDING'}">
                                            <span class="badge bg-warning">待审核</span>
                                        </c:when>
                                        <c:when test="${shop.status == 'NORMAL'}">
                                            <span class="badge bg-success">正常</span>
                                        </c:when>
                                        <c:when test="${shop.status == 'CLOSED'}">
                                            <span class="badge bg-danger">已关闭</span>
                                        </c:when>
                                        <c:when test="${shop.status == 'REJECTED'}">
                                            <span class="badge bg-secondary">已拒绝</span>
                                            <c:if test="${not empty shop.rejectReason}">
                                                <small class="d-block text-muted mt-1" style="font-size: 0.75rem;">
                                                    原因: ${shop.rejectReason}
                                                </small>
                                            </c:if>
                                        </c:when>
                                    </c:choose>
                                </td>
                                <td>
                                    <fmt:formatDate value="${shop.createTime}" pattern="yyyy-MM-dd"/>
                                    <br>
                                    <small class="text-muted">
                                        <fmt:formatDate value="${shop.createTime}" pattern="HH:mm"/>
                                    </small>
                                </td>
                                <td>
                                    <div class="btn-group btn-group-sm">
                                        <button type="button" class="btn btn-info btn-sm" onclick="viewShopDetail(${shop.id})"
                                                title="查看详情">
                                            <i class="fas fa-eye"></i>
                                        </button>

                                        <c:if test="${shop.status == 'PENDING'}">
                                            <button type="button" class="btn btn-success btn-sm" onclick="approveShop(${shop.id})"
                                                    title="通过审核">
                                                <i class="fas fa-check"></i>
                                            </button>
                                            <button type="button" class="btn btn-warning btn-sm" onclick="showRejectModal(${shop.id})"
                                                    title="拒绝申请">
                                                <i class="fas fa-times"></i>
                                            </button>
                                        </c:if>

                                        <c:if test="${shop.status == 'NORMAL'}">
                                            <button type="button" class="btn btn-danger btn-sm" onclick="closeShop(${shop.id})"
                                                    title="关闭店铺">
                                                <i class="fas fa-power-off"></i>
                                            </button>
                                        </c:if>

                                        <c:if test="${shop.status == 'CLOSED'}">
                                            <button type="button" class="btn btn-success btn-sm" onclick="reopenShop(${shop.id})"
                                                    title="重新开放">
                                                <i class="fas fa-redo"></i>
                                            </button>
                                        </c:if>

                                        <button type="button" class="btn btn-outline-danger btn-sm" onclick="deleteShop(${shop.id})"
                                                title="删除店铺">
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
        <c:if test="${not empty shops and totalPages > 1}">
            <div class="card-footer">
                <nav aria-label="店铺列表分页">
                    <ul class="pagination justify-content-center mb-0">
                        <li class="page-item ${page <= 1 ? 'disabled' : ''}">
                            <a class="page-link" href="admin?action=shops&status=${param.status}&keyword=${param.keyword}&page=${page - 1}">
                                <i class="fas fa-chevron-left"></i>
                            </a>
                        </li>

                        <c:forEach begin="1" end="${totalPages}" var="i">
                            <c:if test="${i == 1 || i == totalPages || (i >= page - 2 && i <= page + 2)}">
                                <li class="page-item ${i == page ? 'active' : ''}">
                                    <a class="page-link" href="admin?action=shops&status=${param.status}&keyword=${param.keyword}&page=${i}">${i}</a>
                                </li>
                            </c:if>
                            <c:if test="${i == page - 3 || i == page + 3}">
                                <li class="page-item disabled">
                                    <span class="page-link">...</span>
                                </li>
                            </c:if>
                        </c:forEach>

                        <li class="page-item ${page >= totalPages ? 'disabled' : ''}">
                            <a class="page-link" href="admin?action=shops&status=${param.status}&keyword=${param.keyword}&page=${page + 1}">
                                <i class="fas fa-chevron-right"></i>
                            </a>
                        </li>
                    </ul>
                </nav>
            </div>
        </c:if>
    </div>
</div>

<!-- 店铺详情模态框 -->
<div class="modal fade" id="shopDetailModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-lg">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">
                    <i class="fas fa-store me-2"></i>店铺详情
                </h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body p-0" id="shopDetailContent">
                <!-- AJAX加载的内容将显示在这里 -->
                <div class="text-center p-5">
                    <div class="spinner-border text-primary" role="status">
                        <span class="visually-hidden">加载中...</span>
                    </div>
                    <p class="mt-3">正在加载店铺详情...</p>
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

<!-- 拒绝原因模态框 -->
<div class="modal fade" id="rejectModal" tabindex="-1">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">拒绝店铺申请</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <form id="rejectForm" method="post" action="${pageContext.request.contextPath}/admin">
                <input type="hidden" name="action" value="shopStatus">
                <input type="hidden" name="status" value="REJECTED">
                <input type="hidden" name="shopId" id="rejectShopId">
                <input type="hidden" name="redirect" value="${pageContext.request.queryString}">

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

<!-- 删除确认模态框 -->
<div class="modal fade" id="deleteModal" tabindex="-1">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">确认删除</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
            </div>
            <div class="modal-body">
                <p>您确定要删除这个店铺吗？此操作无法撤销，且会删除店铺的所有相关数据。</p>
                <div class="alert alert-warning">
                    <i class="fas fa-exclamation-triangle me-2"></i>
                    警告：删除店铺将同时删除该店铺的所有商品和订单数据！
                </div>
            </div>
            <div class="modal-footer">
                <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">取消</button>
                <form id="deleteForm" method="post" action="${pageContext.request.contextPath}/admin" style="display: inline;">
                    <input type="hidden" name="action" value="deleteShop">
                    <input type="hidden" name="shopId" id="deleteShopId">
                    <input type="hidden" name="redirect" value="${pageContext.request.queryString}">
                    <button type="submit" class="btn btn-danger">确认删除</button>
                </form>
            </div>
        </div>
    </div>
</div>

<script>
    // 搜索店铺
    function searchShops() {
        const keyword = document.getElementById('searchKeyword').value.trim();
        const params = new URLSearchParams(window.location.search);
        if (keyword) {
            params.set('keyword', keyword);
            params.delete('page');
        } else {
            params.delete('keyword');
        }
        window.location.href = 'admin?action=shops&' + params.toString();
    }

    // 查看店铺详情
    function viewShopDetail(shopId) {
        // 显示加载状态
        const modalContent = document.getElementById('shopDetailContent');
        modalContent.innerHTML = `
            <div class="text-center p-5">
                <div class="spinner-border text-primary" role="status">
                    <span class="visually-hidden">加载中...</span>
                </div>
                <p class="mt-3">正在加载店铺详情...</p>
            </div>
        `;

        const modal = new bootstrap.Modal(document.getElementById('shopDetailModal'));
        modal.show();

        fetch('admin?action=shopDetail&shopId=' + shopId)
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
                console.error('加载店铺详情失败:', error);
                modalContent.innerHTML = `
                    <div class="alert alert-danger m-4">
                        <i class="fas fa-exclamation-triangle me-2"></i>
                        加载店铺详情失败，请稍后重试
                    </div>
                `;
            });
    }

    // 批准店铺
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
            redirectInput.value = window.location.search || '?action=shops';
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

    // 关闭店铺
    function closeShop(shopId) {
        if (confirm('确定要关闭这个店铺吗？关闭后店铺将无法继续营业。')) {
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
            statusInput.value = 'CLOSED';
            form.appendChild(statusInput);

            const redirectInput = document.createElement('input');
            redirectInput.type = 'hidden';
            redirectInput.name = 'redirect';
            redirectInput.value = window.location.search || '?action=shops';
            form.appendChild(redirectInput);

            document.body.appendChild(form);
            form.submit();
        }
    }

    // 重新开放店铺
    function reopenShop(shopId) {
        if (confirm('确定要重新开放这个店铺吗？')) {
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
            redirectInput.value = window.location.search || '?action=shops';
            form.appendChild(redirectInput);

            document.body.appendChild(form);
            form.submit();
        }
    }

    // 删除店铺
    function deleteShop(shopId) {
        document.getElementById('deleteShopId').value = shopId;
        new bootstrap.Modal(document.getElementById('deleteModal')).show();
    }

    // 店铺编辑相关函数 - 在主页面定义，确保全局可用
    function editShopInfo(shopId) {
        console.log('editShopInfo called with shopId:', shopId);

        // 获取模态框内容区域
        const modalContent = document.querySelector('#shopDetailContent');
        if (!modalContent) {
            console.error('Modal content not found');
            return;
        }

        // 设置编辑状态
        window.isEditingShop = true;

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

    function cancelShopEdit() {
        console.log('cancelShopEdit called');

        // 获取模态框内容区域
        const modalContent = document.querySelector('#shopDetailContent');
        if (!modalContent) return;

        // 重置编辑状态
        window.isEditingShop = false;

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

    function saveShopInfo(shopId) {
        console.log('saveShopInfo called with shopId:', shopId);

        const modalContent = document.querySelector('#shopDetailContent');
        if (!modalContent) return;

        const shopName = modalContent.querySelector('#shopNameEdit') ? modalContent.querySelector('#shopNameEdit').value : '';
        const shopStatus = modalContent.querySelector('#shopStatusEdit') ? modalContent.querySelector('#shopStatusEdit').value : '';
        const shopCategory = modalContent.querySelector('#shopCategoryEdit') ? modalContent.querySelector('#shopCategoryEdit').value : '';
        const shopDescription = modalContent.querySelector('#shopDescriptionEdit') ? modalContent.querySelector('#shopDescriptionEdit').value : '';
        const shopRejectReason = modalContent.querySelector('#shopRejectReasonEdit') ? modalContent.querySelector('#shopRejectReasonEdit').value : '';

        if (!shopName.trim()) {
            alert('店铺名称不能为空');
            return;
        }

        // 显示加载状态
        const saveBtn = event.target;
        const originalText = saveBtn.innerHTML;
        saveBtn.innerHTML = '<i class="fas fa-spinner fa-spin me-1"></i>保存中...';
        saveBtn.disabled = true;

        // 构建URL参数（改为传统的URL编码方式）
        const params = new URLSearchParams();
        params.append('action', 'updateShop');
        params.append('shopId', shopId);
        params.append('shopName', shopName);
        params.append('shopStatus', shopStatus);
        params.append('shopCategory', shopCategory);
        if (shopDescription) {
            params.append('shopDescription', shopDescription);
        }
        if (shopStatus === 'REJECTED' && shopRejectReason) {
            params.append('rejectReason', shopRejectReason);
        }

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
                    // 刷新页面数据而不是仅更新模态框内容
                    alert('店铺信息更新成功！');
                    // 关闭模态框并刷新页面
                    bootstrap.Modal.getInstance(document.getElementById('shopDetailModal')).hide();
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