<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="vi"> 
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quản lý chuyên mục - ABC News Admin</title>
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
            <a href="${pageContext.request.contextPath}/admin" class="nav-item">
                <span class="nav-icon">📊</span>
                <span>Dashboard</span>
            </a>
            <a href="${pageContext.request.contextPath}/admin/manage_all_news" class="nav-item">
                <span class="nav-icon">📰</span>
                <span>Quản lý tin tức</span>
            </a>
            <a href="${pageContext.request.contextPath}/admin/manage_categories" class="nav-item active">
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
            <h1 class="page-title">Quản lý chuyên mục</h1>
            <div class="topbar-actions">
                <button class="btn-primary" onclick="openAddModal()">
                    ➕ Thêm chuyên mục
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
        
        <!-- Stats Cards -->
        <section class="stats-section">
            <div class="stats-grid-mini">
                <div class="stat-card blue fade-in">
                    <div class="stat-icon">📁</div>
                    <div class="stat-content">
                        <div class="stat-label">Tổng chuyên mục</div>
                        <div class="stat-value">${categories.size()}</div>
                    </div>
                </div>
                
                <div class="stat-card green fade-in">
                    <div class="stat-icon">✅</div>
                    <div class="stat-content">
                        <div class="stat-label">Đang hoạt động</div>
                        <div class="stat-value">${categories.size()}</div>
                    </div>
                </div>
            </div>
        </section>
        
        <!-- Categories Grid -->
        <section class="content-section">
            <div class="categories-grid">
                <c:forEach var="category" items="${categories}">
                    <div class="category-card fade-in">
                        <div class="category-card-header">
                            <div class="category-icon-large">📁</div>
                            <div class="category-actions-dropdown">
                                <button class="btn-dropdown" onclick="toggleDropdown(this)">⋮</button>
                                <div class="dropdown-menu">
                                    <button onclick="openEditModal('${category.id}', '${category.name}')">
                                        ✏️ Chỉnh sửa
                                    </button>
                                    <button onclick="confirmDelete('${category.id}', '${category.name}')" class="text-danger">
                                        🗑️ Xóa
                                    </button>
                                </div>
                            </div>
                        </div>
                        <div class="category-card-body">
                            <h3 class="category-name">${category.name}</h3>
                            <p class="category-id">ID: ${category.id}</p>
                            <div class="category-stats">
                                <span class="stat-item">
                                    <span class="stat-icon">📰</span>
                                    <span>0 tin tức</span>
                                </span>
                            </div>
                        </div>
                        <div class="category-card-footer">
                            <a href="${pageContext.request.contextPath}/category?name=${category.name}" 
                               class="btn-view-category" target="_blank">
                                👁️ Xem chuyên mục
                            </a>
                        </div>
                    </div>
                </c:forEach>
            </div>
            
            <c:if test="${empty categories}">
                <div class="empty-table">
                    <div class="empty-icon">📁</div>
                    <h3>Chưa có chuyên mục nào</h3>
                    <p>Hãy thêm chuyên mục đầu tiên</p>
                    <button class="btn-primary" onclick="openAddModal()">
                        ➕ Thêm chuyên mục
                    </button>
                </div>
            </c:if>
        </section>
    </main>
    
    <!-- Add Category Modal -->
    <div id="addModal" class="modal" style="display:none;">
        <div class="modal-overlay" onclick="closeAddModal()"></div>
        <div class="modal-content modal-medium">
            <div class="modal-header">
                <h2>➕ Thêm chuyên mục mới</h2>
                <button class="modal-close" onclick="closeAddModal()">&times;</button>
            </div>
            <form action="${pageContext.request.contextPath}/admin/add_category" method="post" class="modal-form">
                <div class="form-group">
                    <label class="form-label-modern">
                        <span class="label-icon">📝</span>
                        Tên chuyên mục <span class="required">*</span>
                    </label>
                    <input type="text" 
                           name="categoryName" 
                           class="form-input-modern" 
                           placeholder="Ví dụ: Công nghệ, Thể thao..." 
                           required
                           maxlength="100">
                    <div class="input-hint">Tên chuyên mục nên ngắn gọn và dễ hiểu</div>
                </div>
                <div class="modal-actions">
                    <button type="submit" class="btn-submit-modern">
                        ➕ Thêm chuyên mục
                    </button>
                    <button type="button" class="btn-cancel-modern" onclick="closeAddModal()">
                        Hủy
                    </button>
                </div>
            </form>
        </div>
    </div>
    
    <!-- Edit Category Modal -->
    <div id="editModal" class="modal" style="display:none;">
        <div class="modal-overlay" onclick="closeEditModal()"></div>
        <div class="modal-content modal-medium">
            <div class="modal-header">
                <h2>✏️ Chỉnh sửa chuyên mục</h2>
                <button class="modal-close" onclick="closeEditModal()">&times;</button>
            </div>
            <form action="${pageContext.request.contextPath}/admin/edit_category" method="post" class="modal-form">
                <input type="hidden" name="categoryId" id="editCategoryId">
                <div class="form-group">
                    <label class="form-label-modern">
                        <span class="label-icon">📝</span>
                        Tên chuyên mục <span class="required">*</span>
                    </label>
                    <input type="text" 
                           name="categoryName" 
                           id="editCategoryName"
                           class="form-input-modern" 
                           placeholder="Nhập tên chuyên mục..." 
                           required
                           maxlength="100">
                </div>
                <div class="modal-actions">
                    <button type="submit" class="btn-submit-modern">
                        💾 Cập nhật
                    </button>
                    <button type="button" class="btn-cancel-modern" onclick="closeEditModal()">
                        Hủy
                    </button>
                </div>
            </form>
        </div>
    </div>
    
    <style>
    /* Stats Grid Mini */
    .stats-grid-mini {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
        gap: 20px;
        margin-bottom: 30px;
    }
    
    /* Categories Grid */
    .categories-grid {
        display: grid;
        grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
        gap: 25px;
    }
    
    .category-card {
        background: white;
        border-radius: 15px;
        overflow: hidden;
        box-shadow: var(--shadow-sm);
        transition: all 0.3s ease;
        border: 2px solid transparent;
    }
    
    .category-card:hover {
        transform: translateY(-8px);
        box-shadow: var(--shadow-lg);
        border-color: var(--primary-color);
    }
    
    .category-card-header {
        background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
        padding: 30px 25px;
        position: relative;
        text-align: center;
    }
    
    .category-icon-large {
        font-size: 60px;
        margin-bottom: 10px;
        filter: drop-shadow(0 4px 8px rgba(0,0,0,0.2));
    }
    
    .category-actions-dropdown {
        position: absolute;
        top: 15px;
        right: 15px;
    }
    
    .btn-dropdown {
        width: 36px;
        height: 36px;
        border-radius: 50%;
        border: none;
        background: rgba(255,255,255,0.2);
        color: white;
        font-size: 24px;
        cursor: pointer;
        transition: all 0.3s ease;
    }
    
    .btn-dropdown:hover {
        background: rgba(255,255,255,0.3);
        transform: rotate(90deg);
    }
    
    .dropdown-menu {
        position: absolute;
        top: 45px;
        right: 0;
        background: white;
        border-radius: 10px;
        box-shadow: var(--shadow-lg);
        min-width: 180px;
        display: none;
        z-index: 100;
        overflow: hidden;
    }
    
    .dropdown-menu.show {
        display: block;
        animation: dropdownSlide 0.3s ease;
    }
    
    @keyframes dropdownSlide {
        from {
            opacity: 0;
            transform: translateY(-10px);
        }
        to {
            opacity: 1;
            transform: translateY(0);
        }
    }
    
    .dropdown-menu button {
        width: 100%;
        padding: 12px 20px;
        border: none;
        background: none;
        text-align: left;
        cursor: pointer;
        transition: background 0.3s;
        font-size: 14px;
        font-weight: 500;
        display: flex;
        align-items: center;
        gap: 10px;
    }
    
    .dropdown-menu button:hover {
        background: var(--bg-light);
    }
    
    .dropdown-menu button.text-danger {
        color: var(--accent-color);
    }
    
    .dropdown-menu button.text-danger:hover {
        background: #ffebee;
    }
    
    .category-card-body {
        padding: 25px;
    }
    
    .category-name {
        font-size: 22px;
        font-weight: 700;
        color: var(--text-dark);
        margin-bottom: 8px;
    }
    
    .category-id {
        font-size: 13px;
        color: var(--text-light);
        margin-bottom: 15px;
    }
    
    .category-stats {
        display: flex;
        gap: 15px;
        padding-top: 15px;
        border-top: 1px solid var(--border-color);
    }
    
    .stat-item {
        display: flex;
        align-items: center;
        gap: 6px;
        font-size: 14px;
        color: var(--text-light);
    }
    
    .stat-item .stat-icon {
        font-size: 16px;
    }
    
    .category-card-footer {
        padding: 20px 25px;
        background: var(--bg-light);
        border-top: 1px solid var(--border-color);
    }
    
    .btn-view-category {
        display: block;
        width: 100%;
        padding: 12px;
        background: white;
        border: 2px solid var(--primary-color);
        border-radius: 8px;
        color: var(--primary-color);
        font-weight: 600;
        text-align: center;
        transition: all 0.3s ease;
    }
    
    .btn-view-category:hover {
        background: var(--primary-color);
        color: white;
        transform: translateY(-2px);
    }
    
    /* Modal Styles */
    .modal-medium {
        max-width: 550px;
    }
    
    .modal-form .form-group {
        margin-bottom: 25px;
    }
    
    .modal-actions {
        display: flex;
        gap: 12px;
        margin-top: 30px;
    }
    
    .modal-actions button {
        flex: 1;
    }
    
    /* Responsive */
    @media (max-width: 768px) {
        .categories-grid {
            grid-template-columns: 1fr;
        }
        
        .stats-grid-mini {
            grid-template-columns: 1fr;
        }
    }
    </style>
    
    <script>
    // Add Modal
    function openAddModal() {
        document.getElementById('addModal').style.display = 'flex';
        document.body.style.overflow = 'hidden';
    }
    
    function closeAddModal() {
        document.getElementById('addModal').style.display = 'none';
        document.body.style.overflow = 'auto';
    }
    
    // Edit Modal
    function openEditModal(id, name) {
        document.getElementById('editCategoryId').value = id;
        document.getElementById('editCategoryName').value = name;
        document.getElementById('editModal').style.display = 'flex';
        document.body.style.overflow = 'hidden';
        
        // Close dropdown
        document.querySelectorAll('.dropdown-menu').forEach(menu => {
            menu.classList.remove('show');
        });
    }
    
    function closeEditModal() {
        document.getElementById('editModal').style.display = 'none';
        document.body.style.overflow = 'auto';
    }
    
    // Dropdown Toggle
    function toggleDropdown(button) {
        const dropdown = button.nextElementSibling;
        
        // Close all other dropdowns
        document.querySelectorAll('.dropdown-menu').forEach(menu => {
            if (menu !== dropdown) {
                menu.classList.remove('show');
            }
        });
        
        dropdown.classList.toggle('show');
    }
    
    // Close dropdown when clicking outside
    document.addEventListener('click', function(e) {
        if (!e.target.closest('.category-actions-dropdown')) {
            document.querySelectorAll('.dropdown-menu').forEach(menu => {
                menu.classList.remove('show');
            });
        }
    });
    
    // Delete Confirmation
    function confirmDelete(id, name) {
        if (confirm(`Bạn có chắc muốn xóa chuyên mục "${name}"?\n\nLưu ý: Không thể xóa nếu chuyên mục đang được sử dụng.`)) {
            location.href = '${pageContext.request.contextPath}/admin/delete_category?id=' + id;
        }
        
        // Close dropdown
        document.querySelectorAll('.dropdown-menu').forEach(menu => {
            menu.classList.remove('show');
        });
    }
    
    // Close modal on ESC
    document.addEventListener('keydown', function(e) {
        if (e.key === 'Escape') {
            closeAddModal();
            closeEditModal();
        }
    });
    </script>
</body>
</html>