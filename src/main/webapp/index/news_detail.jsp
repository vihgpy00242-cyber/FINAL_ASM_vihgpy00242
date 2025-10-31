<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="description" content="${news.title}">
    <title>${news.title} - ABC News</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/style.css">
</head>
<body>
    <!-- Include Header & Nav -->
    <jsp:include page="/includes/news_index_nav.jsp" />
    
    <!-- BREADCRUMB -->
    <div class="breadcrumb-section">
        <div class="container">
            <nav class="breadcrumb">
                <a href="${pageContext.request.contextPath}/index">Trang chủ</a>
                <span class="separator">›</span>
                <a href="${pageContext.request.contextPath}/category?name=${news.categoryName}">${news.categoryName}</a>
                <span class="separator">›</span>
                <span class="current">${news.title}</span>
            </nav>
        </div>
    </div>
    
    <!-- MAIN CONTENT -->
    <main class="detail-page">
        <div class="container">
            <div class="detail-wrapper">
                <!-- Article Content -->
                <article class="article-main fade-in">
                    <!-- Article Header -->
                    <header class="article-header">
                        <span class="article-category">${news.categoryName}</span>
                        <h1 class="article-title">${news.title}</h1>
                        
                        <div class="article-meta">
                            <div class="meta-left">
                                <span class="meta-item">
                                    👤 <strong>${news.authorName}</strong>
                                </span>
                                <span class="meta-item">
                                    📅 <fmt:formatDate value="${news.postedDate}" pattern="dd/MM/yyyy HH:mm"/>
                                </span>
                                <span class="meta-item">
                                    👁️ ${news.viewCount} lượt xem
                                </span>
                            </div>
                            <div class="share-buttons">
                                <button class="share-btn" onclick="shareOnFacebook()" title="Chia sẻ lên Facebook">
                                    <span>f</span>
                                </button>
                                <button class="share-btn" onclick="shareOnTwitter()" title="Chia sẻ lên Twitter">
                                    <span>𝕏</span>
                                </button>
                                <button class="share-btn" onclick="copyLink()" title="Sao chép liên kết">
                                    <span>🔗</span>
                                </button>
                            </div>
                        </div>
                    </header>
                    
                    <!-- Featured Image -->
                    <div class="article-image">
                        <img src="${pageContext.request.contextPath}/uploads/${news.image}" 
                             alt="${news.title}"
                             onerror="this.src='${pageContext.request.contextPath}/assets/default-news.jpg'"
                        />
                    </div>
                    
                    <!-- Article Body -->
                    <div class="article-body">
                        ${news.content}
                    </div>
                    
                    <!-- Article Footer -->
                    <footer class="article-footer">
                        <div class="tags">
                            <span class="tag-label">Tags:</span>
                            <span class="tag">${news.categoryName}</span>
                            <span class="tag">Tin tức</span>
                            <span class="tag">Breaking News</span>
                        </div>
                        
                        <div class="share-section">
                            <h4>Chia sẻ bài viết:</h4>
                            <div class="share-buttons">
                                <button class="share-btn-large facebook" onclick="shareOnFacebook()">
                                    <span>f</span> Facebook
                                </button>
                                <button class="share-btn-large twitter" onclick="shareOnTwitter()">
                                    <span>𝕏</span> Twitter
                                </button>
                                <button class="share-btn-large link" onclick="copyLink()">
                                    <span>🔗</span> Copy Link
                                </button>
                            </div>
                        </div>
                    </footer>
                    
                    <!-- Author Box -->
                    <div class="author-box">
                        <div class="author-avatar">
                            ${news.authorName.substring(0,1).toUpperCase()}
                        </div>
                        <div class="author-info">
                            <h4 class="author-name">${news.authorName}</h4>
                            <p class="author-role">Phóng viên ABC News</p>
                            <p class="author-bio">
                                Phóng viên có nhiều năm kinh nghiệm trong ngành báo chí, 
                                chuyên về lĩnh vực ${news.categoryName}.
                            </p>
                        </div>
                    </div>
                    
                    <!-- Related News -->
                    <section class="related-news">
                        <h3 class="related-title">Tin liên quan</h3>
                        <div class="related-grid">
                            <c:forEach var="related" items="${latestNews}" begin="0" end="3">
                                <c:if test="${related.id ne news.id}">
                                    <article class="related-card">
                                        <a href="${pageContext.request.contextPath}/detail?id=${related.id}">
                                            <img src="${pageContext.request.contextPath}/uploads/${related.image}" 
                                                 alt="${related.title}"
                                                 onerror="this.src='${pageContext.request.contextPath}/assets/default-news.jpg'"
                                            />
                                            <div class="related-content">
                                                <h4>${related.title}</h4>
                                                <p class="related-date">
                                                    <fmt:formatDate value="${related.postedDate}" pattern="dd/MM/yyyy"/>
                                                </p>
                                            </div>
                                        </a>
                                    </article>
                                </c:if>
                            </c:forEach>
                        </div>
                    </section>
                </article>
                
                <!-- Sidebar -->
                <aside class="sidebar-widgets">
                    <!-- Most Viewed -->
                    <div class="widget fade-in">
                        <h3 class="widget-title">🔥 Tin xem nhiều</h3>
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
                    
                    <!-- Latest News Sidebar -->
                    <div class="widget fade-in">
                        <h3 class="widget-title">📰 Tin mới nhất</h3>
                        <div class="latest-sidebar">
                            <c:forEach var="latest" items="${latestNews}" begin="0" end="4">
                                <c:if test="${latest.id ne news.id}">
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
                                </c:if>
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
    /* Detail Page Styles */
    .breadcrumb-section {
        background: var(--bg-light);
        padding: 15px 0;
        border-bottom: 1px solid var(--border-color);
    }
    
    .breadcrumb {
        display: flex;
        align-items: center;
        gap: 10px;
        font-size: 14px;
    }
    
    .breadcrumb a {
        color: var(--primary-color);
        transition: color 0.3s;
    }
    
    .breadcrumb a:hover {
        color: var(--accent-color);
    }
    
    .breadcrumb .separator {
        color: var(--text-light);
    }
    
    .breadcrumb .current {
        color: var(--text-dark);
        font-weight: 500;
        display: -webkit-box;
        -webkit-line-clamp: 1;
        -webkit-box-orient: vertical;
        overflow: hidden;
    }
    
    .detail-page {
        padding: 40px 0;
    }
    
    .detail-wrapper {
        display: grid;
        grid-template-columns: 1fr 350px;
        gap: 40px;
    }
    
    .article-main {
        background: white;
        border-radius: 15px;
        padding: 40px;
        box-shadow: var(--shadow-sm);
    }
    
    .article-header {
        margin-bottom: 30px;
    }
    
    .article-category {
        display: inline-block;
        background: var(--accent-color);
        color: white;
        padding: 6px 15px;
        border-radius: 20px;
        font-size: 13px;
        font-weight: 600;
        text-transform: uppercase;
        margin-bottom: 15px;
    }
    
    .article-title {
        font-size: 36px;
        font-weight: 700;
        line-height: 1.3;
        color: var(--text-dark);
        margin-bottom: 20px;
    }
    
    .article-meta {
        display: flex;
        justify-content: space-between;
        align-items: center;
        padding: 15px 0;
        border-top: 1px solid var(--border-color);
        border-bottom: 1px solid var(--border-color);
    }
    
    .meta-left {
        display: flex;
        gap: 20px;
        flex-wrap: wrap;
    }
    
    .meta-item {
        font-size: 14px;
        color: var(--text-light);
    }
    
    .share-buttons {
        display: flex;
        gap: 8px;
    }
    
    .share-btn {
        width: 36px;
        height: 36px;
        border-radius: 50%;
        border: none;
        background: var(--bg-light);
        color: var(--text-dark);
        cursor: pointer;
        transition: all 0.3s ease;
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 18px;
    }
    
    .share-btn:hover {
        transform: translateY(-3px);
        box-shadow: var(--shadow-md);
    }
    
    .share-btn:nth-child(1):hover {
        background: #1877f2;
        color: white;
    }
    
    .share-btn:nth-child(2):hover {
        background: #000;
        color: white;
    }
    
    .share-btn:nth-child(3):hover {
        background: var(--primary-color);
        color: white;
    }
    
    .article-image {
        margin: 30px 0;
        border-radius: 12px;
        overflow: hidden;
        box-shadow: var(--shadow-md);
    }
    
    .article-image img {
        width: 100%;
        height: auto;
        display: block;
    }
    
    .article-body {
        font-size: 18px;
        line-height: 1.8;
        color: var(--text-dark);
        margin: 30px 0;
    }
    
    .article-body p {
        margin-bottom: 20px;
    }
    
    .article-body img {
        max-width: 100%;
        height: auto;
        margin: 25px 0;
        border-radius: 8px;
    }
    
    .article-body h2, .article-body h3 {
        margin-top: 30px;
        margin-bottom: 15px;
        color: var(--text-dark);
    }
    
    .article-footer {
        margin-top: 40px;
        padding-top: 30px;
        border-top: 2px solid var(--border-color);
    }
    
    .tags {
        display: flex;
        align-items: center;
        gap: 10px;
        margin-bottom: 30px;
        flex-wrap: wrap;
    }
    
    .tag-label {
        font-weight: 600;
        color: var(--text-dark);
    }
    
    .tag {
        padding: 6px 14px;
        background: var(--bg-light);
        border-radius: 20px;
        font-size: 13px;
        color: var(--text-dark);
        transition: all 0.3s ease;
    }
    
    .tag:hover {
        background: var(--primary-color);
        color: white;
    }
    
    .share-section h4 {
        margin-bottom: 15px;
        font-size: 18px;
    }
    
    .share-btn-large {
        padding: 12px 25px;
        border: none;
        border-radius: 8px;
        cursor: pointer;
        font-weight: 600;
        font-size: 14px;
        transition: all 0.3s ease;
        display: inline-flex;
        align-items: center;
        gap: 8px;
        margin-right: 10px;
        margin-bottom: 10px;
    }
    
    .share-btn-large.facebook {
        background: #1877f2;
        color: white;
    }
    
    .share-btn-large.twitter {
        background: #000;
        color: white;
    }
    
    .share-btn-large.link {
        background: var(--primary-color);
        color: white;
    }
    
    .share-btn-large:hover {
        transform: translateY(-2px);
        box-shadow: var(--shadow-md);
    }
    
    .author-box {
        display: flex;
        gap: 20px;
        padding: 25px;
        background: var(--bg-light);
        border-radius: 12px;
        margin-top: 40px;
    }
    
    .author-avatar {
        width: 80px;
        height: 80px;
        border-radius: 50%;
        background: var(--primary-color);
        color: white;
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 32px;
        font-weight: 700;
        flex-shrink: 0;
    }
    
    .author-info {
        flex: 1;
    }
    
    .author-name {
        font-size: 20px;
        font-weight: 700;
        margin-bottom: 5px;
        color: var(--text-dark);
    }
    
    .author-role {
        font-size: 14px;
        color: var(--primary-color);
        font-weight: 600;
        margin-bottom: 10px;
    }
    
    .author-bio {
        font-size: 15px;
        line-height: 1.6;
        color: var(--text-light);
    }
    
    .related-news {
        margin-top: 50px;
        padding-top: 30px;
        border-top: 2px solid var(--border-color);
    }
    
    .related-title {
        font-size: 24px;
        font-weight: 700;
        margin-bottom: 25px;
        color: var(--text-dark);
    }
    
    .related-grid {
        display: grid;
        grid-template-columns: repeat(auto-fill, minmax(200px, 1fr));
        gap: 20px;
    }
    
    .related-card {
        border-radius: 12px;
        overflow: hidden;
        box-shadow: var(--shadow-sm);
        transition: all 0.3s ease;
    }
    
    .related-card:hover {
        transform: translateY(-5px);
        box-shadow: var(--shadow-md);
    }
    
    .related-card img {
        width: 100%;
        height: 150px;
        object-fit: cover;
    }
    
    .related-content {
        padding: 15px;
    }
    
    .related-content h4 {
        font-size: 15px;
        font-weight: 600;
        line-height: 1.4;
        margin-bottom: 8px;
        display: -webkit-box;
        -webkit-line-clamp: 2;
        -webkit-box-orient: vertical;
        overflow: hidden;
    }
    
    .related-date {
        font-size: 13px;
        color: var(--text-light);
    }
    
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
    
    @media (max-width: 1024px) {
        .detail-wrapper {
            grid-template-columns: 1fr;
        }
        
        .article-title {
            font-size: 28px;
        }
        
        .article-body {
            font-size: 16px;
        }
    }
    
    @media (max-width: 768px) {
        .article-main {
            padding: 25px 20px;
        }
        
        .article-meta {
            flex-direction: column;
            gap: 15px;
            align-items: flex-start;
        }
        
        .related-grid {
            grid-template-columns: 1fr;
        }
        
        .author-box {
            flex-direction: column;
            align-items: center;
            text-align: center;
        }
    }
    </style>
    
    <script>
    // Share functions
    function shareOnFacebook() {
        const url = encodeURIComponent(window.location.href);
        window.open('https://www.facebook.com/sharer/sharer.php?u=' + url, '_blank', 'width=600,height=400');
    }
    
    function shareOnTwitter() {
        const url = encodeURIComponent(window.location.href);
        const text = encodeURIComponent(document.querySelector('.article-title').textContent);
        window.open('https://twitter.com/intent/tweet?url=' + url + '&text=' + text, '_blank', 'width=600,height=400');
    }
    
    function copyLink() {
        const url = window.location.href;
        navigator.clipboard.writeText(url).then(() => {
            alert('Đã sao chép liên kết!');
        }).catch(err => {
            console.error('Lỗi khi sao chép:', err);
        });
    }
    
    // Reading progress bar
    window.addEventListener('scroll', () => {
        const article = document.querySelector('.article-body');
        if (!article) return;
        
        const articleTop = article.offsetTop;
        const articleHeight = article.offsetHeight;
        const scrolled = window.pageYOffset - articleTop;
        const progress = Math.min(Math.max((scrolled / articleHeight) * 100, 0), 100);
        
        // You can add a progress bar element here
        console.log('Reading progress:', progress + '%');
    });
    </script>
</body>
</html>