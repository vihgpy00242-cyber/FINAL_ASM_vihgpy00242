<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="description" content="Kết quả tìm kiếm: ${keyword}">
    <title>Tìm kiếm: ${keyword} - ABC News</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/style.css">
</head>
<body>
    <!-- Include Header & Nav -->
    <jsp:include page="/includes/news_index_nav.jsp" />
    
    <!-- Search Header -->
    <section class="search-header">
        <div class="container">
            <div class="search-hero">
                <div class="search-icon">🔍</div>
                <h1 class="search-title">Kết quả tìm kiếm</h1>
                <p class="search-keyword">
                    Từ khóa: <strong>"${keyword}"</strong>
                </p>
                <c:if test="${not empty searchResults}">
                    <p class="search-count">
                        Tìm thấy <strong>${fn:length(searchResults)}</strong> kết quả
                    </p>
                </c:if>
            </div>
            
            <!-- Search Form -->
            <form action="${pageContext.request.contextPath}/search" method="get" class="search-form-large">
                <input 
                    type="text" 
                    name="keyword" 
                    class="search-input-large" 
                    placeholder="Nhập từ khóa tìm kiếm..." 
                    value="${keyword}"
                    required
                />
                <button type="submit" class="btn-search-large">
                    🔍 Tìm kiếm
                </button>
            </form>
        </div>
    </section>
    
    <!-- Main Content -->
    <main class="search-page">
        <div class="container">
            <div class="search-wrapper">
                <!-- Search Results -->
                <div class="search-results-section">
                    <c:choose>
                        <c:when test="${not empty searchResults}">
                            <!-- Results Count -->
                            <div class="results-header">
                                <h2>Kết quả tìm kiếm</h2>
                                <div class="filter-options">
                                    <select class="sort-select">
                                        <option>Mới nhất</option>
                                        <option>Xem nhiều nhất</option>
                                        <option>Liên quan nhất</option>
                                    </select>
                                </div>
                            </div>
                            
                            <!-- Results List -->
                            <div class="results-list">
                                <c:forEach var="news" items="${searchResults}">
                                    <article class="result-item fade-in">
                                        <a href="${pageContext.request.contextPath}/detail?id=${news.id}">
                                            <div class="result-image">
                                                <img src="${pageContext.request.contextPath}/uploads/${news.image}" 
                                                     alt="${news.title}"
                                                     onerror="this.src='${pageContext.request.contextPath}/assets/default-news.jpg'"
                                                />
                                                <span class="result-category">${news.categoryName}</span>
                                            </div>
                                            <div class="result-content">
                                                <h3 class="result-title">${news.title}</h3>
                                                <p class="result-summary">${news.summary}</p>
                                                <div class="result-meta">
                                                    <span class="result-author">👤 ${news.authorName}</span>
                                                    <span class="result-date">
                                                        📅 <fmt:formatDate value="${news.postedDate}" pattern="dd/MM/yyyy"/>
                                                    </span>
                                                    <span class="result-views">👁️ ${news.viewCount} lượt xem</span>
                                                </div>
                                            </div>
                                        </a>
                                    </article>
                                </c:forEach>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <!-- No Results -->
                            <div class="no-results">
                                <div class="no-results-icon">🔍</div>
                                <h3>Không tìm thấy kết quả</h3>
                                <p>Không tìm thấy tin tức nào phù hợp với từ khóa "<strong>${keyword}</strong>"</p>
                                <div class="search-suggestions">
                                    <h4>Gợi ý:</h4>
                                    <ul>
                                        <li>Kiểm tra lại chính tả của từ khóa</li>
                                        <li>Thử sử dụng từ khóa khác hoặc từ khóa tổng quát hơn</li>
                                        <li>Tìm kiếm theo chuyên mục hoặc thời gian cụ thể</li>
                                    </ul>
                                </div>
                                <a href="${pageContext.request.contextPath}/index" class="btn-back-home">
                                    ← Quay về trang chủ
                                </a>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>
                
                <!-- Sidebar -->
                <aside class="sidebar-widgets">
                    <!-- Popular Searches -->
                    <div class="widget fade-in">
                        <h3 class="widget-title">🔥 Tìm kiếm phổ biến</h3>
                        <div class="popular-searches">
                            <a href="${pageContext.request.contextPath}/search?keyword=thời sự" class="search-tag">Thời sự</a>
                            <a href="${pageContext.request.contextPath}/search?keyword=kinh tế" class="search-tag">Kinh tế</a>
                            <a href="${pageContext.request.contextPath}/search?keyword=công nghệ" class="search-tag">Công nghệ</a>
                            <a href="${pageContext.request.contextPath}/search?keyword=thể thao" class="search-tag">Thể thao</a>
                            <a href="${pageContext.request.contextPath}/search?keyword=giải trí" class="search-tag">Giải trí</a>
                            <a href="${pageContext.request.contextPath}/search?keyword=sức khỏe" class="search-tag">Sức khỏe</a>
                            <a href="${pageContext.request.contextPath}/search?keyword=du lịch" class="search-tag">Du lịch</a>
                            <a href="${pageContext.request.contextPath}/search?keyword=giáo dục" class="search-tag">Giáo dục</a>
                        </div>
                    </div>
                    
                    <!-- Most Viewed -->
                    <div class="widget fade-in">
                        <h3 class="widget-title">📰 Tin xem nhiều</h3>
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
                        <h3 class="widget-title">⏰ Tin mới nhất</h3>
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
    /* Search Page Styles */
    .search-header {
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        color: white;
        padding: 50px 0 40px;
        margin-bottom: 40px;
    }
    
    .search-hero {
        text-align: center;
        margin-bottom: 30px;
    }
    
    .search-icon {
        font-size: 60px;
        margin-bottom: 20px;
        animation: pulse 2s ease-in-out infinite;
    }
    
    @keyframes pulse {
        0%, 100% { transform: scale(1); }
        50% { transform: scale(1.1); }
    }
    
    .search-title {
        font-size: 38px;
        font-weight: 700;
        margin-bottom: 15px;
    }
    
    .search-keyword {
        font-size: 20px;
        margin-bottom: 10px;
        opacity: 0.95;
    }
    
    .search-keyword strong {
        color: #ffd700;
    }
    
    .search-count {
        font-size: 16px;
        opacity: 0.9;
    }
    
    .search-form-large {
        display: flex;
        gap: 12px;
        max-width: 700px;
        margin: 0 auto;
    }
    
    .search-input-large {
        flex: 1;
        padding: 16px 25px;
        border: none;
        border-radius: 30px;
        font-size: 16px;
        box-shadow: 0 4px 12px rgba(0,0,0,0.1);
    }
    
    .search-input-large:focus {
        outline: none;
        box-shadow: 0 4px 20px rgba(0,0,0,0.2);
    }
    
    .btn-search-large {
        padding: 16px 35px;
        background: var(--accent-color);
        color: white;
        border: none;
        border-radius: 30px;
        font-weight: 600;
        font-size: 16px;
        cursor: pointer;
        transition: all 0.3s ease;
        white-space: nowrap;
    }
    
    .btn-search-large:hover {
        background: #c0392b;
        transform: translateY(-2px);
        box-shadow: 0 6px 20px rgba(0,0,0,0.3);
    }
    
    .search-page {
        padding: 0 0 40px;
    }
    
    .search-wrapper {
        display: grid;
        grid-template-columns: 1fr 350px;
        gap: 40px;
    }
    
    .results-header {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-bottom: 30px;
        padding-bottom: 15px;
        border-bottom: 2px solid var(--border-color);
    }
    
    .results-header h2 {
        font-size: 24px;
        font-weight: 700;
        color: var(--text-dark);
    }
    
    .sort-select {
        padding: 10px 20px;
        border: 2px solid var(--border-color);
        border-radius: 25px;
        font-size: 14px;
        cursor: pointer;
        background: white;
        transition: all 0.3s ease;
    }
    
    .sort-select:focus {
        outline: none;
        border-color: var(--primary-color);
    }
    
    /* Results List */
    .results-list {
        display: flex;
        flex-direction: column;
        gap: 25px;
    }
    
    .result-item {
        background: white;
        border-radius: 12px;
        overflow: hidden;
        box-shadow: var(--shadow-sm);
        transition: all 0.3s ease;
    }
    
    .result-item:hover {
        transform: translateX(5px);
        box-shadow: var(--shadow-md);
    }
    
    .result-item a {
        display: flex;
        gap: 20px;
    }
    
    .result-image {
        position: relative;
        width: 280px;
        height: 200px;
        flex-shrink: 0;
        overflow: hidden;
    }
    
    .result-image img {
        width: 100%;
        height: 100%;
        object-fit: cover;
        transition: transform 0.5s ease;
    }
    
    .result-item:hover .result-image img {
        transform: scale(1.1);
    }
    
    .result-category {
        position: absolute;
        top: 10px;
        left: 10px;
        background: var(--accent-color);
        color: white;
        padding: 5px 12px;
        border-radius: 15px;
        font-size: 12px;
        font-weight: 600;
    }
    
    .result-content {
        flex: 1;
        padding: 20px;
        display: flex;
        flex-direction: column;
        justify-content: space-between;
    }
    
    .result-title {
        font-size: 20px;
        font-weight: 700;
        line-height: 1.4;
        margin-bottom: 12px;
        color: var(--text-dark);
    }
    
    .result-summary {
        font-size: 15px;
        line-height: 1.6;
        color: var(--text-light);
        margin-bottom: 15px;
        display: -webkit-box;
        -webkit-line-clamp: 3;
        -webkit-box-orient: vertical;
        overflow: hidden;
    }
    
    .result-meta {
        display: flex;
        gap: 20px;
        font-size: 14px;
        color: var(--text-light);
        padding-top: 12px;
        border-top: 1px solid var(--border-color);
        flex-wrap: wrap;
    }
    
    /* No Results */
    .no-results {
        background: white;
        border-radius: 15px;
        padding: 60px 40px;
        text-align: center;
        box-shadow: var(--shadow-sm);
    }
    
    .no-results-icon {
        font-size: 80px;
        margin-bottom: 20px;
        opacity: 0.5;
    }
    
    .no-results h3 {
        font-size: 28px;
        margin-bottom: 15px;
        color: var(--text-dark);
    }
    
    .no-results p {
        font-size: 16px;
        color: var(--text-light);
        margin-bottom: 30px;
    }
    
    .search-suggestions {
        text-align: left;
        max-width: 500px;
        margin: 30px auto;
        padding: 20px;
        background: var(--bg-light);
        border-radius: 10px;
    }
    
    .search-suggestions h4 {
        margin-bottom: 15px;
        color: var(--text-dark);
    }
    
    .search-suggestions ul {
        list-style: none;
        padding-left: 0;
    }
    
    .search-suggestions li {
        padding: 8px 0;
        padding-left: 25px;
        position: relative;
        color: var(--text-light);
    }
    
    .search-suggestions li::before {
        content: '✓';
        position: absolute;
        left: 0;
        color: var(--primary-color);
        font-weight: 700;
    }
    
    .btn-back-home {
        display: inline-block;
        padding: 14px 35px;
        background: var(--primary-color);
        color: white;
        border-radius: 30px;
        font-weight: 600;
        margin-top: 20px;
        transition: all 0.3s ease;
    }
    
    .btn-back-home:hover {
        background: var(--secondary-color);
        transform: translateY(-2px);
        box-shadow: var(--shadow-md);
    }
    
    /* Popular Searches */
    .popular-searches {
        display: flex;
        flex-wrap: wrap;
        gap: 8px;
    }
    
    .search-tag {
        padding: 8px 16px;
        background: var(--bg-light);
        border-radius: 20px;
        font-size: 14px;
        color: var(--text-dark);
        transition: all 0.3s ease;
        border: 2px solid transparent;
    }
    
    .search-tag:hover {
        background: var(--primary-color);
        color: white;
        transform: translateY(-2px);
    }
    
    /* Sidebar styles reuse */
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
        .search-wrapper {
            grid-template-columns: 1fr;
        }
    }
    
    @media (max-width: 768px) {
        .search-title {
            font-size: 28px;
        }
        
        .search-form-large {
            flex-direction: column;
        }
        
        .result-item a {
            flex-direction: column;
        }
        
        .result-image {
            width: 100%;
            height: 200px;
        }
        
        .no-results {
            padding: 40px 20px;
        }
    }
    </style>
    
    <script>
    // Highlight search keyword in results
    document.addEventListener('DOMContentLoaded', function() {
        const keyword = "${keyword}";
        if (keyword) {
            const resultTitles = document.querySelectorAll('.result-title, .result-summary');
            resultTitles.forEach(element => {
                const text = element.textContent;
                const regex = new RegExp(keyword, 'gi');
                const highlightedText = text.replace(regex, '<mark>$&</mark>');
                element.innerHTML = highlightedText;
            });
        }
    });
    </script>
    
    <style>
    mark {
        background: #ffd700;
        padding: 2px 4px;
        border-radius: 3px;
        font-weight: 600;
    }
    </style>
</body>
</html>