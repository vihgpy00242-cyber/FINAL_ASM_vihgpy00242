<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head> 
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quản lý người dùng - ABC News Admin</title>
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
            <a href="${pageContext.request.contextPath}/admin/manage_categories" class="nav-item">
                <span class="nav-icon">📁</span>
                <span>Quản lý chuyên mục</span>
            </a>
            <a href="${pageContext.request.contextPath}/admin/manage_users" class="nav-item active">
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
            <h1 class="page-title">Quản lý người dùng</h1>
            <div class="topbar-actions">
                <button class="btn-primary" onclick="openAddUserModal()">
                    ➕ Thêm người dùng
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
            <div class="stats-grid">
                <div class="stat-card blue fade-in">
                    <div class="stat-icon">👥</div>
                    <div class="stat-content">
                        <div class="stat-label">Tổng người dùng</div>
                        <div class="stat-value">${users.size()}</div>
                    </div>
                </div>
                
                <div class="stat-card green fade-in">
                    <div class="stat-icon">👨‍💼</div>
                    <div class="stat-content">
                        <div class="stat-label">Quản trị viên</div>
                        <div class="stat-value">
                            <c:set var="adminCount" value="0"/>
                            <c:forEach var="user" items="${users}">
                                <c:if test="${user.role}">
                                    <c:set var="adminCount" value="${adminCount + 1}"/>
                                </c:if>
                            </c:forEach>
                            ${adminCount}
                        </div>
                    </div>
                </div>
                
                <div class="stat-card orange fade-in">
                    <div class="stat-icon">✍️</div>
                    <div class="stat-content">
                        <div class="stat-label">Phóng viên</div>
                        <div class="stat-value">
                            ${users.size() - adminCount}
                        </div>
                    </div>
                </div>
            </div>
        </section>
        
        <!-- Filter Bar -->
        <section class="filter-section">
            <div class="filter-bar">
                <div class="search-filter">
                    <input type="text" id="searchUsers" placeholder="🔍 Tìm kiếm người dùng..." class="search-input-filter" onkeyup="filterUsers()">
                </div>
                <div class="filter-controls">
                    <select id="roleFilter" class="filter-select" onchange="filterUsers()">
                        <option value="">Tất cả vai trò</option>
                        <option value="admin">Quản trị viên</option>
                        <option value="reporter">Phóng viên</option>
                    </select>
                    <select id="genderFilter" class="filter-select" onchange="filterUsers()">
                        <option value="">Tất cả giới tính</option>
                        <option value="true">Nam</option>
                        <option value="false">Nữ</option>
                    </select>
                </div>
            </div>
        </section>
        
        <!-- Users Table -->
        <section class="content-section">
            <div class="table-container">
                <table class="data-table-full" id="usersTable">
                    <thead>
                        <tr>
                            <th>Người dùng</th>
                            <th>Email</th>
                            <th>Vai trò</th>
                            <th>Giới tính</th>
                            <th>Ngày sinh</th>
                            <th>SĐT</th>
                            <th style="width: 150px;">Thao tác</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="user" items="${users}">
                            <tr class="user-row" 
                                data-role="${user.role ? 'admin' : 'reporter'}" 
                                data-gender="${user.gender}">
                                <td>
                                    <div class="user-cell-full">
                                        <div class="user-avatar-table">
                                            ${user.fullname.substring(0,1).toUpperCase()}
                                        </div>
                                        <div class="user-info-table">
                                            <div class="user-name-table">${user.fullname}</div>
                                            <div class="user-id-table">ID: ${user.id}</div>
                                        </div>
                                    </div>
                                </td>
                                <td>
                                    <span class="email-text">${user.email}</span>
                                </td>
                                <td>
                                    <c:choose>
                                        <c:when test="${user.role}">
                                            <span class="badge badge-danger">👨‍💼 Admin</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="badge badge-info">✍️ Reporter</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td>
                                    <span class="gender-badge ${user.gender ? 'gender-male' : 'gender-female'}">
                                        ${user.gender ? '♂ Nam' : '♀ Nữ'}
                                    </span>
                                </td>
                                <td>
                                    <!-- FIX: Display LocalDate directly without fmt:formatDate -->
                                    <c:choose>
                                        <c:when test="${not empty user.birthday}">
                                            ${user.birthday}
                                        </c:when>
                                        <c:otherwise>
                                            <span class="text-muted">Chưa cập nhật</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td>
                                    <c:choose>
                                        <c:when test="${not empty user.mobile}">
                                            ${user.mobile}
                                        </c:when>
                                        <c:otherwise>
                                            <span class="text-muted">Chưa có</span>
                                        </c:otherwise>
                                    </c:choose>
                                </td>
                                <td>
                                    <div class="action-buttons-full">
                                        <button class="btn-action btn-edit" 
                                                onclick="openEditUserModal('${user.id}', '${user.fullname}', '${user.email}', '${user.mobile}', '${user.birthday}', ${user.gender}, ${user.role})"
                                                title="Sửa">
                                            ✏️
                                        </button>
                                        <c:if test="${!user.role || user.id ne sessionScope.user.id}">
                                            <button class="btn-action btn-delete" 
                                                    onclick="confirmDeleteUser('${user.id}', '${user.fullname}', ${user.role})"
                                                    title="Xóa">
                                                🗑️
                                            </button>
                                        </c:if>
                                    </div>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </section>
    </main>
    
    <!-- Add User Modal -->
    <div id="addUserModal" class="modal" style="display:none;">
        <div class="modal-overlay" onclick="closeAddUserModal()"></div>
        <div class="modal-content modal-large">
            <div class="modal-header">
                <h2>➕ Thêm người dùng mới</h2>
                <button class="modal-close" onclick="closeAddUserModal()">&times;</button>
            </div>
            <form action="${pageContext.request.contextPath}/admin/add_user" method="post" class="user-form" onsubmit="return validateUserForm()">
                <div class="form-grid-two">
                    <div class="form-group">
                        <label class="form-label-modern">
                            <span class="label-icon">🆔</span>
                            ID (Username) <span class="required">*</span>
                        </label>
                        <input type="text" name="id" class="form-input-modern" placeholder="Nhập username..." required maxlength="50">
                    </div>
                    
                    <div class="form-group">
                        <label class="form-label-modern">
                            <span class="label-icon">👤</span>
                            Họ và tên <span class="required">*</span>
                        </label>
                        <input type="text" name="fullname" class="form-input-modern" placeholder="Nhập họ tên đầy đủ..." required maxlength="100">
                    </div>
                    
                    <div class="form-group">
                        <label class="form-label-modern">
                            <span class="label-icon">📧</span>
                            Email <span class="required">*</span>
                        </label>
                        <input type="email" name="email" class="form-input-modern" placeholder="email@example.com" required>
                    </div>
                    
                    <div class="form-group">
                        <label class="form-label-modern">
                            <span class="label-icon">🔒</span>
                            Mật khẩu <span class="required">*</span>
                        </label>
                        <input type="password" name="password" class="form-input-modern" placeholder="Tối thiểu 6 ký tự" required minlength="6">
                    </div>
                    
                    <div class="form-group">
                        <label class="form-label-modern">
                            <span class="label-icon">📱</span>
                            Số điện thoại
                        </label>
                        <input type="tel" name="mobile" class="form-input-modern" placeholder="0123456789" maxlength="11">
                    </div>
                    
                    <div class="form-group">
                        <label class="form-label-modern">
                            <span class="label-icon">📅</span>
                            Ngày sinh
                        </label>
                        <input type="date" name="birthday" class="form-input-modern">
                    </div>
                    
                    <div class="form-group">
                        <label class="form-label-modern">
                            <span class="label-icon">⚧</span>
                            Giới tính
                        </label>
                        <select name="gender" class="form-select-modern">
                            <option value="true">Nam</option>
                            <option value="false">Nữ</option>
                        </select>
                    </div>
                    
                    <div class="form-group">
                        <label class="form-label-modern">
                            <span class="label-icon">🔑</span>
                            Vai trò
                        </label>
                        <select name="role" class="form-select-modern">
                            <option value="false">Phóng viên</option>
                            <option value="true">Quản trị viên</option>
                        </select>
                    </div>
                </div>
                
                <div class="modal-actions">
                    <button type="submit" class="btn-submit-modern">
                        ➕ Thêm người dùng
                    </button>
                    <button type="button" class="btn-cancel-modern" onclick="closeAddUserModal()">
                        Hủy
                    </button>
                </div>
            </form>
        </div>
    </div>
    
    <!-- Edit User Modal -->
    <div id="editUserModal" class="modal" style="display:none;">
        <div class="modal-overlay" onclick="closeEditUserModal()"></div>
        <div class="modal-content modal-large">
            <div class="modal-header">
                <h2>✏️ Chỉnh sửa người dùng</h2>
                <button class="modal-close" onclick="closeEditUserModal()">&times;</button>
            </div>
            <form action="${pageContext.request.contextPath}/admin/edit_user" method="post" class="user-form">
                <input type="hidden" name="id" id="editUserId">
                
                <div class="form-grid-two">
                    <div class="form-group">
                        <label class="form-label-modern">
                            <span class="label-icon">👤</span>
                            Họ và tên <span class="required">*</span>
                        </label>
                        <input type="text" name="fullname" id="editUserFullname" class="form-input-modern" required>
                    </div>
                    
                    <div class="form-group">
                        <label class="form-label-modern">
                            <span class="label-icon">📧</span>
                            Email <span class="required">*</span>
                        </label>
                        <input type="email" name="email" id="editUserEmail" class="form-input-modern" required>
                    </div>
                    
                    <div class="form-group">
                        <label class="form-label-modern">
                            <span class="label-icon">🔒</span>
                            Mật khẩu mới
                        </label>
                        <input type="password" name="password" class="form-input-modern" placeholder="Để trống nếu không đổi" minlength="6">
                        <div class="input-hint">Chỉ nhập nếu muốn thay đổi mật khẩu</div>
                    </div>
                    
                    <div class="form-group">
                        <label class="form-label-modern">
                            <span class="label-icon">📱</span>
                            Số điện thoại
                        </label>
                        <input type="tel" name="mobile" id="editUserMobile" class="form-input-modern">
                    </div>
                    
                    <div class="form-group">
                        <label class="form-label-modern">
                            <span class="label-icon">📅</span>
                            Ngày sinh
                        </label>
                        <input type="date" name="birthday" id="editUserBirthday" class="form-input-modern">
                    </div>
                    
                    <div class="form-group">
                        <label class="form-label-modern">
                            <span class="label-icon">⚧</span>
                            Giới tính
                        </label>
                        <select name="gender" id="editUserGender" class="form-select-modern">
                            <option value="true">Nam</option>
                            <option value="false">Nữ</option>
                        </select>
                    </div>
                    
                    <div class="form-group">
                        <label class="form-label-modern">
                            <span class="label-icon">🔑</span>
                            Vai trò
                        </label>
                        <select name="role" id="editUserRole" class="form-select-modern">
                            <option value="false">Phóng viên</option>
                            <option value="true">Quản trị viên</option>
                        </select>
                    </div>
                </div>
                
                <div class="modal-actions">
                    <button type="submit" class="btn-submit-modern">
                        💾 Cập nhật
                    </button>
                    <button type="button" class="btn-cancel-modern" onclick="closeEditUserModal()">
                        Hủy
                    </button>
                </div>
            </form>
        </div>
    </div>
    
    <style>
    /* User Cell */
    .user-cell-full {
        display: flex;
        align-items: center;
        gap: 15px;
    }
    
    .user-avatar-table {
        width: 50px;
        height: 50px;
        border-radius: 50%;
        background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
        color: white;
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 20px;
        font-weight: 700;
        flex-shrink: 0;
    }
    
    .user-info-table {
        flex: 1;
        min-width: 0;
    }
    
    .user-name-table {
        font-weight: 600;
        font-size: 15px;
        color: var(--text-dark);
    }
    
    .user-id-table {
        font-size: 12px;
        color: var(--text-light);
        margin-top: 2px;
    }
    
    .email-text {
        color: var(--primary-color);
        font-size: 14px;
    }
    
    .gender-badge {
        display: inline-block;
        padding: 5px 12px;
        border-radius: 15px;
        font-size: 13px;
        font-weight: 600;
    }
    
    .gender-male {
        background: #e3f2fd;
        color: #1976d2;
    }
    
    .gender-female {
        background: #fce4ec;
        color: #c2185b;
    }
    
    .text-muted {
        color: var(--text-light);
        font-style: italic;
        font-size: 13px;
    }
    
    /* Modal Large */
    .modal-large {
        max-width: 800px;
    }
    
    .form-grid-two {
        display: grid;
        grid-template-columns: 1fr 1fr;
        gap: 20px;
        margin-bottom: 25px;
    }
    
    .user-form .form-group {
        margin-bottom: 0;
    }
    
    @media (max-width: 768px) {
        .form-grid-two {
            grid-template-columns: 1fr;
        }
    }
    </style>
    
    <script>
    // Add User Modal
    function openAddUserModal() {
        document.getElementById('addUserModal').style.display = 'flex';
        document.body.style.overflow = 'hidden';
    }
    
    function closeAddUserModal() {
        document.getElementById('addUserModal').style.display = 'none';
        document.body.style.overflow = 'auto';
    }
    
    // Edit User Modal - FIX: Handle birthday format properly
    function openEditUserModal(id, fullname, email, mobile, birthday, gender, role) {
        document.getElementById('editUserId').value = id;
        document.getElementById('editUserFullname').value = fullname;
        document.getElementById('editUserEmail').value = email;
        document.getElementById('editUserMobile').value = mobile || '';
        
        // FIX: Handle birthday - already in YYYY-MM-DD format from LocalDate
        if (birthday && birthday !== 'null' && birthday !== '') {
            document.getElementById('editUserBirthday').value = birthday;
        } else {
            document.getElementById('editUserBirthday').value = '';
        }
        
        document.getElementById('editUserGender').value = gender;
        document.getElementById('editUserRole').value = role;
        
        document.getElementById('editUserModal').style.display = 'flex';
        document.body.style.overflow = 'hidden';
    }
    
    function closeEditUserModal() {
        document.getElementById('editUserModal').style.display = 'none';
        document.body.style.overflow = 'auto';
    }
    
    // Delete User
    function confirmDeleteUser(id, fullname, isAdmin) {
        if (isAdmin) {
            alert('Không thể xóa tài khoản quản trị viên!');
            return;
        }
        
        if (confirm(`Bạn có chắc muốn xóa người dùng "${fullname}"?\n\nHành động này không thể hoàn tác!`)) {
            location.href = '${pageContext.request.contextPath}/admin/delete_user?id=' + id;
        }
    }
    
    // Filter Users
    function filterUsers() {
        const searchValue = document.getElementById('searchUsers').value.toLowerCase();
        const roleValue = document.getElementById('roleFilter').value;
        const genderValue = document.getElementById('genderFilter').value;
        
        const rows = document.querySelectorAll('.user-row');
        
        rows.forEach(row => {
            const userName = row.querySelector('.user-name-table').textContent.toLowerCase();
            const userEmail = row.querySelector('.email-text').textContent.toLowerCase();
            const userRole = row.getAttribute('data-role');
            const userGender = row.getAttribute('data-gender');
            
            const matchesSearch = userName.includes(searchValue) || userEmail.includes(searchValue);
            const matchesRole = !roleValue || userRole === roleValue;
            const matchesGender = !genderValue || userGender === genderValue;
            
            if (matchesSearch && matchesRole && matchesGender) {
                row.style.display = '';
            } else {
                row.style.display = 'none';
            }
        });
    }
    
    // Validate Form
    function validateUserForm() {
        const id = document.querySelector('input[name="id"]').value;
        const email = document.querySelector('input[name="email"]').value;
        const password = document.querySelector('input[name="password"]').value;
        
        // Validate ID
        if (id.length < 3) {
            alert('Username phải có ít nhất 3 ký tự!');
            return false;
        }
        
        // Validate Email
        const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
        if (!emailRegex.test(email)) {
            alert('Email không hợp lệ!');
            return false;
        }
        
        // Validate Password
        if (password.length < 6) {
            alert('Mật khẩu phải có ít nhất 6 ký tự!');
            return false;
        }
        
        return true;
    }
    
    // Close modal on ESC
    document.addEventListener('keydown', function(e) {
        if (e.key === 'Escape') {
            closeAddUserModal();
            closeEditUserModal();
        }
    });
    </script>
</body>
</html>