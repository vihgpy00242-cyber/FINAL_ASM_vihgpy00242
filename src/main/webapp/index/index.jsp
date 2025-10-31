<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="description" content="ABC News - Kênh tin tức hàng đầu Việt Nam">
    <title>ABC News - Tin tức 24h</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/style.css">
    <link rel="icon" type="image/x-icon" href="${pageContext.request.contextPath}/assets/favicon.ico">
</head>
<body>
    <!-- Include Header & Nav -->
    <jsp:include page="/includes/news_index_nav.jsp" />
    
    <!-- HERO SECTION - FEATURED NEWS -->
    <section class="hero-section">
        <div class="container">
            <div class="featured-news fade-in">
                <!-- Main Featured Article -->
                <c:if test="${not empty homeCenter && homeCenter.size() > 0}">
                    <a href="${pageContext.request.contextPath}/detail?id=${homeCenter[0].id}" class="featured-main">
                        <img src="${pageContext.request.contextPath}/uploads/${homeCenter[0].image}" 
                             alt="${homeCenter[0].title}" 
                             class="featured-image"
                             onerror="this.src='${pageContext.request.contextPath}/assets/default-news.jpg'"
                        />
                        <div class="featured-overlay">
                            <span class="featured-category">${homeCenter[0].categoryName}</span>
                            <h2 class="featured-title">${homeCenter[0].title}</h2>
                            <div class="featured-meta">
                                <span>👤 ${homeCenter[0].authorName}</span>
                                <span>📅 <fmt:formatDate value="${homeCenter[0].postedDate}" pattern="dd/MM/yyyy"/></span>
                                <span>👁️ ${homeCenter[0].viewCount} lượt xem</span>
                            </div>
                        </div>
                    </a>
                </c:if>
                
                <!-- Sidebar Featured Items -->
                <div class="featured-sidebar">
                    <c:forEach var="news" items="${homeLeft}" begin="0" end="2">
                        <a href="${pageContext.request.contextPath}/detail?id=${news.id}" class="sidebar-item">
                            <img src="${pageContext.request.contextPath}/uploads/${news.image}" 
                                 alt="${news.title}" 
                                 class="sidebar-image"
                                 onerror="this.src='${pageContext.request.contextPath}/assets/default-news.jpg'"
                            />
                            <div class="sidebar-overlay">
                                <h3 class="sidebar-title">${news.title}</h3>
                            </div>
                        </a>
                    </c:forEach>
                </div>
            </div>
        </div>
    </section>
    
    <!-- MAIN CONTENT -->
    <main class="main-content">
        <div class="container">
            <div class="content-wrapper" style="display: grid; grid-template-columns: 1fr 350px; gap: 30px;">
                <!-- Left Column - News by Category -->
                <div class="news-sections">
                    <!-- Latest News -->
                    <section class="news-section fade-in">
                        <div class="section-header">
                            <h2 class="section-title">
                                <span class="title-icon"></span>
                                Tin mới nhất
                            </h2>
                            <a href="#" class="view-all">Xem tất cả →</a>
                        </div>
                        <div class="news-grid">
                            <c:forEach var="news" items="${latestNews}">
                                <article class="news-card">
                                    <a href="${pageContext.request.contextPath}/detail?id=${news.id}">
                                        <div class="news-image-wrapper">
                                            <img src="${pageContext.request.contextPath}/uploads/${news.image}" 
                                                 alt="${news.title}" 
                                                 class="news-image"
                                                 onerror="this.src='${pageContext.request.contextPath}/assets/default-news.jpg'"
                                            />
                                            <span class="news-badge">${news.categoryName}</span>
                                        </div>
                                        <div class="news-content">
                                            <h3 class="news-title">${news.title}</h3>
                                            <p class="news-summary">${news.summary}</p>
                                            <div class="news-footer">
                                                <span class="news-author">👤 ${news.authorName}</span>
                                                <span class="news-views">👁️ ${news.viewCount}</span>
                                            </div>
                                        </div>
                                    </a>
                                </article>
                            </c:forEach>
                        </div>
                    </section>
                    
                    <!-- News by Categories -->
                    <c:forEach var="category" items="${categories}">
                        <c:if test="${not empty category.newsList}">
                            <section class="news-section fade-in">
                                <div class="section-header">
                                    <h2 class="section-title">
                                        <span class="title-icon"></span>
                                        ${category.name}
                                    </h2>
                                    <a href="${pageContext.request.contextPath}/category?name=${category.name}" class="view-all">
                                        Xem tất cả →
                                    </a>
                                </div>
                                <div class="news-grid">
                                    <c:forEach var="news" items="${category.newsList}" begin="0" end="3">
                                        <article class="news-card">
                                            <a href="${pageContext.request.contextPath}/detail?id=${news.id}">
                                                <div class="news-image-wrapper">
                                                    <img src="${pageContext.request.contextPath}/uploads/${news.image}" 
                                                         alt="${news.title}" 
                                                         class="news-image"
                                                         onerror="this.src='${pageContext.request.contextPath}/assets/default-news.jpg'"
                                                    />
                                                    <span class="news-badge">${category.name}</span>
                                                </div>
                                                <div class="news-content">
                                                    <h3 class="news-title">${news.title}</h3>
                                                    <p class="news-summary">${news.summary}</p>
                                                    <div class="news-footer">
                                                        <span class="news-author">👤 ${news.authorName}</span>
                                                        <span class="news-views">👁️ ${news.viewCount}</span>
                                                    </div>
                                                </div>
                                            </a>
                                        </article>
                                    </c:forEach>
                                </div>
                            </section>
                        </c:if>
                    </c:forEach>
                </div>
                
                <!-- Right Sidebar -->
                <aside class="sidebar-widgets">
                    <!-- Most Viewed Widget -->
                    <div class="widget fade-in">
                        <h3 class="widget-title">🔥 Tin xem nhiều nhất</h3>
                        <div class="trending-list">
                            <c:forEach var="news" items="${topViewed}" varStatus="status">
                                <a href="${pageContext.request.contextPath}/detail?id=${news.id}" class="trending-item">
                                    <div class="trending-number">${status.index + 1}</div>
                                    <div class="trending-content">
                                        <h4>${news.title}</h4>
                                        <p class="trending-date">
                                            <fmt:formatDate value="${news.postedDate}" pattern="dd/MM/yyyy"/>
                                        </p>
                                    </div>
                                </a>
                            </c:forEach>
                        </div>
                    </div>
                    
                    <!-- Categories Widget -->
                    <div class="widget fade-in">
                        <h3 class="widget-title">📁 Chuyên mục</h3>
                        <div class="category-list">
                            <c:forEach var="category" items="${categories}">
                                <a href="${pageContext.request.contextPath}/category?name=${category.name}" 
                                   class="category-item">
                                    ${category.name}
                                    <span class="category-count">
                                        ${category.newsList != null ? category.newsList.size() : 0}
                                    </span>
                                </a>
                            </c:forEach>
                        </div>
                    </div>
                    
                    <!-- Tags Widget -->
                    <div class="widget fade-in">
                        <h3 class="widget-title">🏷️ Tags phổ biến</h3>
                        <div class="tags-cloud">
                            <span class="tag">Breaking News</span>
                            <span class="tag">Chính trị</span>
                            <span class="tag">COVID-19</span>
                            <span class="tag">Kinh doanh</span>
                            <span class="tag">Công nghệ</span>
                            <span class="tag">AI</span>
                            <span class="tag">Bóng đá</span>
                            <span class="tag">Giải trí</span>
                        </div>
                    </div>
                </aside>
            </div>
        </div>
    </main>
    
    <!-- Include Footer -->
    <jsp:include page="/includes/news_index_footer.jsp" />
    
    <style>
    /* Additional styles for homepage specific elements */
    .category-list {
        display: flex;
        flex-direction: column;
        gap: 10px;
    }
    
    .category-item {
        display: flex;
        justify-content: space-between;
        align-items: center;
        padding: 12px 15px;
        background: var(--bg-light);
        border-radius: 8px;
        transition: all 0.3s ease;
        font-weight: 500;
    }
    
    .category-item:hover {
        background: var(--primary-color);
        color: white;
        transform: translateX(5px);
    }
    
    .category-count {
        background: white;
        color: var(--primary-color);
        padding: 3px 10px;
        border-radius: 12px;
        font-size: 12px;
        font-weight: 600;
    }
    
    .category-item:hover .category-count {
        background: var(--accent-color);
        color: white;
    }
    
    .tags-cloud {
        display: flex;
        flex-wrap: wrap;
        gap: 8px;
    }
    
    .tag {
        display: inline-block;
        padding: 6px 14px;
        background: var(--bg-light);
        border-radius: 20px;
        font-size: 13px;
        color: var(--text-dark);
        transition: all 0.3s ease;
        cursor: pointer;
    }
    
    .tag:hover {
        background: var(--primary-color);
        color: white;
        transform: translateY(-2px);
    }
    
    @media (max-width: 1024px) {
        .content-wrapper {
            grid-template-columns: 1fr !important;
        }
        
        .sidebar-widgets {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 20px;
        }
    }
    </style>
    
    <script>
    // Lazy load images
    document.addEventListener('DOMContentLoaded', function() {
        const images = document.querySelectorAll('img[data-src]');
        
        const imageObserver = new IntersectionObserver((entries, observer) => {
            entries.forEach(entry => {
                if (entry.isIntersecting) {
                    const img = entry.target;
                    img.src = img.dataset.src;
                    img.classList.add('loaded');
                    observer.unobserve(img);
                }
            });
        });
        
        images.forEach(img => imageObserver.observe(img));
    });
    
    // Smooth scroll for internal links
    document.querySelectorAll('a[href^="#"]').forEach(anchor => {
        anchor.addEventListener('click', function (e) {
            e.preventDefault();
            const target = document.querySelector(this.getAttribute('href'));
            if (target) {
                target.scrollIntoView({
                    behavior: 'smooth',
                    block: 'start'
                });
            }
        });
    });
    </script>
</body>
</html>