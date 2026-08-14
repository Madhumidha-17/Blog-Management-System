<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Blogify | Admin Panel</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
    <style>
        .admin-theme {
            --bg-primary: #0F172A;
            --bg-secondary: #1E293B;
            --bg-tertiary: #334155;
            --text-primary: #F8FAFC;
            --text-secondary: #CBD5E1;
            --text-muted: #64748B;
            --border-color: rgba(255, 255, 255, 0.08);
            --glass-bg: rgba(30, 41, 59, 0.7);
            --glass-border: rgba(255, 255, 255, 0.05);
        }
        body.admin-body {
            background-color: var(--bg-primary);
            color: var(--text-primary);
        }
        .chart-row {
            display: grid;
            grid-template-columns: 1.5fr 1fr;
            gap: 1.5rem;
            margin-bottom: 3rem;
        }
        .chart-card {
            padding: 1.5rem;
        }
        /* Pure CSS Bar Graph */
        .bar-chart {
            display: flex;
            align-items: flex-end;
            justify-content: space-around;
            height: 180px;
            padding-top: 2rem;
            border-bottom: 2px solid var(--border-color);
        }
        .bar-item {
            display: flex;
            flex-direction: column;
            align-items: center;
            width: 40px;
        }
        .bar-fill {
            width: 100%;
            background: linear-gradient(to top, var(--color-primary), var(--color-secondary));
            border-radius: var(--radius-sm) var(--radius-sm) 0 0;
            transition: height 0.5s ease-in-out;
            position: relative;
        }
        .bar-label {
            font-size: 0.75rem;
            margin-top: 0.5rem;
            color: var(--text-secondary);
        }
        .bar-val {
            position: absolute;
            top: -1.5rem;
            font-size: 0.72rem;
            font-weight: bold;
            color: var(--text-primary);
            width: 100%;
            text-align: center;
        }
        /* Category distribution display */
        .dist-item {
            margin-bottom: 1rem;
        }
        .dist-label-row {
            display: flex;
            justify-content: space-between;
            font-size: 0.85rem;
            margin-bottom: 0.25rem;
        }
        .dist-bar-track {
            height: 8px;
            background-color: var(--bg-tertiary);
            border-radius: var(--radius-full);
            overflow: hidden;
        }
        .dist-bar-fill {
            height: 100%;
            background: var(--color-primary);
            border-radius: var(--radius-full);
        }
    </style>
