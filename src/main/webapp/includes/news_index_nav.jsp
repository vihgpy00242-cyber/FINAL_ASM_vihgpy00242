<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!-- SITE HEADER -->
<header class="site-header">
    <div class="container">
        <div class="header-top">
            <!-- Logo -->
            <a href="${pageContext.request.contextPath}/index" class="logo">
                <div class="logo-icon">📰</div>
                <span>ABC NEWS</span>
            </a>
            
            <!-- Header Actions -->
            <div class="header-actions">
                <c:choose>
                    <c:when test="${not empty sessionScope.user}">
                        <!-- Logged In User -->
                        <div class="user-info">
                            <div class="user-avatar">
                                ${sessionScope.user.fullname.substring(0,1).toUpperCase()}
                            </div>
                            <span>Xin chào, <strong>${sessionScope.user.fullname}</strong></span>
                        </div>
                        <c:choose>
                            <c:when test="${sessionScope.user.role}">
                                <a href="${pageContext.request.contextPath}/admin" class="btn-login">
                                    Quản trị
                                </a>
                            </c:when>
                            <c:otherwise>
                                <a href="${pageContext.request.contextPath}/reporter" class="btn-login">
                                    Phóng viên
                                </a>
                            </c:otherwise>
                        </c:choose>
                        <a href="${pageContext.request.contextPath}/logout" class="btn-logout">
                            Đăng xuất
                        </a>
                    </c:when>
                    <c:otherwise>
                        <!-- Guest User -->
                        <button class="btn-login" onclick="openLoginModal()">
                            Đăng nhập
                        </button>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
    </div>
</header>

<!-- MAIN NAVIGATION -->
<nav class="main-nav">
    <div class="container">
        <div class="nav-wrapper">
            <!-- Navigation Menu -->
            <ul class="nav-menu">
                <li><a href="${pageContext.request.contextPath}/index" class="active">Trang chủ</a></li>
                <li><a href="${pageContext.request.contextPath}/category?name=Thời sự">Thời sự</a></li>
                <li><a href="${pageContext.request.contextPath}/category?name=Kinh tế">Kinh tế</a></li>
                <li><a href="${pageContext.request.contextPath}/category?name=Văn hóa">Văn hóa</a></li>
                <li><a href="${pageContext.request.contextPath}/category?name=Thể thao">Thể thao</a></li>
                <li><a href="${pageContext.request.contextPath}/category?name=Công nghệ">Công nghệ</a></li>
            </ul>
            
            <!-- Search Box -->
            <form action="${pageContext.request.contextPath}/search" method="get" class="search-box">
                <input 
                    type="text" 
                    name="keyword" 
                    class="search-input" 
                    placeholder="Tìm kiếm tin tức..." 
                    required
                    value="${param.keyword}"
                />
                <button type="submit" class="btn-search">
                    🔍 Tìm kiếm
                </button>
            </form>
        </div>
    </div>
</nav>

<!-- LOGIN MODAL -->
<div id="loginModal" class="modal" style="display:none;">
    <div class="modal-overlay" onclick="closeLoginModal()"></div>
    <div class="modal-content">
        <div class="modal-header">
            <h2>Đăng nhập</h2>
            <button class="modal-close" onclick="closeLoginModal()">&times;</button>
        </div>
        <form action="${pageContext.request.contextPath}/login" method="post" class="login-form">
            <div class="form-group">
                <label>Email</label>
                <input type="email" name="email" required placeholder="Nhập email của bạn" />
            </div>
            <div class="form-group">
                <label>Mật khẩu</label>
                <input type="password" name="password" required placeholder="Nhập mật khẩu" />
            </div>
            <input type="hidden" name="redirectURL" value="/index" />
            <button type="submit" class="btn-submit">Đăng nhập</button>
            <c:if test="${param.error == 1}">
                <p class="error-message">Email hoặc mật khẩu không đúng!</p>
            </c:if>
        </form>
    </div>
</div>

<style>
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
    max-width: 450px;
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

.login-form .form-group {
    margin-bottom: 20px;
}

.login-form label {
    display: block;
    font-weight: 600;
    margin-bottom: 8px;
    color: var(--text-dark);
}

.login-form input {
    width: 100%;
    padding: 12px 15px;
    border: 2px solid #e0e0e0;
    border-radius: 8px;
    font-size: 15px;
    transition: all 0.3s;
}

.login-form input:focus {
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

.error-message {
    color: var(--accent-color);
    text-align: center;
    margin-top: 15px;
    font-weight: 500;
}
</style>

<script>
function openLoginModal() {
    document.getElementById('loginModal').style.display = 'flex';
    document.body.style.overflow = 'hidden';
}

function closeLoginModal() {
    document.getElementById('loginModal').style.display = 'none';
    document.body.style.overflow = 'auto';
}

// Close modal on ESC key
document.addEventListener('keydown', function(e) {
    if (e.key === 'Escape') {
        closeLoginModal();
    }
});

// Auto open modal if login error
<c:if test="${param.error == 1}">
    window.onload = function() {
        openLoginModal();
    };
</c:if>
</script>