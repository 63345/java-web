<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ page import="com.taobao.model.User" %>
<%
    User currentUser = (User) session.getAttribute("currentUser");
    if (currentUser == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>查看评价 - 淘宝大卖场</title>
    <link rel="stylesheet" href="https://unpkg.com/bootstrap@5.3.0/dist/css/bootstrap.min.css"
          onerror="this.onerror=null; this.href='https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css'">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        :root {
            --primary-color: #ff4400;
            --primary-light: #ff6a33;
            --secondary-color: #f5f5f5;
            --text-dark: #333;
            --text-light: #666;
            --text-lighter: #999;
            --border-color: #e0e0e0;
            --white: #ffffff;
            --shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
            --shadow-light: 0 2px 8px rgba(0, 0, 0, 0.05);
            --radius: 8px;
            --transition: all 0.3s ease;
        }

        body {
            background-color: #f8f8f8;
            color: var(--text-dark);
            font-family: 'Segoe UI', 'Microsoft YaHei', sans-serif;
        }

        .navbar-brand {
            color: var(--primary-color) !important;
            font-weight: bold;
            font-size: 1.5rem;
        }

        .evaluation-container {
            max-width: 900px;
            margin: 30px auto;
            padding: 20px;
        }

        .evaluation-card {
            background: var(--white);
            border-radius: var(--radius);
            box-shadow: var(--shadow-light);
            padding: 30px;
            margin-bottom: 20px;
        }

        .evaluation-header {
            border-bottom: 2px solid var(--primary-color);
            padding-bottom: 15px;
            margin-bottom: 25px;
        }

        .evaluation-header h4 {
            color: var(--text-dark);
            font-weight: 600;
            margin: 0;
            display: flex;
            align-items: center;
        }

        .evaluation-header i {
            color: var(--primary-color);
            margin-right: 10px;
        }

        .product-info {
            background: #f9f9f9;
            border-radius: var(--radius);
            padding: 20px;
            margin-bottom: 25px;
            display: flex;
            align-items: center;
            gap: 20px;
        }

        .product-image {
            width: 100px;
            height: 100px;
            object-fit: cover;
            border-radius: var(--radius);
            background: #e9ecef;
        }

        .product-details h5 {
            color: var(--text-dark);
            font-weight: 600;
            margin-bottom: 10px;
        }

        .product-details .text-muted {
            font-size: 0.9rem;
        }

        .evaluation-content {
            margin-bottom: 25px;
        }

        .rating-display {
            display: flex;
            align-items: center;
            gap: 10px;
            margin-bottom: 15px;
        }

        .rating-stars {
            color: #ffc107;
            font-size: 1.3rem;
        }

        .rating-text {
            color: var(--text-light);
            font-weight: 500;
        }

        .evaluation-text {
            background: #fff8f6;
            border-left: 4px solid var(--primary-color);
            padding: 15px 20px;
            border-radius: var(--radius);
            color: var(--text-dark);
            line-height: 1.8;
            font-size: 1rem;
        }

        .evaluation-meta {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding-top: 20px;
            border-top: 1px solid var(--border-color);
            color: var(--text-lighter);
            font-size: 0.9rem;
        }

        .btn-back {
            background: var(--primary-color);
            color: white;
            border: none;
            padding: 10px 25px;
            border-radius: 20px;
            font-weight: 500;
            transition: var(--transition);
            text-decoration: none;
            display: inline-flex;
            align-items: center;
        }

        .btn-back:hover {
            background: var(--primary-light);
            color: white;
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(255, 68, 0, 0.2);
        }

        .btn-back i {
            margin-right: 8px;
        }

        .empty-evaluation {
            text-align: center;
            padding: 60px 20px;
            color: var(--text-lighter);
        }

        .empty-evaluation i {
            font-size: 4rem;
            margin-bottom: 20px;
            opacity: 0.5;
        }
    </style>
</head>
<body>
<nav class="navbar navbar-expand-lg navbar-light bg-white shadow-sm">
    <div class="container">
        <a class="navbar-brand" href="index.jsp">
            <i class="fas fa-shopping-bag me-2"></i>淘宝大卖场
        </a>
        <div class="d-flex align-items-center">
            <a href="user-center" class="btn btn-outline-secondary me-2">
                <i class="fas fa-arrow-left me-1"></i>返回个人中心
            </a>
        </div>
    </div>
</nav>

<div class="container evaluation-container">
    <div class="evaluation-card">
        <div class="evaluation-header">
            <h4>
                <i class="fas fa-star"></i>我的评价
            </h4>
        </div>

        <c:if test="${empty evaluation}">
            <div class="empty-evaluation">
                <i class="fas fa-comment-slash"></i>
                <h5>暂无评价内容</h5>
                <p>该商品还没有评价信息</p>
            </div>
        </c:if>

        <c:if test="${not empty evaluation}">
            <div class="product-info">
                <img src="${productImage}" class="product-image" alt="${productName}"
                     onerror="this.onerror=null; this.src='data:image/svg+xml;base64,PHN2ZyB3aWR0aD0iMTAwIiBoZWlnaHQ9IjEwMCIgeG1sbnM9Imh0dHA6Ly93d3cudzMub3JnLzIwMDAvc3ZnIj48cmVjdCB3aWR0aD0iMTAwIiBoZWlnaHQ9IjEwMCIgZmlsbD0iI2U5ZWNlZiIvPjx0ZXh0IHg9IjUwJSIgeT0iNTAlIiBmb250LWZhbWlseT0iQXJpYWwiIGZvbnQtc2l6ZT0iMTIiIGZpbGw9IiM5OTk5OTkiIHRleHQtYW5jaG9yPSJtaWRkbGUiIGR5PSIuM2VtIj5ObyBJbWFnZTwvdGV4dD48L3N2Zz4=';">
                <div class="product-details">
                    <h5>${productName}</h5>
                    <div class="text-muted">订单号：${orderNo}</div>
                </div>
            </div>

            <div class="evaluation-content">
                <div class="rating-display">
                    <div class="rating-stars">
                        <c:forEach begin="1" end="5" var="star">
                            <c:choose>
                                <c:when test="${star <= evaluation.stars}">
                                    <i class="fas fa-star"></i>
                                </c:when>
                                <c:otherwise>
                                    <i class="far fa-star"></i>
                                </c:otherwise>
                            </c:choose>
                        </c:forEach>
                    </div>
                    <span class="rating-text">${evaluation.stars} 星评价</span>
                </div>

                <c:if test="${not empty evaluation.content}">
                    <div class="evaluation-text">
                        ${evaluation.content}
                    </div>
                </c:if>
                <c:if test="${empty evaluation.content}">
                    <div class="evaluation-text text-muted">
                        <i>该评价暂无文字内容</i>
                    </div>
                </c:if>
            </div>

            <div class="evaluation-meta">
                <span>
                    <i class="fas fa-calendar me-1"></i>
                    评价时间：<fmt:formatDate value="${evaluation.createTime}" pattern="yyyy-MM-dd HH:mm"/>
                </span>
            </div>
        </c:if>

        <div class="mt-4">
            <a href="user-center" class="btn-back">
                <i class="fas fa-arrow-left"></i>返回个人中心
            </a>
        </div>
    </div>
</div>


</body>
</html>



