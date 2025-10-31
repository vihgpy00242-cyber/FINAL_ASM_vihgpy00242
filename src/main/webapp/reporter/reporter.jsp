<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Reporter Dashboard - ABC News</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/style.css">
</head>
<body class="admin-body reporter-body">
    <!-- Sidebar -->
    <aside class="admin-sidebar reporter-sidebar">
        <div class="sidebar-header">
            <div class="logo">
                <div class="logo-icon">📰</div>
                <span>ABC NEWS</span>
            </div>
            <span class="reporter-badge">REPORTER</span>
        </div>
        
        <nav class="sidebar-nav">
            <a href="${pageContext.request.contextPath}/reporter" class="nav-item active">
                <span class="nav-icon">📊</span>
                <span>Dashboard</span>
            </a>
            <a href="${pageContext.request.contextPath}/admin/add_edit_news" class="nav-item">
                <span class="nav-icon">➕</span>
                <span>Viết tin mới</span>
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
                    <div class="user-role">Phóng viên</div>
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
            <div>
                <h1 class="page-title">Xin chào, ${sessionScope.user.fullname}! 👋</h1>
                <p class="page-subtitle">Quản lý bài viết của bạn</p>
            </div>
            <div class="topbar-actions">
                <button class="btn-icon" onclick="toggleChangePassword()">
                    🔑 Đổi mật khẩu
                </button>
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
        
        <!-- Stats Cards for Reporter -->
        <section class="stats-section">
            <div class="stats-grid">
                <div class="stat-card blue fade-in">
                    <div class="stat-icon">📰</div>
                    <div class="stat-content">
                        <div class="stat-label">Tổng bài viết</div>
                        <div class="stat-value">${newsList.size()}</div>
                    </div>
                </div>
                
                <div class="stat-card green fade-in">
                    <div class="stat-icon">✅</div>
                    <div class="stat-content">
                        <div class="stat-label">Đã duyệt</div>
                        <div class="stat-value">
                            <c:set var="approvedCount" value="0"/>
                            <c:forEach var="news" items="${newsList}">
                                <c:if test="${news.status eq 'Đã duyệt'}">
                                    <c:set var="approvedCount" value="${approvedCount + 1}"/>
                                </c:if>
                            </c:forEach>
                            ${approvedCount}
                        </div>
                    </div>
                </div>
                
                <div class="stat-card orange fade-in">
                    <div class="stat-icon">⏳</div>
                    <div class="stat-content">
                        <div class="stat-label">Chờ duyệt</div>
                        <div class="stat-value">
                            <c:set var="pendingCount" value="0"/>
                            <c:forEach var="news" items="${newsList}">
                                <c:if test="${news.status ne 'Đã duyệt'}">
                                    <c:set var="pendingCount" value="${pendingCount + 1}"/>
                                </c:if>
                            </c:forEach>
                            ${pendingCount}
                        </div>
                    </div>
                </div>
                
                <div class="stat-card purple fade-in">
                    <div class="stat-icon">👁️</div>
                    <div class="stat-content">
                        <div class="stat-label">Tổng lượt xem</div>
                        <div class="stat-value">
                            <c:set var="totalViews" value="0"/>
                            <c:forEach var="news" items="${newsList}">
                                <c:set var="totalViews" value="${totalViews + news.viewCount}"/>
                            </c:forEach>
                            ${totalViews}
                        </div>
                    </div>
                </div>
            </div>
        </section>
        
        <!-- Quick Action -->
        <section class="quick-action-single">
            <a href="${pageContext.request.contextPath}/admin/add_edit_news" class="action-card-large fade-in">
                <div class="action-large-icon">✍️</div>
                <div class="action-large-content">
                    <h2>Viết bài viết mới</h2>
                    <p>Tạo và chia sẻ tin tức mới với độc giả</p>
                </div>
                <div class="action-large-arrow">→</div>
            </a>
        </section>
        
        <!-- My Articles -->
        <section class="content-section">
            <div class="section-header-full">
                <h2 class="section-title">Bài viết của tôi</h2>
                <div class="filter-tabs">
                    <button class="tab-btn active" onclick="filterByStatus('all')">Tất cả</button>
                    <button class="tab-btn" onclick="filterByStatus('Đã duyệt')">Đã duyệt</button>
                    <button class="tab-btn" onclick="filterByStatus('Chưa duyệt')">Chờ duyệt</button>
                </div>
            </div>
            
            <c:choose>
                <c:when test="${not empty newsList}">
                    <div class="articles-grid" id="articlesGrid">
                        <c:forEach var="news" items="${newsList}">
                            <article class="article-card fade-in" data-status="${news.status}">
                                <div class="article-image-wrapper">
                                    <img src="${pageContext.request.contextPath}/uploads/${news.image}" 
                                         alt="${news.title}"
                                         onerror="this.src='${pageContext.request.contextPath}/assets/default-news.jpg'"
                                    />
                                    <div class="article-status-badge">
                                        <c:choose>
                                            <c:when test="${news.status eq 'Đã duyệt'}">
                                                <span class="status-approved">✓ Đã duyệt</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="status-pending">⏳ Chờ duyệt</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </div>
                                </div>
                                <div class="article-content-card">
                                    <h3 class="article-title-card">${news.title}</h3>
                                    <div class="article-meta-card">
                                        <span>📅 <fmt:formatDate value="${news.postedDate}" pattern="dd/MM/yyyy"/></span>
                                        <span>👁️ ${news.viewCount} lượt xem</span>
                                    </div>
                                    <div class="article-actions-card">
                                        <a href="${pageContext.request.contextPath}/detail?id=${news.id}" 
                                           class="btn-view" target="_blank">
                                            👁️ Xem
                                        </a>
                                        <a href="${pageContext.request.contextPath}/admin/add_edit_news?id=${news.id}" 
                                           class="btn-edit-card">
                                            ✏️ Sửa
                                        </a>
                                        <button class="btn-delete-card" 
                                                onclick="if(confirm('Bạn có chắc muốn xóa bài viết này?')) location.href='${pageContext.request.contextPath}/delete_news?id=${news.id}'">
                                            🗑️ Xóa
                                        </button>
                                    </div>
                                </div>
                            </article>
                        </c:forEach>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="empty-table">
                        <div class="empty-icon">📝</div>
                        <h3>Chưa có bài viết nào</h3>
                        <p>Hãy bắt đầu viết bài viết đầu tiên của bạn</p>
                        <a href="${pageContext.request.contextPath}/admin/add_edit_news" class="btn-primary">
                            ✍️ Viết bài mới
                        </a>
                    </div>
                </c:otherwise>
            </c:choose>
        </section>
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
    /* Reporter Specific Styles */
    .reporter-body {
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        background-attachment: fixed;
    }
    
    .reporter-sidebar {
        background: linear-gradient(180deg, #667eea 0%, #5568d3 100%);
    }
    
    .reporter-badge {
        display: inline-block;
        background: #ffd700;
        color: #1a1a1a;
        padding: 4px 12px;
        border-radius: 12px;
        font-size: 11px;
        font-weight: 700;
        letter-spacing: 1px;
    }
    
    .page-subtitle {
        font-size: 14px;
        color: var(--text-light);
        margin-top: 5px;
    }
    
    /* Quick Action Single */
    .quick-action-single {
        margin-bottom: 30px;
    }
    
    .action-card-large {
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        padding: 35px;
        border-radius: 15px;
        display: flex;
        align-items: center;
        gap: 25px;
        box-shadow: var(--shadow-lg);
        transition: all 0.3s ease;
        color: white;
    }
    
    .action-card-large:hover {
        transform: translateY(-5px);
        box-shadow: 0 12px 40px rgba(102, 126, 234, 0.4);
    }
    
    .action-large-icon {
        width: 80px;
        height: 80px;
        background: rgba(255,255,255,0.2);
        border-radius: 20px;
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 40px;
        flex-shrink: 0;
    }
    
    .action-large-content {
        flex: 1;
    }
    
    .action-large-content h2 {
        font-size: 24px;
        margin-bottom: 8px;
    }
    
    .action-large-content p {
        font-size: 15px;
        opacity: 0.9;
    }
    
    .action-large-arrow {
        font-size: 40px;
        opacity: 0.7;
        transition: transform 0.3s ease;
    }
    
    .action-card-large:hover .action-large-arrow {
        transform: translateX(10px);
    }
    
    /* Section Header Full */
    .section-header-full {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-bottom: 25px;
        flex-wrap: wrap;
        gap: 15px;
    }
    
    .filter-tabs {
        display: flex;
        gap: 8px;
        background: var(--bg-light);
        padding: 5px;
        border-radius: 10px;
    }
    
    .tab-btn {
        padding: 10px 20px;
        border: none;
        border-radius: 8px;
        background: transparent;
        color: var(--text-dark);
        font-weight: 500;
        cursor: pointer;
        transition: all 0.3s ease;
    }
    
    .tab-btn:hover {
        background: white;
    }
    
    .tab-btn.active {
        background: var(--primary-color);
        color: white;
        box-shadow: var(--shadow-sm);
    }
    
    /* Articles Grid */
    .articles-grid {
        display: grid;
        grid-template-columns: repeat(auto-fill, minmax(320px, 1fr));
        gap: 25px;
    }
    
    .article-card {
        background: white;
        border-radius: 15px;
        overflow: hidden;
        box-shadow: var(--shadow-sm);
        transition: all 0.3s ease;
    }
    
    .article-card:hover {
        transform: translateY(-8px);
        box-shadow: var(--shadow-lg);
    }
    
    .article-image-wrapper {
        position: relative;
        height: 200px;
        overflow: hidden;
    }
    
    .article-image-wrapper img {
        width: 100%;
        height: 100%;
        object-fit: cover;
        transition: transform 0.5s ease;
    }
    
    .article-card:hover .article-image-wrapper img {
        transform: scale(1.1);
    }
    
    .article-status-badge {
        position: absolute;
        top: 15px;
        right: 15px;
    }
    
    .status-approved {
        background: #4caf50;
        color: white;
        padding: 6px 14px;
        border-radius: 20px;
        font-size: 12px;
        font-weight: 600;
        box-shadow: 0 2px 8px rgba(76, 175, 80, 0.4);
    }
    
    .status-pending {
        background: #ff9800;
        color: white;
        padding: 6px 14px;
        border-radius: 20px;
        font-size: 12px;
        font-weight: 600;
        box-shadow: 0 2px 8px rgba(255, 152, 0, 0.4);
    }
    
    .article-content-card {
        padding: 20px;
    }
    
    .article-title-card {
        font-size: 18px;
        font-weight: 600;
        line-height: 1.4;
        margin-bottom: 12px;
        color: var(--text-dark);
        display: -webkit-box;
        -webkit-line-clamp: 2;
        -webkit-box-orient: vertical;
        overflow: hidden;
    }
    
    .article-meta-card {
        display: flex;
        gap: 15px;
        font-size: 13px;
        color: var(--text-light);
        margin-bottom: 15px;
        padding-bottom: 15px;
        border-bottom: 1px solid var(--border-color);
    }
    
    .article-actions-card {
        display: flex;
        gap: 8px;
    }
    
    .btn-view, .btn-edit-card, .btn-delete-card {
        flex: 1;
        padding: 10px;
        border: none;
        border-radius: 8px;
        cursor: pointer;
        font-weight: 500;
        font-size: 13px;
        transition: all 0.3s ease;
        text-align: center;
    }
    
    .btn-view {
        background: #e3f2fd;
        color: #1976d2;
    }
    
    .btn-view:hover {
        background: #2196f3;
        color: white;
        transform: translateY(-2px);
    }
    
    .btn-edit-card {
        background: #fff3cd;
        color: #856404;
    }
    
    .btn-edit-card:hover {
        background: #ffc107;
        color: white;
        transform: translateY(-2px);
    }
    
    .btn-delete-card {
        background: #ffebee;
        color: #c62828;
    }
    
    .btn-delete-card:hover {
        background: #f44336;
        color: white;
        transform: translateY(-2px);
    }
    
    /* Modal Styles */
    .modal {
        position: fixed;
        top: 0;
        left: 0;
        width: 100%;
        height: 100%;
        z-index: 9999;
        display: flex;
        align-items: center;
        justify-content: center;
    }
    
    .modal-overlay {
        position: absolute;
        top: 0;
        left: 0;
        width: 100%;
        height: 100%;
        background: rgba(0,0,0,0.7);
        backdrop-filter: blur(5px);
    }
    
    .modal-content {
        position: relative;
        background: white;
        border-radius: 15px;
        width: 90%;
        max-width: 500px;
        padding: 30px;
        box-shadow: 0 10px 40px rgba(0,0,0,0.3);
        animation: slideDown 0.3s ease;
    }
    
    @keyframes slideDown {
        from {
            opacity: 0;
            transform: translateY(-50px);
        }
        to {
            opacity: 1;
            transform: translateY(0);
        }
    }
    
    .modal-header {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-bottom: 25px;
        padding-bottom: 15px;
        border-bottom: 2px solid #e0e0e0;
    }
    
    .modal-header h2 {
        font-size: 24px;
        color: var(--primary-color);
    }
    
    .modal-close {
        font-size: 32px;
        border: none;
        background: none;
        cursor: pointer;
        color: #999;
        transition: color 0.3s;
    }
    
    .modal-close:hover {
        color: var(--accent-color);
    }
    
    .change-password-form .form-group {
        margin-bottom: 20px;
    }
    
    .change-password-form label {
        display: block;
        font-weight: 600;
        margin-bottom: 8px;
        color: var(--text-dark);
    }
    
    .change-password-form input {
        width: 100%;
        padding: 12px 15px;
        border: 2px solid #e0e0e0;
        border-radius: 8px;
        font-size: 15px;
        transition: all 0.3s;
    }
    
    .change-password-form input:focus {
        outline: none;
        border-color: var(--primary-color);
        box-shadow: 0 0 0 3px rgba(26,84,144,0.1);
    }
    
    .btn-submit {
        width: 100%;
        padding: 14px;
        background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
        color: white;
        border: none;
        border-radius: 8px;
        font-size: 16px;
        font-weight: 600;
        cursor: pointer;
        transition: all 0.3s;
    }
    
    .btn-submit:hover {
        transform: translateY(-2px);
        box-shadow: 0 5px 15px rgba(26,84,144,0.3);
    }
    
    /* Responsive */
    @media (max-width: 1024px) {
        .articles-grid {
            grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
        }
    }
    
    @media (max-width: 768px) {
        .action-card-large {
            flex-direction: column;
            text-align: center;
            padding: 30px 25px;
        }
        
        .action-large-arrow {
            display: none;
        }
        
        .filter-tabs {
            width: 100%;
            justify-content: center;
        }
        
        .articles-grid {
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
    
    function filterByStatus(status) {
        // Update active tab
        document.querySelectorAll('.tab-btn').forEach(btn => {
            btn.classList.remove('active');
        });
        event.target.classList.add('active');
        
        // Filter articles
        const articles = document.querySelectorAll('.article-card');
        articles.forEach(article => {
            const articleStatus = article.getAttribute('data-status');
            if (status === 'all' || articleStatus === status) {
                article.style.display = 'block';
            } else {
                article.style.display = 'none';
            }
        });
    }
    
    // Smooth scroll
    document.addEventListener('DOMContentLoaded', function() {
        const observer = new IntersectionObserver((entries) => {
            entries.forEach(entry => {
                if (entry.isIntersecting) {
                    entry.target.style.opacity = '1';
                    entry.target.style.transform = 'translateY(0)';
                }
            });
        }, { threshold: 0.1 });
        
        document.querySelectorAll('.article-card').forEach(card => {
            card.style.opacity = '0';
            card.style.transform = 'translateY(20px)';
            card.style.transition = 'all 0.5s ease';
            observer.observe(card);
        });
    });
    </script>
</body>
</html>