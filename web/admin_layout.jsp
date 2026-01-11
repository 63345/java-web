<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${title} - 运营商后台</title>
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
            --light: #f8f9fc;
            --dark: #5a5c69;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            font-size: 0.875rem;
            background-color: #f8f9fc;
            color: #6e707e;
            height: 100vh;
        }

        .wrapper {
            display: flex;
            width: 100%;
            align-items: stretch;
            min-height: 100vh;
        }

        #sidebar {
            min-width: 250px;
            max-width: 250px;
            background: linear-gradient(180deg, var(--primary) 0%, #224abe 100%);
            color: white;
            transition: all 0.3s;
            box-shadow: 0 0.15rem 1.75rem 0 rgba(58, 59, 69, 0.15);
        }

        #sidebar .sidebar-header {
            padding: 1.5rem 1rem;
            background: rgba(0, 0, 0, 0.2);
        }

        #sidebar .sidebar-header h3 {
            margin: 0;
            font-size: 1.2rem;
            font-weight: 700;
        }

        #sidebar .sidebar-header p {
            margin: 5px 0 0 0;
            font-size: 0.8rem;
            color: rgba(255, 255, 255, 0.75);
        }

        #sidebar ul.components {
            padding: 1.5rem 0;
        }

        #sidebar ul li {
            margin: 0.25rem 1rem;
        }

        #sidebar ul li a {
            padding: 0.75rem 1rem;
            display: block;
            color: rgba(255, 255, 255, 0.8);
            text-decoration: none;
            border-radius: 0.35rem;
            transition: all 0.3s;
        }

        #sidebar ul li a:hover {
            color: white;
            background: rgba(255, 255, 255, 0.1);
        }

        #sidebar ul li a i {
            margin-right: 10px;
            width: 20px;
            text-align: center;
        }

        #sidebar ul li.active > a {
            color: white;
            background: rgba(255, 255, 255, 0.2);
            font-weight: 600;
        }

        #content {
            flex: 1;
            padding: 20px;
            overflow-y: auto;
        }

        .navbar {
            background: white;
            border-bottom: 1px solid #e3e6f0;
            box-shadow: 0 0.15rem 1.75rem 0 rgba(58, 59, 69, 0.1);
            margin-bottom: 1.5rem;
            padding: 1rem 0;
        }

        .page-header {
            margin-bottom: 1.5rem;
        }

        .page-header h4 {
            color: var(--dark);
            font-weight: 700;
            margin-bottom: 0.5rem;
        }

        .card {
            border: none;
            border-radius: 0.5rem;
            box-shadow: 0 0.15rem 1.75rem 0 rgba(58, 59, 69, 0.15);
            margin-bottom: 1.5rem;
        }

        .card-header {
            background-color: white;
            border-bottom: 1px solid #e3e6f0;
            padding: 1rem 1.25rem;
            border-radius: 0.5rem 0.5rem 0 0 !important;
        }

        .card-header h6 {
            margin: 0;
            font-weight: 700;
            color: var(--primary);
        }

        .table {
            border-collapse: separate;
            border-spacing: 0;
        }

        .table thead th {
            background-color: #f8f9fc;
            border: none;
            font-weight: 700;
            color: var(--primary);
            padding: 1rem;
        }

        .table tbody td {
            padding: 1rem;
            vertical-align: middle;
            border-top: 1px solid #e3e6f0;
        }

        .table tbody tr:hover {
            background-color: #f8f9fc;
        }

        .badge {
            padding: 0.4em 0.8em;
            font-weight: 600;
            border-radius: 0.35rem;
        }

        .btn {
            border-radius: 0.35rem;
            padding: 0.375rem 0.75rem;
            font-weight: 400;
            transition: all 0.3s;
        }

        .btn-sm {
            padding: 0.25rem 0.5rem;
            font-size: 0.75rem;
        }

        .pagination .page-link {
            border: none;
            color: var(--primary);
            margin: 0 2px;
            border-radius: 0.35rem;
        }

        .pagination .page-item.active .page-link {
            background: var(--primary);
            color: white;
        }

        .empty-state {
            text-align: center;
            padding: 3rem;
            color: #95a5a6;
        }

        .empty-state i {
            font-size: 3rem;
            margin-bottom: 1rem;
            opacity: 0.3;
        }

        .stat-card {
            background: white;
            border-radius: 0.5rem;
            padding: 1.25rem;
            box-shadow: 0 0.15rem 1.75rem 0 rgba(58, 59, 69, 0.1);
            margin-bottom: 1.5rem;
            transition: transform 0.3s;
        }

        .stat-card:hover {
            transform: translateY(-5px);
        }

        .search-box {
            max-width: 300px;
        }

        .filter-tabs {
            background: white;
            border-radius: 0.5rem;
            padding: 1rem;
            margin-bottom: 1.5rem;
            box-shadow: 0 0.15rem 1.75rem 0 rgba(58, 59, 69, 0.1);
        }
    </style>
</head>
<body>
<div class="wrapper">
    <!-- 侧边栏 -->
    <nav id="sidebar">
        <div class="sidebar-header">
            <h3><i class="fas fa-building me-2"></i>运营商后台</h3>
            <p>管理系统</p>
        </div>

        <ul class="list-unstyled components">
            <li class="${active == 'dashboard' ? 'active' : ''}">
                <a href="admin?action=dashboard"><i class="fas fa-tachometer-alt"></i> 仪表盘</a>
            </li>
            <li class="${active == 'shops' ? 'active' : ''}">
                <a href="admin?action=shops"><i class="fas fa-store"></i> 店铺管理</a>
            </li>
            <li class="${active == 'customers' ? 'active' : ''}">
                <a href="admin?action=customers"><i class="fas fa-users"></i> 顾客管理</a>
            </li>
        </ul>
    </nav>

    <!-- 主要内容区域 -->
    <div id="content">
        <!-- 顶部导航 -->
        <nav class="navbar">
            <div class="container-fluid">
                <div class="d-flex align-items-center">
                    <button type="button" id="sidebarToggle" class="btn btn-primary me-3">
                        <i class="fas fa-bars"></i>
                    </button>
                    <h5 class="mb-0">${title}</h5>
                </div>

                <div class="d-flex align-items-center">
                    <div class="me-3 text-end">
                        <div class="fw-bold">${currentUser.username}</div>
                        <small class="text-muted">管理员</small>
                    </div>
                    <div class="dropdown">
                        <button class="btn btn-outline-secondary dropdown-toggle" type="button"
                                data-bs-toggle="dropdown" aria-expanded="false">
                            <i class="fas fa-user"></i>
                        </button>
                        <ul class="dropdown-menu dropdown-menu-end">
                            <li><a class="dropdown-item" href="index.jsp"><i class="fas fa-home me-2"></i>返回首页</a></li>
                            <li><hr class="dropdown-divider"></li>
                            <li>
                                <form method="post" action="auth" class="d-inline">
                                    <input type="hidden" name="action" value="logout">
                                    <button type="submit" class="dropdown-item text-danger">
                                        <i class="fas fa-sign-out-alt me-2"></i>退出登录
                                    </button>
                                </form>
                            </li>
                        </ul>
                    </div>
                </div>
            </div>
        </nav>

        <!-- 页面具体内容 -->
        <jsp:include page="${contentPage}" />
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<script>
    $(document).ready(function() {
        // 侧边栏切换
        $('#sidebarToggle').on('click', function() {
            $('#sidebar').toggleClass('collapsed');
            $(this).find('i').toggleClass('fa-bars fa-times');
        });
    });
</script>
</body>
</html>