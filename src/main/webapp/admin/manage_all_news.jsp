<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html> 
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quản lý tin tức - ABC News Admin</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/style.css">
</head>
<body class="admin-body">
    <!-- Include Sidebar -->
    <aside class="admin-sidebar">
        <div class="sidebar-header">
            <div class="logo">
                <div class="logo-icon">📰</div>
                <span>ABC NEWS</span>
            </div>
            <span class="admin-badge">ADMIN</span>
        </div>
        
        <nav class="sidebar-nav">
            <a href="${pageContext.request.contextPath}/admin" class="nav-item">
                <span class="nav-icon">📊</span>
                <span>Dashboard</span>
            </a>
            <a href="${pageContext.request.contextPath}/admin/manage_all_news" class="nav-item active">
                <span class="nav-icon">📰</span>
                <span>Quản lý tin tức</span>
            </a>
            <a href="${pageContext.request.contextPath}/admin/manage_categories" class="nav-item">
                <span class="nav-icon">📁</span>
                <span>Quản lý chuyên mục</span>
            </a>
            <a href="${pageContext.request.contextPath}/admin/manage_users" class="nav-item">
                <span class="nav-icon">👥</span>
                <span>Quản lý người dùng</span>
            </a>
            <a href="${pageContext.request.contextPath}/index" class="nav-item">
                <span class="nav-icon">🏠</span>
                <span>Về trang chủ</span>
            </a>
        </nav>
        
        <div class="sidebar-footer">
            <div class="user-profile">
                <div class="user-avatar">
                    ${sessionScope.user.fullname.substring(0,1).toUpperCase()}
                </div>
                <div class="user-info">
                    <div class="user-name">${sessionScope.user.fullname}</div>
                    <div class="user-role">Quản trị viên</div>
                </div>
            </div>
            <button class="btn-logout-sidebar" onclick="location.href='${pageContext.request.contextPath}/logout'">
                🚪 Đăng xuất
            </button>
        </div>
    </aside>
    
    <!-- Main Content -->
    <main class="admin-main">
        <!-- Top Bar -->
        <header class="admin-topbar">
            <h1 class="page-title">Quản lý tin tức</h1>
            <div class="topbar-actions">
                <a href="${pageContext.request.contextPath}/admin/add_edit_news" class="btn-primary">
                    ➕ Thêm tin mới
                </a>
            </div>
        </header>
        
        <!-- Alert Messages -->
        <c:if test="${not empty message}">
            <div class="alert alert-success fade-in">
                <span class="alert-icon">✓</span>
                <span>${message}</span>
                <button class="alert-close" onclick="this.parentElement.remove()">×</button>
            </div>
        </c:if>
        
        <c:if test="${param.success eq 'approved'}">
            <div class="alert alert-success fade-in">
                <span class="alert-icon">✓</span>
                <span>Đã duyệt tin thành công!</span>
                <button class="alert-close" onclick="this.parentElement.remove()">×</button>
            </div>
        </c:if>
        
        <c:if test="${param.success eq 'email_sent'}">
            <div class="alert alert-success fade-in">
                <span class="alert-icon">✓</span>
                <span>Đã gửi email đến subscribers thành công!</span>
                <button class="alert-close" onclick="this.parentElement.remove()">×</button>
            </div>
        </c:if>
        
        <c:if test="${param.success eq 'featured'}">
            <div class="alert alert-success fade-in">
                <span class="alert-icon">✓</span>
                <span>Đã đặt tin nổi bật thành công!</span>
                <button class="alert-close" onclick="this.parentElement.remove()">×</button>
            </div>
        </c:if>
        
        <!-- Filter Bar -->
        <section class="filter-section">
            <div class="filter-bar">
                <div class="search-filter">
                    <input type="text" id="searchInput" placeholder="🔍 Tìm kiếm tin tức..." class="search-input-filter" onkeyup="filterNews()">
                </div>
                <div class="filter-controls">
                    <select id="statusFilter" class="filter-select" onchange="filterNews()">
                        <option value="">Tất cả trạng thái</option>
                        <option value="Đã duyệt">Đã duyệt</option>
                        <option value="Chưa duyệt">Chưa duyệt</option>
                    </select>
                    <select id="categoryFilter" class="filter-select" onchange="filterNews()">
                        <option value="">Tất cả chuyên mục</option>
                        <option value="Thời sự">Thời sự</option>
                        <option value="Kinh tế">Kinh tế</option>
                        <option value="Văn hóa">Văn hóa</option>
                        <option value="Thể thao">Thể thao</option>
                        <option value="Công nghệ">Công nghệ</option>
                    </select>
                </div>
            </div>
        </section>
        
        <!-- News Table -->
        <section class="content-section">
            <div class="table-container">
                <table class="data-table-full" id="newsTable">
                    <thead>
                        <tr>
                            <th style="width: 40%;">Tiêu đề</th>
                            <th>Chuyên mục</th>
                            <th>Tác giả</th>
                            <th>Ngày đăng</th>
                            <th>Trạng thái</th>
                            <th>Lượt xem</th>
                            <th style="width: 200px;">Thao tác</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="news" items="${newsList}">
                            <tr class="news-row" data-status="${news.status}" data-category="${news.categoryName}">
                                <td>
                                    <div class="news-cell-full">
                                        <img src="${pageContext.request.contextPath}/uploads/${news.image}" 
                                             alt="${news.title}"
                                             onerror="this.src='${pageContext.request.contextPath}/assets/default-news.jpg'"
                                        />
                                        <div class="news-info-full">
                                            <div class="news-title-full">${news.title}</div>
                                            <div class="news-meta-small">
                                                <c:if test="${news.home}">
                                                    <span class="tag-small tag-featured">🏠 Trang chủ</span>
                                                </c:if>
                                                <c:if test="${news.position != null}">
                                                    <span class="tag-small tag-position">Vị trí ${news.position}</span>
                                                </c:if>
                                            </div>
                                        </div>
                                    </div>
                                </td>
                                <td>
                                    <span class="badge badge-primary">${news.categoryName}</span>
                                </td>
                                <td>
                                    <div class="author-cell">
                                        <div class="author-avatar-tiny">
                                            ${news.authorName.substring(0,1).toUpperCase()}
                                        </div>
                                        <span>${news.authorName}</span>
                                    </div>
                                </td>
                                <td>
                                    <div class="date-cell">
                                        <div class="date-primary">
                                            <fmt:formatDate value="${news.postedDate}" pattern="dd/MM/yyyy"/>
                                        </div>
                                        <div class="date-time">
                                            <fmt:formatDate value="${news.postedDate}" pattern="HH:mm"/>
                                        </div>
                                    </div>
                                </td>
                                <td>
                                    <c:choose>
                                        <c:when test="${news.status eq 'Đã duyệt'}">
                                            <span class="badge badge-success">✓ Đã duyệt</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="badge badge-warning">⏳ Chưa duyệt</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td>
                                    <div class="views-cell">
                                        <span class="views-icon">👁️</span>
                                        <span class="views-count">${news.viewCount}</span>
                                    </div>
                                </td>
                                <td>
                                    <div class="action-buttons-full">
                                        <button class="btn-action btn-edit" 
                                                onclick="location.href='${pageContext.request.contextPath}/admin/add_edit_news?id=${news.id}'"
                                                title="Sửa">
                                            ✏️
                                        </button>
                                        
                                        <c:if test="${news.status ne 'Đã duyệt'}">
                                            <button class="btn-action btn-approve" 
                                                    onclick="location.href='${pageContext.request.contextPath}/admin/approve_news?id=${news.id}'"
                                                    title="Duyệt tin">
                                                ✅
                                            </button>
                                        </c:if>
                                        
                                        <c:if test="${news.status eq 'Đã duyệt'}">
                                            <button class="btn-action btn-email" 
                                                    onclick="if(confirm('Gửi email tin này đến subscribers?')) location.href='${pageContext.request.contextPath}/admin/send_email?id=${news.id}'"
                                                    title="Gửi email">
                                                📧
                                            </button>
                                            
                                            <button class="btn-action btn-feature" 
                                                    onclick="if(confirm('Đặt tin này làm nổi bật?')) location.href='${pageContext.request.contextPath}/admin/feature_news?id=${news.id}'"
                                                    title="Nổi bật">
                                                ⭐
                                            </button>
                                        </c:if>
                                        
                                        <button class="btn-action btn-delete" 
                                                onclick="if(confirm('Bạn có chắc muốn xóa tin này?')) location.href='${pageContext.request.contextPath}/admin/delete_news?id=${news.id}'"
                                                title="Xóa">
                                            🗑️
                                        </button>
                                    </div>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
                
                <c:if test="${empty newsList}">
                    <div class="empty-table">
                        <div class="empty-icon">📭</div>
                        <h3>Chưa có tin tức nào</h3>
                        <p>Hãy thêm tin tức đầu tiên</p>
                        <a href="${pageContext.request.contextPath}/admin/add_edit_news" class="btn-primary">
                            ➕ Thêm tin mới
                        </a>
                    </div>
                </c:if>
            </div>
        </section>
    </main>
    
    <style>
    /* Alert Styles */
    .alert {
        display: flex;
        align-items: center;
        gap: 12px;
        padding: 15px 20px;
        border-radius: 12px;
        margin-bottom: 20px;
        font-weight: 500;
        position: relative;
    }
    
    .alert-success {
        background: #e8f5e9;
        color: #2e7d32;
        border-left: 4px solid #4caf50;
    }
    
    .alert-icon {
        font-size: 20px;
    }
    
    .alert-close {
        position: absolute;
        right: 15px;
        background: none;
        border: none;
        font-size: 24px;
        color: inherit;
        cursor: pointer;
        opacity: 0.6;
        transition: opacity 0.3s;
    }
    
    .alert-close:hover {
        opacity: 1;
    }
    
    /* Filter Section */
    .filter-section {
        margin-bottom: 20px;
    }
    
    .filter-bar {
        background: white;
        padding: 20px;
        border-radius: 12px;
        box-shadow: var(--shadow-sm);
        display: flex;
        gap: 15px;
        flex-wrap: wrap;
    }
    
    .search-filter {
        flex: 1;
        min-width: 250px;
    }
    
    .search-input-filter {
        width: 100%;
        padding: 12px 20px;
        border: 2px solid var(--border-color);
        border-radius: 10px;
        font-size: 14px;
        transition: all 0.3s ease;
    }
    
    .search-input-filter:focus {
        outline: none;
        border-color: var(--primary-color);
        box-shadow: 0 0 0 3px rgba(26,84,144,0.1);
    }
    
    .filter-controls {
        display: flex;
        gap: 10px;
    }
    
    .filter-select {
        padding: 12px 20px;
        border: 2px solid var(--border-color);
        border-radius: 10px;
        font-size: 14px;
        cursor: pointer;
        background: white;
        transition: all 0.3s ease;
    }
    
    .filter-select:focus {
        outline: none;
        border-color: var(--primary-color);
    }
    
    .btn-primary {
        padding: 12px 25px;
        background: var(--primary-color);
        color: white;
        border: none;
        border-radius: 10px;
        font-weight: 600;
        cursor: pointer;
        transition: all 0.3s ease;
        display: inline-block;
    }
    
    .btn-primary:hover {
        background: var(--secondary-color);
        transform: translateY(-2px);
        box-shadow: var(--shadow-md);
    }
    
    /* Content Section */
    .content-section {
        background: white;
        border-radius: 12px;
        box-shadow: var(--shadow-sm);
        overflow: hidden;
    }
    
    .table-container {
        overflow-x: auto;
    }
    
    .data-table-full {
        width: 100%;
        border-collapse: collapse;
    }
    
    .data-table-full thead {
        background: var(--bg-light);
        position: sticky;
        top: 0;
        z-index: 10;
    }
    
    .data-table-full th {
        padding: 15px 12px;
        text-align: left;
        font-weight: 600;
        color: var(--text-dark);
        font-size: 13px;
        text-transform: uppercase;
        letter-spacing: 0.5px;
    }
    
    .data-table-full td {
        padding: 15px 12px;
        border-bottom: 1px solid var(--border-color);
        vertical-align: middle;
    }
    
    .data-table-full tbody tr {
        transition: all 0.3s ease;
    }
    
    .data-table-full tbody tr:hover {
        background: #f8f9fa;
    }
    
    /* News Cell Full */
    .news-cell-full {
        display: flex;
        align-items: center;
        gap: 15px;
    }
    
    .news-cell-full img {
        width: 80px;
        height: 80px;
        object-fit: cover;
        border-radius: 8px;
        flex-shrink: 0;
    }
    
    .news-info-full {
        flex: 1;
        min-width: 0;
    }
    
    .news-title-full {
        font-weight: 600;
        font-size: 14px;
        line-height: 1.4;
        margin-bottom: 6px;
        display: -webkit-box;
        -webkit-line-clamp: 2;
        -webkit-box-orient: vertical;
        overflow: hidden;
    }
    
    .tag-small {
        display: inline-block;
        padding: 3px 8px;
        border-radius: 10px;
        font-size: 11px;
        font-weight: 600;
        margin-right: 5px;
    }
    
    .tag-featured {
        background: #fff3cd;
        color: #856404;
    }
    
    .tag-position {
        background: #cfe2ff;
        color: #084298;
    }
    
    /* Author Cell */
    .author-cell {
        display: flex;
        align-items: center;
        gap: 8px;
    }
    
    .author-avatar-tiny {
        width: 32px;
        height: 32px;
        border-radius: 50%;
        background: var(--primary-color);
        color: white;
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 12px;
        font-weight: 700;
        flex-shrink: 0;
    }
    
    /* Date Cell */
    .date-cell {
        font-size: 13px;
    }
    
    .date-primary {
        font-weight: 500;
        color: var(--text-dark);
    }
    
    .date-time {
        font-size: 11px;
        color: var(--text-light);
        margin-top: 2px;
    }
    
    /* Views Cell */
    .views-cell {
        display: flex;
        align-items: center;
        gap: 5px;
        font-weight: 600;
    }
    
    .views-icon {
        font-size: 16px;
    }
    
    .badge-warning {
        background: #fff3cd;
        color: #856404;
    }
    
    /* Action Buttons Full */
    .action-buttons-full {
        display: flex;
        gap: 6px;
        flex-wrap: wrap;
    }
    
    .btn-action {
        width: 36px;
        height: 36px;
        border: none;
        border-radius: 8px;
        cursor: pointer;
        transition: all 0.3s ease;
        font-size: 16px;
        display: flex;
        align-items: center;
        justify-content: center;
    }
    
    .btn-action:hover {
        transform: translateY(-2px);
        box-shadow: var(--shadow-sm);
    }
    
    .btn-edit {
        background: #e3f2fd;
    }
    
    .btn-edit:hover {
        background: #2196f3;
    }
    
    .btn-approve {
        background: #e8f5e9;
    }
    
    .btn-approve:hover {
        background: #4caf50;
    }
    
    .btn-email {
        background: #fff3cd;
    }
    
    .btn-email:hover {
        background: #ffc107;
    }
    
    .btn-feature {
        background: #fff9c4;
    }
    
    .btn-feature:hover {
        background: #ffeb3b;
    }
    
    .btn-delete {
        background: #ffebee;
    }
    
    .btn-delete:hover {
        background: #f44336;
    }
    
    /* Empty Table */
    .empty-table {
        padding: 60px 20px;
        text-align: center;
    }
    
    .empty-icon {
        font-size: 80px;
        margin-bottom: 20px;
        opacity: 0.5;
    }
    
    .empty-table h3 {
        font-size: 24px;
        margin-bottom: 10px;
        color: var(--text-dark);
    }
    
    .empty-table p {
        font-size: 16px;
        color: var(--text-light);
        margin-bottom: 25px;
    }
    
    /* Responsive */
    @media (max-width: 768px) {
        .filter-bar {
            flex-direction: column;
        }
        
        .filter-controls {
            flex-direction: column;
            width: 100%;
        }
        
        .filter-select {
            width: 100%;
        }
        
        .action-buttons-full {
            justify-content: flex-start;
        }
    }
    </style>
    
    <script>
    function filterNews() {
        const searchValue = document.getElementById('searchInput').value.toLowerCase();
        const statusValue = document.getElementById('statusFilter').value;
        const categoryValue = document.getElementById('categoryFilter').value;
        
        const rows = document.querySelectorAll('.news-row');
        
        rows.forEach(row => {
            const title = row.querySelector('.news-title-full').textContent.toLowerCase();
            const status = row.getAttribute('data-status');
            const category = row.getAttribute('data-category');
            
            const matchesSearch = title.includes(searchValue);
            const matchesStatus = !statusValue || status === statusValue;
            const matchesCategory = !categoryValue || category === categoryValue;
            
            if (matchesSearch && matchesStatus && matchesCategory) {
                row.style.display = '';
            } else {
                row.style.display = 'none';
            }
        });
    }
    </script>
</body>
</html>