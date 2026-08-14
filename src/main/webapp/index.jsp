<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="description" content="Blogify is a premium minimal blog platform built in Java MVC.">
    <title>Blogify | Home</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>
    <!-- Sticky Navbar -->
    <header class="navbar">
        <div class="container nav-container">
            <a href="${pageContext.request.contextPath}/home" class="brand">
                <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="3" stroke-linecap="round" stroke-linejoin="round" style="margin-right: 8px;">
                    <polygon points="12 2 2 7 12 12 22 7 12 2"></polygon>
                    <polyline points="2 17 12 22 22 17"></polyline>
                    <polyline points="2 12 12 17 22 12"></polyline>
                </svg>
                Blogify
            </a>
            <ul class="nav-links">
                <li><a href="${pageContext.request.contextPath}/home" class="active">Feed</a></li>
                <c:choose>
                    <c:when test="${not empty sessionScope.user}">
                        <li><a href="${pageContext.request.contextPath}/dashboard">Dashboard</a></li>
                        <li><a href="${pageContext.request.contextPath}/logout" class="btn btn-secondary" style="padding: 0.4rem 1rem;">Logout</a></li>
                    </c:when>
                    <c:otherwise>
                        <li><a href="${pageContext.request.contextPath}/login">Login</a></li>
                        <li><a href="${pageContext.request.contextPath}/register" class="btn btn-primary" style="color: #fff; padding: 0.4rem 1rem;">Register</a></li>
                    </c:otherwise>
                </c:choose>
                <li>
                    <button id="theme-toggle-btn" class="theme-toggle btn-secondary" style="padding: 0.4rem;"></button>
                </li>
            </ul>
        </div>
    </header>

    <!-- Hero Section -->
    <section class="hero container">
        <h1 class="hero-title">Ideas that paint the <span>digital canvas.</span></h1>
        <p class="hero-subtitle">Discover premium articles on modern frontend engineering, design structures, systems, and product metrics.</p>
    </section>

    <!-- Featured Post Section -->
    <c:if test="${not empty featuredPost}">
        <section class="container">
            <div class="featured-post glass-panel" onclick="window.location.href='blog?id=${featuredPost.id}'">
                <div class="featured-img-wrapper">
                    <img src="${featuredPost.coverImage}" alt="${featuredPost.title}" class="featured-img">
                </div>
                <div class="featured-content">
                    <div class="featured-meta">
                        <span class="badge">${featuredPost.category}</span>
                        <span style="font-size: 0.8rem; color: var(--text-muted);">${featuredPost.readTime}</span>
                    </div>
                    <h2 class="featured-title" style="margin-bottom: 1rem; line-height: 1.2;">${featuredPost.title}</h2>
                    <p class="featured-snippet" style="margin-bottom: 2rem; color: var(--text-secondary);">${featuredPost.snippet}</p>
                    <div class="featured-footer">
                        <div class="author-info">
                            <div class="avatar">${fn:substring(featuredPost.author, 0, 1)}</div>
                            <div>
                                <p style="font-weight: 600; font-size: 0.9rem;">${featuredPost.author}</p>
                                <p style="font-size: 0.75rem; color: var(--text-muted);">${featuredPost.date}</p>
                            </div>
                        </div>
                        <a href="blog?id=${featuredPost.id}" style="color: var(--color-primary); font-weight: 600; text-decoration: none; display: flex; align-items: center; gap: 4px;">
                            Read Post
                            <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                <line x1="5" y1="12" x2="19" y2="12"></line>
                                <polyline points="12 5 19 12 12 19"></polyline>
                            </svg>
                        </a>
                    </div>
                </div>
            </div>
        </section>
    </c:if>

    <!-- Latest Blogs & Filter Section -->
    <section class="container animate-fade-in">
        <div class="feed-header" style="margin-bottom: 2rem; border-bottom: 1px solid var(--border-color); padding-bottom: 1rem;">
            <h2>Latest Articles</h2>
        </div>

        <div class="feed-controls">
            <!-- Advanced Search Filters -->
            <form action="home" method="get" class="search-input-wrapper" style="max-width: 400px; display: flex; gap: 8px;">
                <input type="text" name="query" placeholder="Search posts..." value="${searchQuery}">
                <input type="hidden" name="category" value="${selectedCategory}">
                <button type="submit" class="btn btn-primary" style="padding: 0.5rem 1rem;">Search</button>
            </form>

            <!-- Category Tab List -->
            <div class="category-filters">
                <a href="home?category=All&query=${searchQuery}" class="filter-tab ${selectedCategory == 'All' ? 'active' : ''}">All</a>
                <c:forEach var="cat" items="${categories}">
                    <a href="home?category=${cat.name}&query=${searchQuery}" class="filter-tab ${selectedCategory == cat.name ? 'active' : ''}">${cat.name}</a>
                </c:forEach>
            </div>
        </div>

        <!-- Blogs Grid -->
        <c:choose>
            <c:when test="${not empty blogs}">
                <div class="blogs-grid">
                    <c:forEach var="blog" items="${blogs}">
                        <article class="blog-card glass-panel">
                            <div class="card-image-wrapper">
                                <img src="${blog.coverImage}" alt="${blog.title}" class="card-img">
                                <span class="badge">${blog.category}</span>
                            </div>
                            <div class="card-body">
                                <h3 class="card-title">${blog.title}</h3>
                                <p class="card-desc">${blog.snippet}</p>
                                <div class="card-footer">
                                    <div class="author-info">
                                        <div class="avatar">${fn:substring(blog.author, 0, 1)}</div>
                                        <div>
                                            <p style="font-weight: 600; font-size: 0.85rem;">${blog.author}</p>
                                            <p style="font-size: 0.72rem; color: var(--text-muted);">${blog.date}</p>
                                        </div>
                                    </div>
                                    <div style="display: flex; flex-direction: column; align-items: flex-end; gap: 4px;">
                                        <span style="font-size: 0.75rem; color: var(--text-muted); font-weight: 500;">${blog.readTime}</span>
                                        <a href="blog?id=${blog.id}" class="btn btn-secondary" style="padding: 0.3rem 0.75rem; font-size: 0.8rem; border-radius: var(--radius-sm);">Read</a>
                                    </div>
                                </div>
                            </div>
                        </article>
                    </c:forEach>
                </div>
            </c:when>
            <c:otherwise>
                <div class="glass-panel" style="padding: 5rem; text-align: center; color: var(--text-secondary); margin-bottom: 4rem;">
                    <svg width="48" height="48" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round" style="margin: 0 auto 1.5rem auto; color: var(--text-muted);">
                        <circle cx="12" cy="12" r="10"></circle>
                        <line x1="8" y1="12" x2="16" y2="12"></line>
                    </svg>
                    <h3>No articles found</h3>
                    <p>We couldn't find any articles matching your search criteria.</p>
                </div>
            </c:otherwise>
        </c:choose>
    </section>

    <!-- Footer -->
    <footer class="footer">
        <div class="container footer-content" style="display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap; gap: 2rem;">
            <p>&copy; 2026 Blogify Premium. Built with passion & Java MVC.</p>
            <div style="display: flex; gap: 1.5rem;">
                <a href="${pageContext.request.contextPath}/home" style="color: var(--text-muted); text-decoration: none;">Feed</a>
                <a href="${pageContext.request.contextPath}/dashboard" style="color: var(--text-muted); text-decoration: none;">Dashboard</a>
            </div>
        </div>
    </footer>

    <script src="${pageContext.request.contextPath}/assets/js/main.js"></script>
</body>
</html>
