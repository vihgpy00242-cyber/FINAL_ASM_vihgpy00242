<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="description" content="Tin tức ${categoryName} - ABC News">
    <title>${categoryName} - ABC News</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/style.css">
</head>
<body>
    <!-- Include Header & Nav -->
    <jsp:include page="/includes/news_index_nav.jsp" />
    
    <!-- Category Header -->
    <section class="category-header">
        <div class="container">
            <div class="category-hero">
                <div class="category-icon">📰</div>
                <h1 class="category-title">${categoryName}</h1>
                <p class="category-desc">Cập nhật tin tức mới nhất về ${categoryName}</p>
            </div>
        </div>
    </section>
    
    <!-- Main Content -->
    <main class="category-page">
        <div class="container">
            <div class="category-wrapper">
                <!-- News List -->
                <div class="news-list-section">
                    <c:choose>
                        <c:when test="${not empty newsList}">
                            <!-- Featured News in Category -->
                            <c:if test="${newsList.size() > 0}">
                                <article class="category-featured fade-in">
                                    <a href="${pageContext.request.contextPath}/detail?id=${newsList[0].id}">
                                        <div class="featured-image-wrapper">
                                            <img src="${pageContext.request.contextPath}/uploads/${newsList[0].image}" 
                                                 alt="${newsList[0].title}"
                                                 onerror="this.src='${pageContext.request.contextPath}/assets/default-news.jpg'"
                                            />
                                            <div class="featured-badge">NỔI BẬT</div>
                                        </div>
                                        <div class="featured-info">
                                            <h2 class="featured-news-title">${newsList[0].title}</h2>
                                            <p class="featured-summary">${newsList[0].summary}</p>
                                            <div class="featured-meta">
                                                <span>👤 ${newsList[0].authorName}</span>
                                                <span>📅 <fmt:formatDate value="${newsList[0].postedDate}" pattern="dd/MM/yyyy"/></span>
                                                <span>👁️ ${newsList[0].viewCount} lượt xem</span>
                                            </div>
                                        </div>
                                    </a>
                                </article>
                            </c:if>
                            
                            <!-- News Grid -->
                            <div class="news-grid-full">
                                <c:forEach var="news" items="${newsList}" begin="1">
                                    <article class="news-card-full fade-in">
                                        <a href="${pageContext.request.contextPath}/detail?id=${news.id}">
                                            <div class="card-image-wrapper">
                                                <img src="${pageContext.request.contextPath}/uploads/${news.image}" 
                                                     alt="${news.title}"
                                                     onerror="this.src='${pageContext.request.contextPath}/assets/default-news.jpg'"
                                                />
                                            </div>
                                            <div class="card-content">
                                                <h3 class="card-title">${news.title}</h3>
                                                <p class="card-summary">${news.summary}</p>
                                                <div class="card-footer">
                                                    <div class="card-meta">
                                                        <span class="card-author">👤 ${news.authorName}</span>
                                                        <span class="card-date">
                                                            📅 <fmt:formatDate value="${news.postedDate}" pattern="dd/MM/yyyy"/>
                                                        </span>
                                                    </div>
                                                    <span class="card-views">👁️ ${news.viewCount}</span>
                                                </div>
                                            </div>
                                        </a>
                                    </article>
                                </c:forEach>
                            </div>
                            
                            <!-- Pagination -->
                            <div class="pagination">
                                <button class="page-btn prev" disabled>← Trước</button>
                                <div class="page-numbers">
                                    <button class="page-num active">1</button>
                                    <button class="page-num">2</button>
                                    <button class="page-num">3</button>
                                    <span class="page-dots">...</span>
                                    <button class="page-num">10</button>
                                </div>
                                <button class="page-btn next">Sau →</button>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <!-- Empty State -->
                            <div class="empty-state">
                                <div class="empty-icon">📭</div>
                                <h3>Chưa có tin tức nào</h3>
                                <p>Hiện tại chưa có tin tức nào trong chuyên mục này.</p>
                                <a href="${pageContext.request.contextPath}/index" class="btn-back">
                                    ← Quay về trang chủ
                                </a>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>
                
                <!-- Sidebar -->
                <aside class="sidebar-widgets">
                    <!-- Most Viewed -->
                    <div class="widget fade-in">
                        <h3 class="widget-title">🔥 Xem nhiều nhất</h3>
                        <div class="trending-list">
                            <c:forEach var="trending" items="${topViewed}" varStatus="status">
                                <a href="${pageContext.request.contextPath}/detail?id=${trending.id}" class="trending-item">
                                    <div class="trending-number">${status.index + 1}</div>
                                    <div class="trending-content">
                                        <h4>${trending.title}</h4>
                                        <p class="trending-date">
                                            <fmt:formatDate value="${trending.postedDate}" pattern="dd/MM/yyyy"/>
                                        </p>
                                    </div>
                                </a>
                            </c:forEach>
                        </div>
                    </div>
                    
                    <!-- Latest News -->
                    <div class="widget fade-in">
                        <h3 class="widget-title">📰 Tin mới nhất</h3>
                        <div class="latest-sidebar">
                            <c:forEach var="latest" items="${latestNews}" begin="0" end="4">
                                <a href="${pageContext.request.contextPath}/detail?id=${latest.id}" class="latest-item">
                                    <img src="${pageContext.request.contextPath}/uploads/${latest.image}" 
                                         alt="${latest.title}"
                                         onerror="this.src='${pageContext.request.contextPath}/assets/default-news.jpg'"
                                    />
                                    <div class="latest-content">
                                        <h4>${latest.title}</h4>
                                        <span class="latest-time">
                                            <fmt:formatDate value="${latest.postedDate}" pattern="dd/MM/yyyy"/>
                                        </span>
                                    </div>
                                </a>
                            </c:forEach>
                        </div>
                    </div>
                </aside>
            </div>
        </div>
    </main>
    
    <!-- Include Footer -->
    <jsp:include page="/includes/news_index_footer.jsp" />
    
    <style>
    /* Category Page Styles */
    .category-header {
        background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
        color: white;
        padding: 50px 0;
        margin-bottom: 40px;
    }
    
    .category-hero {
        text-align: center;
    }
    
    .category-icon {
        font-size: 60px;
        margin-bottom: 20px;
        animation: float 3s ease-in-out infinite;
    }
    
    @keyframes float {
        0%, 100% { transform: translateY(0); }
        50% { transform: translateY(-10px); }
    }
    
    .category-title {
        font-size: 42px;
        font-weight: 700;
        margin-bottom: 10px;
    }
    
    .category-desc {
        font-size: 18px;
        opacity: 0.95;
    }
    
    .category-page {
        padding: 0 0 40px;
    }
    
    .category-wrapper {
        display: grid;
        grid-template-columns: 1fr 350px;
        gap: 40px;
    }
    
    .news-list-section {
        min-height: 400px;
    }
    
    /* Featured News in Category */
    .category-featured {
        background: white;
        border-radius: 15px;
        overflow: hidden;
        box-shadow: var(--shadow-md);
        margin-bottom: 40px;
        transition: all 0.3s ease;
    }
    
    .category-featured:hover {
        transform: translateY(-5px);
        box-shadow: var(--shadow-lg);
    }
    
    .featured-image-wrapper {
        position: relative;
        height: 400px;
        overflow: hidden;
    }
    
    .featured-image-wrapper img {
        width: 100%;
        height: 100%;
        object-fit: cover;
        transition: transform 0.5s ease;
    }
    
    .category-featured:hover .featured-image-wrapper img {
        transform: scale(1.05);
    }
    
    .featured-badge {
        position: absolute;
        top: 20px;
        left: 20px;
        background: var(--accent-color);
        color: white;
        padding: 8px 16px;
        border-radius: 20px;
        font-size: 12px;
        font-weight: 700;
    }
    
    .featured-info {
        padding: 30px;
    }
    
    .featured-news-title {
        font-size: 28px;
        font-weight: 700;
        line-height: 1.3;
        margin-bottom: 15px;
        color: var(--text-dark);
    }
    
    .featured-summary {
        font-size: 16px;
        line-height: 1.6;
        color: var(--text-light);
        margin-bottom: 15px;
        display: -webkit-box;
        -webkit-line-clamp: 3;
        -webkit-box-orient: vertical;
        overflow: hidden;
    }
    
    .featured-meta {
        display: flex;
        gap: 20px;
        font-size: 14px;
        color: var(--text-light);
        flex-wrap: wrap;
    }
    
    /* News Grid Full Width */
    .news-grid-full {
        display: grid;
        grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
        gap: 25px;
        margin-bottom: 40px;
    }
    
    .news-card-full {
        background: white;
        border-radius: 12px;
        overflow: hidden;
        box-shadow: var(--shadow-sm);
        transition: all 0.3s ease;
    }
    
    .news-card-full:hover {
        transform: translateY(-8px);
        box-shadow: var(--shadow-lg);
    }
    
    .card-image-wrapper {
        height: 200px;
        overflow: hidden;
    }
    
    .card-image-wrapper img {
        width: 100%;
        height: 100%;
        object-fit: cover;
        transition: transform 0.5s ease;
    }
    
    .news-card-full:hover .card-image-wrapper img {
        transform: scale(1.1);
    }
    
    .card-content {
        padding: 20px;
    }
    
    .card-title {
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
    
    .card-summary {
        font-size: 14px;
        line-height: 1.5;
        color: var(--text-light);
        margin-bottom: 15px;
        display: -webkit-box;
        -webkit-line-clamp: 3;
        -webkit-box-orient: vertical;
        overflow: hidden;
    }
    
    .card-footer {
        display: flex;
        justify-content: space-between;
        align-items: center;
        padding-top: 12px;
        border-top: 1px solid var(--border-color);
        font-size: 13px;
    }
    
    .card-meta {
        display: flex;
        flex-direction: column;
        gap: 5px;
        color: var(--text-light);
    }
    
    .card-views {
        color: var(--accent-color);
        font-weight: 600;
    }
    
    /* Pagination */
    .pagination {
        display: flex;
        justify-content: center;
        align-items: center;
        gap: 10px;
        padding: 30px 0;
    }
    
    .page-btn, .page-num {
        padding: 10px 16px;
        border: 2px solid var(--border-color);
        background: white;
        border-radius: 8px;
        cursor: pointer;
        font-weight: 500;
        transition: all 0.3s ease;
    }
    
    .page-btn:hover:not(:disabled), .page-num:hover {
        border-color: var(--primary-color);
        color: var(--primary-color);
    }
    
    .page-btn:disabled {
        opacity: 0.5;
        cursor: not-allowed;
    }
    
    .page-num.active {
        background: var(--primary-color);
        color: white;
        border-color: var(--primary-color);
    }
    
    .page-numbers {
        display: flex;
        gap: 5px;
        align-items: center;
    }
    
    .page-dots {
        padding: 0 5px;
        color: var(--text-light);
    }
    
    /* Empty State */
    .empty-state {
        text-align: center;
        padding: 80px 20px;
        background: white;
        border-radius: 15px;
        box-shadow: var(--shadow-sm);
    }
    
    .empty-icon {
        font-size: 80px;
        margin-bottom: 20px;
        opacity: 0.5;
    }
    
    .empty-state h3 {
        font-size: 24px;
        margin-bottom: 10px;
        color: var(--text-dark);
    }
    
    .empty-state p {
        font-size: 16px;
        color: var(--text-light);
        margin-bottom: 25px;
    }
    
    .btn-back {
        display: inline-block;
        padding: 12px 30px;
        background: var(--primary-color);
        color: white;
        border-radius: 25px;
        font-weight: 600;
        transition: all 0.3s ease;
    }
    
    .btn-back:hover {
        background: var(--secondary-color);
        transform: translateY(-2px);
        box-shadow: var(--shadow-md);
    }
    
    /* Sidebar styles reuse from main page */
    .latest-sidebar {
        display: flex;
        flex-direction: column;
        gap: 15px;
    }
    
    .latest-item {
        display: flex;
        gap: 12px;
        padding: 10px;
        border-radius: 8px;
        transition: all 0.3s ease;
    }
    
    .latest-item:hover {
        background: var(--bg-light);
    }
    
    .latest-item img {
        width: 80px;
        height: 80px;
        object-fit: cover;
        border-radius: 8px;
        flex-shrink: 0;
    }
    
    .latest-content {
        flex: 1;
    }
    
    .latest-content h4 {
        font-size: 14px;
        font-weight: 600;
        line-height: 1.4;
        margin-bottom: 6px;
        display: -webkit-box;
        -webkit-line-clamp: 3;
        -webkit-box-orient: vertical;
        overflow: hidden;
    }
    
    .latest-time {
        font-size: 12px;
        color: var(--text-light);
    }
    
    /* Responsive */
    @media (max-width: 1024px) {
        .category-wrapper {
            grid-template-columns: 1fr;
        }
        
        .news-grid-full {
            grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));
        }
    }
    
    @media (max-width: 768px) {
        .category-title {
            font-size: 32px;
        }
        
        .category-desc {
            font-size: 16px;
        }
        
        .featured-image-wrapper {
            height: 250px;
        }
        
        .featured-news-title {
            font-size: 22px;
        }
        
        .news-grid-full {
            grid-template-columns: 1fr;
        }
        
        .pagination {
            flex-wrap: wrap;
        }
    }
    </style>
    
    <script>
    // Scroll animation for news cards
    document.addEventListener('DOMContentLoaded', function() {
        const observerOptions = {
            threshold: 0.1,
            rootMargin: '0px 0px -50px 0px'
        };
        
        const observer = new IntersectionObserver((entries) => {
            entries.forEach((entry, index) => {
                if (entry.isIntersecting) {
                    setTimeout(() => {
                        entry.target.style.opacity = '1';
                        entry.target.style.transform = 'translateY(0)';
                    }, index * 100);
                    observer.unobserve(entry.target);
                }
            });
        }, observerOptions);
        
        document.querySelectorAll('.news-card-full').forEach(card => {
            card.style.opacity = '0';
            card.style.transform = 'translateY(30px)';
            card.style.transition = 'all 0.5s ease';
            observer.observe(card);
        });
    });
    </script>
</body>
</html>