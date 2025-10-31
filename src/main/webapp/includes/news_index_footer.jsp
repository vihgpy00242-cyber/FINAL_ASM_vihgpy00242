<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
 
<!-- SITE FOOTER -->
<footer class="site-footer">
    <div class="container">
        <div class="footer-content">
            <!-- About Section -->
            <div class="footer-section footer-about">
                <h3>Về ABC News</h3>
                <p>
                    ABC News là kênh tin tức hàng đầu, cung cấp thông tin chính xác, 
                    nhanh chóng và đáng tin cậy về các sự kiện trong nước và quốc tế. 
                    Chúng tôi cam kết mang đến cho bạn đọc những tin tức chất lượng nhất.
                </p>
                <div class="social-links">
                    <a href="#" class="social-icon" title="Facebook">
                        <span>f</span>
                    </a>
                    <a href="#" class="social-icon" title="Twitter">
                        <span>𝕏</span>
                    </a>
                    <a href="#" class="social-icon" title="YouTube">
                        <span>▶</span>
                    </a>
                    <a href="#" class="social-icon" title="Instagram">
                        <span>📷</span>
                    </a>
                </div>
            </div>
            
            <!-- Quick Links -->
            <div class="footer-section">
                <h3>Liên kết nhanh</h3>
                <ul class="footer-links">
                    <li><a href="${pageContext.request.contextPath}/index">Trang chủ</a></li>
                    <li><a href="${pageContext.request.contextPath}/category?name=Thời sự">Thời sự</a></li>
                    <li><a href="${pageContext.request.contextPath}/category?name=Kinh tế">Kinh tế</a></li>
                    <li><a href="${pageContext.request.contextPath}/category?name=Văn hóa">Văn hóa</a></li>
                    <li><a href="${pageContext.request.contextPath}/category?name=Thể thao">Thể thao</a></li>
                </ul>
            </div>
            
            <!-- Categories -->
            <div class="footer-section">
                <h3>Chuyên mục</h3>
                <ul class="footer-links">
                    <li><a href="${pageContext.request.contextPath}/category?name=Công nghệ">Công nghệ</a></li>
                    <li><a href="${pageContext.request.contextPath}/category?name=Giải trí">Giải trí</a></li>
                    <li><a href="${pageContext.request.contextPath}/category?name=Sức khỏe">Sức khỏe</a></li>
                    <li><a href="${pageContext.request.contextPath}/category?name=Giáo dục">Giáo dục</a></li>
                    <li><a href="${pageContext.request.contextPath}/category?name=Du lịch">Du lịch</a></li>
                </ul>
            </div>
            
            <!-- Contact Info -->
            <div class="footer-section">
                <h3>Liên hệ</h3>
                <ul class="footer-links">
                    <li>📍 Số 1, Đường ABC, Hà Nội</li>
                    <li>📞 Hotline: 1900-xxxx</li>
                    <li>✉️ Email: contact@abcnews.vn</li>
                    <li>🕐 Thứ 2 - Chủ nhật: 24/7</li>
                </ul>
            </div>
        </div>
        
        <!-- Newsletter Subscribe -->
        <div class="footer-newsletter">
            <div class="newsletter-content">
                <h3>📬 Đăng ký nhận tin tức mới nhất</h3>
                <p>Nhận thông báo qua email về các tin tức nổi bật hàng ngày</p>
                <form action="${pageContext.request.contextPath}/subscribe" method="post" class="newsletter-form" onsubmit="return validateEmail()">
                    <input 
                        type="email" 
                        name="email" 
                        id="newsletterEmail"
                        class="newsletter-input" 
                        placeholder="Nhập email của bạn..." 
                        required
                    />
                    <button type="submit" class="btn-subscribe">
                        Đăng ký
                    </button>
                </form>
            </div>
        </div>
        
        <!-- Footer Bottom -->
        <div class="footer-bottom">
            <p>&copy; 2025 ABC News. All rights reserved. | Thiết kế bởi <strong>ABC Development Team</strong></p>
            <p style="margin-top: 8px; font-size: 13px;">
                <a href="#" style="color: #b0b0b0; margin: 0 10px;">Chính sách bảo mật</a> | 
                <a href="#" style="color: #b0b0b0; margin: 0 10px;">Điều khoản sử dụng</a> | 
                <a href="#" style="color: #b0b0b0; margin: 0 10px;">Liên hệ quảng cáo</a>
            </p>
        </div>
    </div>
</footer>

<!-- Back to Top Button -->
<button id="backToTop" class="back-to-top" title="Về đầu trang">
    ↑
</button>

<style>
.footer-newsletter {
    background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
    border-radius: 15px;
    padding: 35px;
    margin-bottom: 40px;
    text-align: center;
}

.newsletter-content h3 {
    color: white;
    font-size: 24px;
    margin-bottom: 10px;
}

.newsletter-content p {
    color: rgba(255,255,255,0.9);
    margin-bottom: 25px;
}

.newsletter-form {
    display: flex;
    gap: 10px;
    max-width: 500px;
    margin: 0 auto;
}

.newsletter-input {
    flex: 1;
    padding: 14px 20px;
    border: none;
    border-radius: 30px;
    font-size: 15px;
}

.btn-subscribe {
    padding: 14px 30px;
    background: var(--accent-color);
    color: white;
    border: none;
    border-radius: 30px;
    cursor: pointer;
    font-weight: 600;
    font-size: 15px;
    transition: all 0.3s ease;
    white-space: nowrap;
}

.btn-subscribe:hover {
    background: #c0392b;
    transform: translateY(-2px);
    box-shadow: 0 5px 15px rgba(0,0,0,0.3);
}

.back-to-top {
    position: fixed;
    bottom: 30px;
    right: 30px;
    width: 50px;
    height: 50px;
    background: var(--primary-color);
    color: white;
    border: none;
    border-radius: 50%;
    font-size: 24px;
    cursor: pointer;
    display: none;
    align-items: center;
    justify-content: center;
    box-shadow: 0 4px 12px rgba(0,0,0,0.2);
    transition: all 0.3s ease;
    z-index: 999;
}

.back-to-top:hover {
    background: var(--secondary-color);
    transform: translateY(-5px);
    box-shadow: 0 6px 20px rgba(0,0,0,0.3);
}

.back-to-top.show {
    display: flex;
}

@media (max-width: 768px) {
    .newsletter-form {
        flex-direction: column;
    }
    
    .btn-subscribe {
        width: 100%;
    }
}
</style>

<script>
// Email validation
function validateEmail() {
    const email = document.getElementById('newsletterEmail').value;
    const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
    
    if (!emailRegex.test(email)) {
        alert('Vui lòng nhập email hợp lệ!');
        return false;
    }
    return true;
}

// Back to top button
const backToTopBtn = document.getElementById('backToTop');

window.addEventListener('scroll', () => {
    if (window.pageYOffset > 300) {
        backToTopBtn.classList.add('show');
    } else {
        backToTopBtn.classList.remove('show');
    }
});

backToTopBtn.addEventListener('click', () => {
    window.scrollTo({
        top: 0,
        behavior: 'smooth'
    });
});
</script>