</head>
<body class="admin-theme admin-body">
    <!-- Sticky Navbar -->
    <header class="navbar" style="border-bottom: 1px solid var(--border-color);">
        <div class="container nav-container">
            <a href="${pageContext.request.contextPath}/home" class="brand">
                <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="3" stroke-linecap="round" stroke-linejoin="round" style="margin-right: 8px;">
                    <polygon points="12 2 2 7 12 12 22 7 12 2"></polygon>
                    <polyline points="2 17 12 22 22 17"></polyline>
                    <polyline points="2 12 12 17 22 12"></polyline>
                </svg>
                Blogify <span style="font-size: 0.8rem; font-weight: 500; color: var(--color-primary); background: rgba(99,102,241,0.1); padding: 2px 6px; border-radius: 4px; margin-left: 8px;">ADMIN</span>
            </a>
            <ul class="nav-links">
                <li><a href="${pageContext.request.contextPath}/home" style="color: var(--text-primary);">Feed</a></li>
                <li><a href="${pageContext.request.contextPath}/dashboard" class="active">Admin Panel</a></li>
                <li><a href="${pageContext.request.contextPath}/logout" class="btn btn-secondary" style="padding: 0.4rem 1rem;">Logout</a></li>
            </ul>
        </div>
    </header>

    <main class="container dashboard-grid animate-fade-in">
        <!-- Sidebar profile panel -->
        <aside>
            <div class="profile-card glass-panel" style="padding: 1.5rem;">
                <div class="profile-avatar">M</div>
                <h3>${user.username}</h3>
                <span class="badge" style="font-size: 0.7rem; margin-top: 0.25rem;">Administrator</span>
                
                <ul class="sidebar-menu" style="margin-top: 2rem; border-top: 1px solid var(--border-color); padding-top: 1.5rem; text-align: left;">
                    <li class="sidebar-menu-item active">Dashboard</li>
                    <li class="sidebar-menu-item" onclick="document.getElementById('category-box').scrollIntoView({behavior: 'smooth'})">Categories</li>
                    <li class="sidebar-menu-item" onclick="document.getElementById('posts-box').scrollIntoView({behavior: 'smooth'})">Articles</li>
                </ul>
            </div>

            <!-- Categories Administration Panel -->
            <div id="category-box" class="glass-panel" style="padding: 1.5rem; margin-top: 1.5rem;">
                <h4 style="margin-bottom: 1rem;">Add Category</h4>
                <form action="category?action=add" method="post" style="display: flex; flex-direction: column; gap: 8px;">
                    <input type="text" name="name" placeholder="Category Name" required style="padding: 0.5rem 0.75rem;">
                    <input type="text" name="icon" placeholder="Icon Class (e.g. code)" style="padding: 0.5rem 0.75rem;">
                    <input type="url" name="image" placeholder="Cover Image URL" style="padding: 0.5rem 0.75rem;">
                    <button type="submit" class="btn btn-primary" style="width: 100%; justify-content: center; padding: 0.5rem;">Create Category</button>
                </form>

                <h4 style="margin-top: 2rem; margin-bottom: 1rem;">Current Categories</h4>
                <div style="display: flex; flex-direction: column; gap: 8px;">
                    <c:forEach var="cat" items="${categories}">
                        <div style="display: flex; justify-content: space-between; align-items: center; padding: 0.5rem 0.75rem; border: 1px solid var(--border-color); border-radius: var(--radius-sm); background-color: var(--bg-secondary);">
                            <span style="font-size: 0.9rem; font-weight: 500;">${cat.name}</span>
                            <form action="category?action=delete&id=${cat.id}" method="post" onsubmit="return confirm('Delete this category?');" style="margin: 0;">
                                <button type="submit" style="background: transparent; border: 0; color: var(--color-danger); cursor: pointer; font-weight: 600; font-size: 0.8rem;">Remove</button>
                            </form>
                        </div>
                    </c:forEach>
                </div>
            </div>
        </aside>

        <!-- Main workspace dashboard content -->
        <section>
            <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 2rem;">
                <div>
                    <h2>Admin Overview</h2>
                    <p style="color: var(--text-secondary);">Manage global articles, configure tags, and track platform metrics.</p>
                </div>
                <a href="dashboard?action=new" class="btn btn-primary">
                    Write Article
                </a>
            </div>

            <!-- Stats Boxes -->
            <div class="metrics-row">
                <div class="metric-box glass-panel">
                    <span class="metric-value">${fn:length(userBlogs)}</span>
                    <span class="metric-label">Total Blogs</span>
                </div>
                <div class="metric-box glass-panel">
                    <%
                        List<com.blog.model.Blog> list = (List<com.blog.model.Blog>) request.getAttribute("userBlogs");
                        int sumViews = 0;
                        int published = 0;
                        int drafts = 0;
                        if (list != null) {
                            for (com.blog.model.Blog b : list) {
                                sumViews += b.getViews();
                                if ("Draft".equalsIgnoreCase(b.getStatus())) drafts++;
                                else published++;
                            }
                        }
                        request.setAttribute("sumViews", sumViews);
                        request.setAttribute("publishedCount", published);
                        request.setAttribute("draftsCount", drafts);
                    %>
                    <span class="metric-value">${sumViews}</span>
                    <span class="metric-label">Global Views</span>
                </div>
                <div class="metric-box glass-panel">
                    <span class="metric-value">${publishedCount}</span>
                    <span class="metric-label">Published</span>
                </div>
                <div class="metric-box glass-panel">
                    <span class="metric-value">${draftsCount}</span>
                    <span class="metric-label">Drafts</span>
                </div>
            </div>

            <!-- Charts Graphical Panels -->
            <div class="chart-row">
                <div class="chart-card glass-panel">
                    <h4 style="margin-bottom: 1rem;">Monthly Activity (Static Graph)</h4>
                    <div class="bar-chart">
                        <div class="bar-item">
                            <div class="bar-fill" style="height: 35%;">
                                <span class="bar-val">12</span>
                            </div>
                            <span class="bar-label">May</span>
                        </div>
                        <div class="bar-item">
                            <div class="bar-fill" style="height: 55%;">
                                <span class="bar-val">22</span>
                            </div>
                            <span class="bar-label">Jun</span>
                        </div>
                        <div class="bar-item">
                            <div class="bar-fill" style="height: 70%;">
                                <span class="bar-val">34</span>
                            </div>
                            <span class="bar-label">Jul</span>
                        </div>
                        <div class="bar-item">
                            <div class="bar-fill" style="height: 90%;">
                                <span class="bar-val">45</span>
                            </div>
                            <span class="bar-label">Aug</span>
                        </div>
                    </div>
                </div>

                <div class="chart-card glass-panel">
                    <h4 style="margin-bottom: 1.5rem;">Category Shares</h4>
                    
                    <%-- Display shares manually for main categories --%>
                    <div class="dist-item">
                        <div class="dist-label-row">
                            <span>Design</span>
                            <span>45%</span>
                        </div>
                        <div class="dist-bar-track">
                            <div class="dist-bar-fill" style="width: 45%; background: var(--color-primary);"></div>
                        </div>
                    </div>
                    
                    <div class="dist-item">
                        <div class="dist-label-row">
                            <span>Development</span>
                            <span>35%</span>
                        </div>
                        <div class="dist-bar-track">
                            <div class="dist-bar-fill" style="width: 35%; background: var(--color-secondary);"></div>
                        </div>
                    </div>

                    <div class="dist-item">
                        <div class="dist-label-row">
                            <span>General</span>
                            <span>20%</span>
                        </div>
                        <div class="dist-bar-track">
                            <div class="dist-bar-fill" style="width: 20%; background: var(--color-success);"></div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Global Articles Admin table -->
            <div id="posts-box" class="table-panel glass-panel">
                <h4 style="margin-bottom: 1.5rem;">Global Articles Management</h4>
                
                <c:choose>
                    <c:when test="${not empty userBlogs}">
                        <div style="overflow-x: auto;">
                            <table class="custom-table">
                                <thead>
                                    <tr>
                                        <th>Title</th>
                                        <th>Author</th>
                                        <th>Category</th>
                                        <th>Status</th>
                                        <th>Views</th>
                                        <th style="text-align: right;">Actions</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="blog" items="${userBlogs}">
                                        <tr>
                                            <td>
                                                <a href="blog?id=${blog.id}" style="color: var(--text-primary); font-weight: 600; text-decoration: none;">${blog.title}</a>
                                            </td>
                                            <td><span style="font-size: 0.85rem; font-weight: 500;">${blog.author}</span></td>
                                            <td><span style="font-weight: 500;">${blog.category}</span></td>
                                            <td>
                                                <span class="status-badge ${blog.status == 'Draft' ? 'draft' : 'published'}">
                                                    ${blog.status}
                                                </span>
                                            </td>
                                            <td>${blog.views}</td>
                                            <td style="text-align: right;">
                                                <div style="display: flex; gap: 8px; justify-content: flex-end;">
                                                    <a href="dashboard?action=edit&id=${blog.id}" class="btn btn-secondary" style="padding: 0.35rem 0.75rem; font-size: 0.8rem; border-radius: var(--radius-sm);">Edit</a>
                                                    <form action="blog?action=delete&id=${blog.id}" method="post" onsubmit="return confirm('Are you sure you want to delete this post?');" style="display: inline;">
                                                        <button type="submit" class="btn btn-danger" style="padding: 0.35rem 0.75rem; font-size: 0.8rem; border-radius: var(--radius-sm);">Delete</button>
                                                    </form>
                                                </div>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <p style="text-align: center; color: var(--text-muted); padding: 3rem 0;">No blog articles found. Start publishing!</p>
                    </c:otherwise>
                </c:choose>
            </div>
        </section>
    </main>

    <!-- Footer -->
    <footer class="footer" style="border-top: 1px solid var(--border-color);">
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
