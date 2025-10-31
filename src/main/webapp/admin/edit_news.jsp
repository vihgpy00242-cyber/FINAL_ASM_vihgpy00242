<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="vi"> 
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${empty news ? 'Thêm tin mới' : 'Chỉnh sửa tin'} - ABC News</title>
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
            <c:choose>
                <c:when test="${sessionScope.user.role}">
                    <span class="admin-badge">ADMIN</span>
                </c:when>
                <c:otherwise>
                    <span class="reporter-badge">REPORTER</span>
                </c:otherwise>
            </c:choose>
        </div>
        
        <nav class="sidebar-nav">
            <c:choose>
                <c:when test="${sessionScope.user.role}">
                    <a href="${pageContext.request.contextPath}/admin" class="nav-item">
                        <span class="nav-icon">📊</span>
                        <span>Dashboard</span>
                    </a>
                    <a href="${pageContext.request.contextPath}/admin/manage_all_news" class="nav-item">
                        <span class="nav-icon">📰</span>
                        <span>Quản lý tin tức</span>
                    </a>
                    <a href="${pageContext.request.contextPath}/admin/add_edit_news" class="nav-item active">
                        <span class="nav-icon">➕</span>
                        <span>Thêm/Sửa tin</span>
                    </a>
                </c:when>
                <c:otherwise>
                    <a href="${pageContext.request.contextPath}/reporter" class="nav-item">
                        <span class="nav-icon">📊</span>
                        <span>Dashboard</span>
                    </a>
                    <a href="${pageContext.request.contextPath}/admin/add_edit_news" class="nav-item active">
                        <span class="nav-icon">➕</span>
                        <span>Viết tin mới</span>
                    </a>
                </c:otherwise>
            </c:choose>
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
                    <div class="user-role">
                        ${sessionScope.user.role ? 'Quản trị viên' : 'Phóng viên'}
                    </div>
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
            <h1 class="page-title">
                ${empty news ? '➕ Thêm tin tức mới' : '✏️ Chỉnh sửa tin tức'}
            </h1>
            <div class="topbar-actions">
                <button type="button" class="btn-secondary" onclick="history.back()">
                    ← Quay lại
                </button>
            </div>
        </header>
        
        <!-- Form Section -->
        <section class="form-section">
            <form action="${pageContext.request.contextPath}/admin/add_edit_news" 
                  method="post" 
                  enctype="multipart/form-data" 
                  class="news-form"
                  onsubmit="return validateForm()">
                
                <input type="hidden" name="id" value="${news.id}">
                <input type="hidden" name="oldImage" value="${news.image}">
                
                <div class="form-grid">
                    <!-- Left Column -->
                    <div class="form-column-main">
                        <!-- Title -->
                        <div class="form-group-modern">
                            <label class="form-label-modern">
                                <span class="label-icon">📝</span>
                                Tiêu đề <span class="required">*</span>
                            </label>
                            <input type="text" 
                                   name="title" 
                                   class="form-input-modern" 
                                   placeholder="Nhập tiêu đề tin tức..." 
                                   value="${news.title}"
                                   required
                                   maxlength="200">
                            <div class="input-hint">Tiêu đề hấp dẫn giúp thu hút độc giả</div>
                        </div>
                        
                        <!-- Content -->
                        <div class="form-group-modern">
                            <label class="form-label-modern">
                                <span class="label-icon">📄</span>
                                Nội dung <span class="required">*</span>
                            </label>
                            <textarea name="content" 
                                      class="form-textarea-modern" 
                                      rows="12" 
                                      placeholder="Nhập nội dung chi tiết tin tức..."
                                      required>${news.content}</textarea>
                            <div class="input-hint">Tối thiểu 100 ký tự</div>
                        </div>
                        
                        <!-- Image Upload -->
                        <div class="form-group-modern">
                            <label class="form-label-modern">
                                <span class="label-icon">🖼️</span>
                                Hình ảnh <span class="required">*</span>
                            </label>
                            <div class="image-upload-wrapper">
                                <input type="file" 
                                       name="image" 
                                       id="imageInput" 
                                       class="image-input" 
                                       accept="image/*"
                                       onchange="previewImage(event)"
                                       ${empty news ? 'required' : ''}>
                                <label for="imageInput" class="image-upload-label">
                                    <div class="upload-icon">📷</div>
                                    <div class="upload-text">
                                        <span class="upload-title">Chọn ảnh hoặc kéo thả vào đây</span>
                                        <span class="upload-subtitle">PNG, JPG, GIF (Max 5MB)</span>
                                    </div>
                                </label>
                                <div id="imagePreview" class="image-preview" style="${not empty news.image ? 'display:block' : 'display:none'}">
                                    <img id="previewImg" src="${pageContext.request.contextPath}/uploads/${news.image}" alt="Preview">
                                    <button type="button" class="remove-image" onclick="removeImage()">✕</button>
                                </div>
                            </div>
                        </div>
                    </div>
                    
                    <!-- Right Column -->
                    <div class="form-column-side">
                        <!-- Status Card -->
                        <div class="info-card">
                            <h3 class="card-title">📊 Thông tin đăng</h3>
                            
                            <!-- Category -->
                            <div class="form-group-modern">
                                <label class="form-label-modern">Chuyên mục</label>
                                <select name="categoryId" class="form-select-modern" required>
                                    <option value="">Chọn chuyên mục</option>
                                    <c:forEach var="category" items="${categories}">
                                        <option value="${category.id}" ${news.categoryId eq category.id ? 'selected' : ''}>
                                            ${category.name}
                                        </option>
                                    </c:forEach>
                                </select>
                            </div>
                            
                            <!-- Status (Admin only) -->
                            <c:if test="${sessionScope.user.role}">
                                <div class="form-group-modern">
                                    <label class="form-label-modern">Trạng thái</label>
                                    <select name="status" class="form-select-modern">
                                        <option value="Chưa duyệt" ${news.status eq 'Chưa duyệt' ? 'selected' : ''}>
                                            Chưa duyệt
                                        </option>
                                        <option value="Đã duyệt" ${news.status eq 'Đã duyệt' ? 'selected' : ''}>
                                            Đã duyệt
                                        </option>
                                    </select>
                                </div>
                            </c:if>
                            
                            <!-- Home Page Display -->
                            <c:if test="${sessionScope.user.role}">
                                <div class="form-group-modern">
                                    <label class="checkbox-label-modern">
                                        <input type="checkbox" 
                                               name="home" 
                                               value="1" 
                                               ${news.home ? 'checked' : ''}
                                               onchange="togglePosition()">
                                        <span class="checkbox-custom"></span>
                                        <span>Hiển thị trang chủ</span>
                                    </label>
                                </div>
                                
                                <!-- Position -->
                                <div class="form-group-modern" id="positionGroup" style="${news.home ? 'display:block' : 'display:none'}">
                                    <label class="form-label-modern">Vị trí</label>
                                    <select name="position" class="form-select-modern">
                                        <option value="">Không chỉ định</option>
                                        <option value="1" ${news.position eq 1 ? 'selected' : ''}>Vị trí 1 (Trái)</option>
                                        <option value="2" ${news.position eq 2 ? 'selected' : ''}>Vị trí 2 (Giữa)</option>
                                    </select>
                                </div>
                            </c:if>
                        </div>
                        
                        <!-- Author Info -->
                        <div class="info-card">
                            <h3 class="card-title">👤 Tác giả</h3>
                            <div class="author-info-display">
                                <div class="author-avatar-display">
                                    ${sessionScope.user.fullname.substring(0,1).toUpperCase()}
                                </div>
                                <div>
                                    <div class="author-name-display">${sessionScope.user.fullname}</div>
                                    <div class="author-email-display">${sessionScope.user.email}</div>
                                </div>
                            </div>
                        </div>
                        
                        <!-- Tips -->
                        <div class="info-card tips-card">
                            <h3 class="card-title">💡 Mẹo viết bài</h3>
                            <ul class="tips-list">
                                <li>✓ Tiêu đề ngắn gọn, súc tích</li>
                                <li>✓ Nội dung chi tiết, chính xác</li>
                                <li>✓ Hình ảnh chất lượng cao</li>
                                <li>✓ Kiểm tra chính tả trước khi đăng</li>
                            </ul>
                        </div>
                        
                        <!-- Action Buttons -->
                        <div class="form-actions-card">
                            <button type="submit" class="btn-submit-modern">
                                ${empty news ? '➕ Đăng tin' : '💾 Cập nhật'}
                            </button>
                            <button type="button" class="btn-cancel-modern" onclick="history.back()">
                                ✕ Hủy bỏ
                            </button>
                        </div>
                    </div>
                </div>
            </form>
        </section>
    </main>
    
    <style>
    /* Form Section */
    .form-section {
        margin-bottom: 30px;
    }
    
    .news-form {
        background: white;
        border-radius: 15px;
        padding: 35px;
        box-shadow: var(--shadow-md);
    }
    
    .form-grid {
        display: grid;
        grid-template-columns: 1fr 380px;
        gap: 30px;
    }
    
    /* Form Groups */
    .form-group-modern {
        margin-bottom: 25px;
    }
    
    .form-label-modern {
        display: flex;
        align-items: center;
        gap: 8px;
        font-weight: 600;
        font-size: 15px;
        margin-bottom: 10px;
        color: var(--text-dark);
    }
    
    .label-icon {
        font-size: 18px;
    }
    
    .required {
        color: var(--accent-color);
    }
    
    .form-input-modern,
    .form-textarea-modern,
    .form-select-modern {
        width: 100%;
        padding: 14px 18px;
        border: 2px solid var(--border-color);
        border-radius: 10px;
        font-size: 15px;
        transition: all 0.3s ease;
        font-family: inherit;
    }
    
    .form-input-modern:focus,
    .form-textarea-modern:focus,
    .form-select-modern:focus {
        outline: none;
        border-color: var(--primary-color);
        box-shadow: 0 0 0 4px rgba(26,84,144,0.1);
    }
    
    .form-textarea-modern {
        resize: vertical;
        line-height: 1.6;
    }
    
    .input-hint {
        font-size: 13px;
        color: var(--text-light);
        margin-top: 6px;
    }
    
    /* Image Upload */
    .image-upload-wrapper {
        position: relative;
    }
    
    .image-input {
        display: none;
    }
    
    .image-upload-label {
        display: flex;
        flex-direction: column;
        align-items: center;
        justify-content: center;
        padding: 40px 20px;
        border: 2px dashed var(--border-color);
        border-radius: 12px;
        cursor: pointer;
        transition: all 0.3s ease;
        background: var(--bg-light);
    }
    
    .image-upload-label:hover {
        border-color: var(--primary-color);
        background: #e3f2fd;
    }
    
    .upload-icon {
        font-size: 48px;
        margin-bottom: 15px;
    }
    
    .upload-text {
        text-align: center;
    }
    
    .upload-title {
        display: block;
        font-weight: 600;
        color: var(--text-dark);
        margin-bottom: 5px;
    }
    
    .upload-subtitle {
        display: block;
        font-size: 13px;
        color: var(--text-light);
    }
    
    .image-preview {
        position: relative;
        margin-top: 20px;
        border-radius: 12px;
        overflow: hidden;
        box-shadow: var(--shadow-md);
    }
    
    .image-preview img {
        width: 100%;
        height: auto;
        display: block;
    }
    
    .remove-image {
        position: absolute;
        top: 10px;
        right: 10px;
        width: 35px;
        height: 35px;
        background: var(--accent-color);
        color: white;
        border: none;
        border-radius: 50%;
        cursor: pointer;
        font-size: 20px;
        transition: all 0.3s ease;
    }
    
    .remove-image:hover {
        background: #c0392b;
        transform: scale(1.1);
    }
    
    /* Info Cards */
    .info-card {
        background: white;
        border: 2px solid var(--border-color);
        border-radius: 12px;
        padding: 25px;
        margin-bottom: 20px;
    }
    
    .card-title {
        font-size: 16px;
        font-weight: 700;
        margin-bottom: 20px;
        color: var(--text-dark);
        padding-bottom: 12px;
        border-bottom: 2px solid var(--border-color);
    }
    
    /* Checkbox Modern */
    .checkbox-label-modern {
        display: flex;
        align-items: center;
        gap: 12px;
        cursor: pointer;
        padding: 12px;
        border-radius: 8px;
        transition: background 0.3s;
    }
    
    .checkbox-label-modern:hover {
        background: var(--bg-light);
    }
    
    .checkbox-label-modern input[type="checkbox"] {
        display: none;
    }
    
    .checkbox-custom {
        width: 22px;
        height: 22px;
        border: 2px solid var(--border-color);
        border-radius: 6px;
        position: relative;
        transition: all 0.3s ease;
    }
    
    .checkbox-label-modern input[type="checkbox"]:checked + .checkbox-custom {
        background: var(--primary-color);
        border-color: var(--primary-color);
    }
    
    .checkbox-label-modern input[type="checkbox"]:checked + .checkbox-custom::after {
        content: '✓';
        position: absolute;
        top: 50%;
        left: 50%;
        transform: translate(-50%, -50%);
        color: white;
        font-weight: 700;
        font-size: 14px;
    }
    
    /* Author Info Display */
    .author-info-display {
        display: flex;
        align-items: center;
        gap: 15px;
        padding: 15px;
        background: var(--bg-light);
        border-radius: 10px;
    }
    
    .author-avatar-display {
        width: 50px;
        height: 50px;
        border-radius: 50%;
        background: var(--primary-color);
        color: white;
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 20px;
        font-weight: 700;
    }
    
    .author-name-display {
        font-weight: 600;
        font-size: 15px;
        color: var(--text-dark);
    }
    
    .author-email-display {
        font-size: 13px;
        color: var(--text-light);
        margin-top: 2px;
    }
    
    /* Tips Card */
    .tips-card {
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        border: none;
        color: white;
    }
    
    .tips-card .card-title {
        color: white;
        border-bottom-color: rgba(255,255,255,0.3);
    }
    
    .tips-list {
        list-style: none;
        padding: 0;
    }
    
    .tips-list li {
        padding: 10px 0;
        font-size: 14px;
        line-height: 1.5;
        opacity: 0.95;
    }
    
    /* Action Buttons */
    .form-actions-card {
        display: flex;
        flex-direction: column;
        gap: 12px;
    }
    
    .btn-submit-modern {
        width: 100%;
        padding: 16px;
        background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
        color: white;
        border: none;
        border-radius: 10px;
        font-size: 16px;
        font-weight: 600;
        cursor: pointer;
        transition: all 0.3s ease;
    }
    
    .btn-submit-modern:hover {
        transform: translateY(-2px);
        box-shadow: 0 6px 20px rgba(26,84,144,0.3);
    }
    
    .btn-cancel-modern {
        width: 100%;
        padding: 16px;
        background: var(--bg-light);
        color: var(--text-dark);
        border: 2px solid var(--border-color);
        border-radius: 10px;
        font-size: 16px;
        font-weight: 600;
        cursor: pointer;
        transition: all 0.3s ease;
    }
    
    .btn-cancel-modern:hover {
        background: #e0e0e0;
        border-color: var(--text-light);
    }
    
    .btn-secondary {
        padding: 12px 25px;
        background: var(--bg-light);
        color: var(--text-dark);
        border: 2px solid var(--border-color);
        border-radius: 10px;
        font-weight: 600;
        cursor: pointer;
        transition: all 0.3s ease;
    }
    
    .btn-secondary:hover {
        background: var(--border-color);
        transform: translateY(-2px);
    }
    
    /* Responsive */
    @media (max-width: 1024px) {
        .form-grid {
            grid-template-columns: 1fr;
        }
        
        .form-column-side {
            order: 2;
        }
    }
    
    @media (max-width: 768px) {
        .news-form {
            padding: 20px;
        }
    }
    </style>
    
    <script>
    function previewImage(event) {
        const file = event.target.files[0];
        if (file) {
            // Check file size (5MB)
            if (file.size > 5 * 1024 * 1024) {
                alert('Kích thước ảnh không được vượt quá 5MB!');
                event.target.value = '';
                return;
            }
            
            // Check file type
            if (!file.type.match('image.*')) {
                alert('Vui lòng chọn file ảnh!');
                event.target.value = '';
                return;
            }
            
            const reader = new FileReader();
            reader.onload = function(e) {
                document.getElementById('previewImg').src = e.target.result;
                document.getElementById('imagePreview').style.display = 'block';
                document.querySelector('.image-upload-label').style.display = 'none';
            };
            reader.readAsDataURL(file);
        }
    }
    
    function removeImage() {
        document.getElementById('imageInput').value = '';
        document.getElementById('imagePreview').style.display = 'none';
        document.querySelector('.image-upload-label').style.display = 'flex';
    }
    
    function togglePosition() {
        const homeCheckbox = event.target;
        const positionGroup = document.getElementById('positionGroup');
        
        if (homeCheckbox.checked) {
            positionGroup.style.display = 'block';
        } else {
            positionGroup.style.display = 'none';
        }
    }
    
    function validateForm() {
        const title = document.querySelector('input[name="title"]').value;
        const content = document.querySelector('textarea[name="content"]').value;
        const category = document.querySelector('select[name="categoryId"]').value;
        const imageInput = document.getElementById('imageInput');
        
        // Check title
        if (title.trim().length < 10) {
            alert('Tiêu đề phải có ít nhất 10 ký tự!');
            return false;
        }
        
        // Check content
        if (content.trim().length < 100) {
            alert('Nội dung phải có ít nhất 100 ký tự!');
            return false;
        }
        
        // Check category
        if (!category) {
            alert('Vui lòng chọn chuyên mục!');
            return false;
        }
        
        // Check image (only for new articles)
        const isEdit = document.querySelector('input[name="id"]').value;
        if (!isEdit && !imageInput.files.length) {
            alert('Vui lòng chọn hình ảnh!');
            return false;
        }
        
        return true;
    }
    
    // Auto-save draft (optional enhancement)
    let autoSaveTimer;
    document.querySelectorAll('.form-input-modern, .form-textarea-modern').forEach(input => {
        input.addEventListener('input', function() {
            clearTimeout(autoSaveTimer);
            autoSaveTimer = setTimeout(() => {
                console.log('Auto-saving draft...');
                // Implement auto-save logic here if needed
            }, 3000);
        });
    });
    
    // Character counter for title
    const titleInput = document.querySelector('input[name="title"]');
    if (titleInput) {
        titleInput.addEventListener('input', function() {
            const length = this.value.length;
            const hint = this.nextElementSibling;
            if (hint && hint.classList.contains('input-hint')) {
                hint.textContent = `${length}/200 ký tự`;
                if (length > 180) {
                    hint.style.color = 'var(--accent-color)';
                } else {
                    hint.style.color = 'var(--text-light)';
                }
            }
        });
    }
    
    // Character counter for content
    const contentTextarea = document.querySelector('textarea[name="content"]');
    if (contentTextarea) {
        contentTextarea.addEventListener('input', function() {
            const length = this.value.length;
            const hint = this.nextElementSibling;
            if (hint && hint.classList.contains('input-hint')) {
                if (length < 100) {
                    hint.textContent = `Còn ${100 - length} ký tự nữa để đạt tối thiểu`;
                    hint.style.color = 'var(--accent-color)';
                } else {
                    hint.textContent = `${length} ký tự`;
                    hint.style.color = 'var(--text-light)';
                }
            }
        });
    }
    </script>
</body>
</html>