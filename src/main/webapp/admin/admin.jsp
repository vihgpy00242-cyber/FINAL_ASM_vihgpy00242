<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html> 
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard - ABC News</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/style.css">
</head>
<body class="admin-body">
    <!-- Sidebar -->
    <aside class="admin-sidebar">
        <div class="sidebar-header">
            <div class="logo">
                <div class="logo-icon">📰</div>
                <span>ABC NEWS</span>
            </div>
            <span class="admin-badge">ADMIN</span>
        </div>
        
        <nav class="sidebar-nav">
            <a href="${pageContext.request.contextPath}/admin" class="nav-item active">
                <span class="nav-icon">📊</span>
                <span>Dashboard</span>
            </a>
            <a href="${pageContext.request.contextPath}/admin/manage_all_news" class="nav-item">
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
            <h1 class="page-title">Dashboard</h1>
            <div class="topbar-actions">
                <button class="btn-icon" onclick="toggleChangePassword()">
                    🔑 Đổi mật khẩu
                </button>
                <button class="btn-icon notification-btn">
                    🔔
                    <span class="notification-badge">3</span>
                </button>
            </div>
        </header>
        
        <!-- Stats Cards -->
        <section class="stats-section">
            <div class="stats-grid">
                <div class="stat-card blue fade-in">
                    <div class="stat-icon">📰</div>
                    <div class="stat-content">
                        <div class="stat-label">Tổng số tin</div>
                        <div class="stat-value">${homeLeft.size() + homeCenter.size()}</div>
                    </div>
                </div>
                
                <div class="stat-card green fade-in">
                    <div class="stat-icon">👥</div>
                    <div class="stat-content">
                        <div class="stat-label">Người dùng</div>
                        <div class="stat-value">${users.size()}</div>
                    </div>
                </div>
                
                <div class="stat-card orange fade-in">
                    <div class="stat-icon">📁</div>
                    <div class="stat-content">
                        <div class="stat-label">Chuyên mục</div>
                        <div class="stat-value">10+</div>
                    </div>
                </div>
                
                <div class="stat-card purple fade-in">
                    <div class="stat-icon">👁️</div>
                    <div class="stat-content">
                        <div class="stat-label">Lượt xem hôm nay</div>
                        <div class="stat-value">1,234</div>
                    </div>
                </div>
            </div>
        </section>
        
        <!-- Quick Actions -->
        <section class="quick-actions-section">
            <h2 class="section-title">Thao tác nhanh</h2>
            <div class="quick-actions-grid">
                <a href="${pageContext.request.contextPath}/admin/add_edit_news" class="action-card fade-in">
                    <div class="action-icon">➕</div>
                    <h3>Thêm tin mới</h3>
                    <p>Tạo bài viết tin tức mới</p>
                </a>
                
                <a href="${pageContext.request.contextPath}/admin/manage_all_news" class="action-card fade-in">
                    <div class="action-icon">✅</div>
                    <h3>Duyệt tin</h3>
                    <p>Phê duyệt tin chờ duyệt</p>
                </a>
                
                <a href="${pageContext.request.contextPath}/admin/manage_users" class="action-card fade-in">
                    <div class="action-icon">👤</div>
                    <h3>Thêm người dùng</h3>
                    <p>Tạo tài khoản mới</p>
                </a>
                
                <a href="${pageContext.request.contextPath}/admin/manage_categories" class="action-card fade-in">
                    <div class="action-icon">📂</div>
                    <h3>Quản lý chuyên mục</h3>
                    <p>Thêm/sửa chuyên mục</p>
                </a>
            </div>
        </section>
        
        <!-- Recent News & Users -->
        <div class="dashboard-grid">
            <!-- Recent News -->
            <section class="dashboard-section fade-in">
                <div class="section-header">
                    <h2 class="section-title">Tin tức gần đây</h2>
                    <a href="${pageContext.request.contextPath}/admin/manage_all_news" class="view-all-link">
                        Xem tất cả →
                    </a>
                </div>
                <div class="news-table-wrapper">
                    <table class="data-table">
                        <thead>
                            <tr>
                                <th>Tiêu đề</th>
                                <th>Vị trí</th>
                                <th>Trạng thái</th>
                                <th>Thao tác</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="news" items="${homeCenter}" begin="0" end="4">
                                <tr>
                                    <td>
                                        <div class="news-cell">
                                            <img src="${pageContext.request.contextPath}/uploads/${news.image}" 
                                                 alt="${news.title}"
                                                 onerror="this.src='${pageContext.request.contextPath}/assets/default-news.jpg'"
                                            />
                                            <div class="news-info">
                                                <div class="news-title-short">${news.title}</div>
                                                <div class="news-meta-small">Vị trí: ${news.position}</div>
                                            </div>
                                        </div>
                                    </td>
                                    <td>
                                        <span class="badge badge-primary">Pos ${news.position}</span>
                                    </td>
                                    <td>
                                        <span class="badge badge-success">Đã duyệt</span>
                                    </td>
                                    <td>
                                        <div class="action-buttons">
                                            <button class="btn-icon-sm btn-edit" title="Sửa">✏️</button>
                                            <button class="btn-icon-sm btn-delete" title="Xóa">🗑️</button>
                                        </div>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </section>
            
            <!-- Recent Users -->
            <section class="dashboard-section fade-in">
                <div class="section-header">
                    <h2 class="section-title">Người dùng mới</h2>
                    <a href="${pageContext.request.contextPath}/admin/manage_users" class="view-all-link">
                        Xem tất cả →
                    </a>
                </div>
                <div class="users-list">
                    <c:forEach var="user" items="${users}" begin="0" end="4">
                        <div class="user-item">
                            <div class="user-avatar-small">
                                ${user.fullname.substring(0,1).toUpperCase()}
                            </div>
                            <div class="user-details">
                                <div class="user-name-small">${user.fullname}</div>
                                <div class="user-email-small">${user.email}</div>
                            </div>
                            <c:choose>
                                <c:when test="${user.role}">
                                    <span class="badge badge-danger">Admin</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="badge badge-info">Reporter</span>
                                </c:otherwise>
                            </c:choose>
                        </div>
                    </c:forEach>
                </div>
            </section>
        </div>
    </main>
    
    <!-- Change Password Modal -->
    <div id="changePasswordModal" class="modal" style="display:none;">
        <div class="modal-overlay" onclick="toggleChangePassword()"></div>
        <div class="modal-content">
            <div class="modal-header">
                <h2>Đổi mật khẩu</h2>
                <button class="modal-close" onclick="toggleChangePassword()">&times;</button>
            </div>
            <form action="${pageContext.request.contextPath}/changePassword" method="post" class="change-password-form">
                <div class="form-group">
                    <label>Mật khẩu cũ</label>
                    <input type="password" name="oldPassword" required placeholder="Nhập mật khẩu cũ" />
                </div>
                <div class="form-group">
                    <label>Mật khẩu mới</label>
                    <input type="password" name="newPassword" required placeholder="Nhập mật khẩu mới" />
                </div>
                <div class="form-group">
                    <label>Xác nhận mật khẩu mới</label>
                    <input type="password" name="confirmPassword" required placeholder="Nhập lại mật khẩu mới" />
                </div>
                <button type="submit" class="btn-submit">Đổi mật khẩu</button>
            </form>
        </div>
    </div>
    
    <style>
    /* Admin Layout */
    .admin-body {
        display: flex;
        min-height: 100vh;
        background: #f5f7fa;
    }
    
    /* Sidebar */
    .admin-sidebar {
        width: 280px;
        background: linear-gradient(180deg, #1a5490 0%, #0d3a6b 100%);
        color: white;
        display: flex;
        flex-direction: column;
        position: fixed;
        height: 100vh;
        overflow-y: auto;
        z-index: 100;
    }
    
    .sidebar-header {
        padding: 25px 20px;
        border-bottom: 1px solid rgba(255,255,255,0.1);
    }
    
    .sidebar-header .logo {
        margin-bottom: 10px;
        font-size: 24px;
    }
    
    .admin-badge {
        display: inline-block;
        background: var(--accent-color);
        padding: 4px 12px;
        border-radius: 12px;
        font-size: 11px;
        font-weight: 700;
        letter-spacing: 1px;
    }
    
    .sidebar-nav {
        flex: 1;
        padding: 20px 0;
    }
    
    .nav-item {
        display: flex;
        align-items: center;
        gap: 12px;
        padding: 14px 20px;
        color: rgba(255,255,255,0.8);
        transition: all 0.3s ease;
        border-left: 3px solid transparent;
    }
    
    .nav-item:hover {
        background: rgba(255,255,255,0.1);
        color: white;
        border-left-color: var(--accent-color);
    }
    
    .nav-item.active {
        background: rgba(255,255,255,0.15);
        color: white;
        border-left-color: var(--accent-color);
        font-weight: 600;
    }
    
    .nav-icon {
        font-size: 20px;
    }
    
    .sidebar-footer {
        padding: 20px;
        border-top: 1px solid rgba(255,255,255,0.1);
    }
    
    .user-profile {
        display: flex;
        align-items: center;
        gap: 12px;
        margin-bottom: 15px;
    }
    
    .user-avatar {
        width: 45px;
        height: 45px;
        border-radius: 50%;
        background: var(--accent-color);
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 18px;
        font-weight: 700;
    }
    
    .user-info {
        flex: 1;
    }
    
    .user-name {
        font-weight: 600;
        font-size: 15px;
    }
    
    .user-role {
        font-size: 12px;
        opacity: 0.8;
    }
    
    .btn-logout-sidebar {
        width: 100%;
        padding: 10px;
        background: rgba(255,255,255,0.1);
        border: 1px solid rgba(255,255,255,0.2);
        border-radius: 8px;
        color: white;
        cursor: pointer;
        transition: all 0.3s ease;
        font-weight: 500;
    }
    
    .btn-logout-sidebar:hover {
        background: var(--accent-color);
        border-color: var(--accent-color);
    }
    
    /* Main Content */
    .admin-main {
        flex: 1;
        margin-left: 280px;
        padding: 30px;
    }
    
    .admin-topbar {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-bottom: 30px;
        background: white;
        padding: 20px 25px;
        border-radius: 12px;
        box-shadow: var(--shadow-sm);
    }
    
    .page-title {
        font-size: 28px;
        font-weight: 700;
        color: var(--text-dark);
    }
    
    .topbar-actions {
        display: flex;
        gap: 10px;
    }
    
    .btn-icon {
        padding: 10px 20px;
        background: var(--bg-light);
        border: none;
        border-radius: 8px;
        cursor: pointer;
        transition: all 0.3s ease;
        font-weight: 500;
    }
    
    .btn-icon:hover {
        background: var(--primary-color);
        color: white;
        transform: translateY(-2px);
    }
    
    .notification-btn {
        position: relative;
    }
    
    .notification-badge {
        position: absolute;
        top: -5px;
        right: -5px;
        background: var(--accent-color);
        color: white;
        font-size: 10px;
        padding: 3px 6px;
        border-radius: 10px;
        font-weight: 700;
    }
    
    /* Stats Cards */
    .stats-section {
        margin-bottom: 30px;
    }
    
    .stats-grid {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
        gap: 20px;
    }
    
    .stat-card {
        background: white;
        padding: 25px;
        border-radius: 12px;
        box-shadow: var(--shadow-sm);
        display: flex;
        align-items: center;
        gap: 20px;
        transition: all 0.3s ease;
    }
    
    .stat-card:hover {
        transform: translateY(-5px);
        box-shadow: var(--shadow-md);
    }
    
    .stat-icon {
        width: 60px;
        height: 60px;
        border-radius: 12px;
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 28px;
    }
    
    .stat-card.blue .stat-icon {
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    }
    
    .stat-card.green .stat-icon {
        background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
    }
    
    .stat-card.orange .stat-icon {
        background: linear-gradient(135deg, #4facfe 0%, #00f2fe 100%);
    }
    
    .stat-card.purple .stat-icon {
        background: linear-gradient(135deg, #43e97b 0%, #38f9d7 100%);
    }
    
    .stat-content {
        flex: 1;
    }
    
    .stat-label {
        font-size: 14px;
        color: var(--text-light);
        margin-bottom: 5px;
    }
    
    .stat-value {
        font-size: 28px;
        font-weight: 700;
        color: var(--text-dark);
    }
    
    /* Quick Actions */
    .quick-actions-section {
        margin-bottom: 30px;
    }
    
    .section-title {
        font-size: 22px;
        font-weight: 700;
        color: var(--text-dark);
        margin-bottom: 20px;
    }
    
    .quick-actions-grid {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
        gap: 20px;
    }
    
    .action-card {
        background: white;
        padding: 25px;
        border-radius: 12px;
        box-shadow: var(--shadow-sm);
        text-align: center;
        transition: all 0.3s ease;
    }
    
    .action-card:hover {
        transform: translateY(-5px);
        box-shadow: var(--shadow-md);
        border: 2px solid var(--primary-color);
    }
    
    .action-icon {
        width: 60px;
        height: 60px;
        background: var(--bg-light);
        border-radius: 50%;
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 28px;
        margin: 0 auto 15px;
    }
    
    .action-card h3 {
        font-size: 16px;
        font-weight: 600;
        margin-bottom: 8px;
        color: var(--text-dark);
    }
    
    .action-card p {
        font-size: 13px;
        color: var(--text-light);
    }
    
    /* Dashboard Grid */
    .dashboard-grid {
        display: grid;
        grid-template-columns: 2fr 1fr;
        gap: 20px;
        margin-bottom: 30px;
    }
    
    .dashboard-section {
        background: white;
        padding: 25px;
        border-radius: 12px;
        box-shadow: var(--shadow-sm);
    }
    
    .section-header {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-bottom: 20px;
        padding-bottom: 15px;
        border-bottom: 2px solid var(--border-color);
    }
    
    .view-all-link {
        color: var(--primary-color);
        font-size: 14px;
        font-weight: 500;
        transition: color 0.3s;
    }
    
    .view-all-link:hover {
        color: var(--accent-color);
    }
    
    /* Data Table */
    .news-table-wrapper {
        overflow-x: auto;
    }
    
    .data-table {
        width: 100%;
        border-collapse: collapse;
    }
    
    .data-table thead {
        background: var(--bg-light);
    }
    
    .data-table th {
        padding: 12px;
        text-align: left;
        font-weight: 600;
        color: var(--text-dark);
        font-size: 13px;
    }
    
    .data-table td {
        padding: 12px;
        border-bottom: 1px solid var(--border-color);
    }
    
    .news-cell {
        display: flex;
        align-items: center;
        gap: 12px;
    }
    
    .news-cell img {
        width: 50px;
        height: 50px;
        object-fit: cover;
        border-radius: 8px;
    }
    
    .news-title-short {
        font-weight: 500;
        font-size: 14px;
        display: -webkit-box;
        -webkit-line-clamp: 2;
        -webkit-box-orient: vertical;
        overflow: hidden;
    }
    
    .news-meta-small {
        font-size: 12px;
        color: var(--text-light);
        margin-top: 3px;
    }
    
    .badge {
        padding: 4px 10px;
        border-radius: 12px;
        font-size: 11px;
        font-weight: 600;
        text-transform: uppercase;
    }
    
    .badge-primary { background: #e3f2fd; color: #1976d2; }
    .badge-success { background: #e8f5e9; color: #388e3c; }
    .badge-danger { background: #ffebee; color: #d32f2f; }
    .badge-info { background: #e1f5fe; color: #0288d1; }
    
    .action-buttons {
        display: flex;
        gap: 8px;
    }
    
    .btn-icon-sm {
        width: 32px;
        height: 32px;
        border: none;
        border-radius: 6px;
        cursor: pointer;
        transition: all 0.3s ease;
        font-size: 14px;
    }
    
    .btn-edit {
        background: #e3f2fd;
    }
    
    .btn-edit:hover {
        background: #1976d2;
    }
    
    .btn-delete {
        background: #ffebee;
    }
    
    .btn-delete:hover {
        background: #d32f2f;
    }
    
    /* Users List */
    .users-list {
        display: flex;
        flex-direction: column;
        gap: 12px;
    }
    
    .user-item {
        display: flex;
        align-items: center;
        gap: 12px;
        padding: 12px;
        background: var(--bg-light);
        border-radius: 8px;
        transition: all 0.3s ease;
    }
    
    .user-item:hover {
        background: #e3f2fd;
    }
    
    .user-avatar-small {
        width: 40px;
        height: 40px;
        border-radius: 50%;
        background: var(--primary-color);
        color: white;
        display: flex;
        align-items: center;
        justify-content: center;
        font-weight: 700;
        flex-shrink: 0;
    }
    
    .user-details {
        flex: 1;
    }
    
    .user-name-small {
        font-weight: 600;
        font-size: 14px;
    }
    
    .user-email-small {
        font-size: 12px;
        color: var(--text-light);
    }
    
    /* Responsive */
    @media (max-width: 1024px) {
        .admin-sidebar {
            transform: translateX(-100%);
        }
        
        .admin-main {
            margin-left: 0;
        }
        
        .dashboard-grid {
            grid-template-columns: 1fr;
        }
    }
    </style>
    
    <script>
    function toggleChangePassword() {
        const modal = document.getElementById('changePasswordModal');
        if (modal.style.display === 'none') {
            modal.style.display = 'flex';
            document.body.style.overflow = 'hidden';
        } else {
            modal.style.display = 'none';
            document.body.style.overflow = 'auto';
        }
    }
    </script>
</body>
</html>