<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Blogify | Dashboard</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
    <style>
        .profile-card {
            padding: 1.5rem;
            text-align: center;
        }
        .profile-avatar {
            width: 100px;
            height: 100px;
            border-radius: 50%;
            margin: 0 auto 1rem auto;
            background: linear-gradient(135deg, var(--color-primary), var(--color-secondary));
            color: white;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 2.5rem;
            font-weight: 700;
        }
        .profile-stat-box {
            display: flex;
            justify-content: space-around;
            margin: 1.5rem 0;
            padding: 1rem 0;
            border-top: 1px solid var(--border-color);
            border-bottom: 1px solid var(--border-color);
        }
        .profile-stat-num {
            font-size: 1.25rem;
            font-weight: bold;
            display: block;
        }
        .profile-stat-label {
            font-size: 0.78rem;
            color: var(--text-muted);
        }
        .edit-profile-form {
            display: none;
            margin-top: 2rem;
            padding: 1.5rem;
            border-top: 1px solid var(--border-color);
        }
    </style>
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
                <li><a href="${pageContext.request.contextPath}/home">Feed</a></li>
                <li><a href="${pageContext.request.contextPath}/dashboard" class="active">Dashboard</a></li>
                <li><a href="${pageContext.request.contextPath}/logout" class="btn btn-secondary" style="padding: 0.4rem 1rem;">Logout</a></li>
                <li>
                    <button id="theme-toggle-btn" class="theme-toggle btn-secondary" style="padding: 0.4rem;"></button>
                </li>
            </ul>
        </div>
    </header>

    <main class="container dashboard-grid animate-fade-in">
        <!-- Sidebar profile panel -->
        <aside>
            <div class="profile-card glass-panel">
                <div class="profile-avatar">
                    <c:choose>
                        <c:when test="${not empty user.profilePic}">
                            <img src="${user.profilePic}" alt="${user.username}" style="width: 100%; height: 100%; object-fit: cover; border-radius: 50%;">
                        </c:when>
                        <c:otherwise>
                            ${fn:substring(user.username, 0, 1)}
                        </c:otherwise>
                    </c:choose>
                </div>
                <h3>${user.username}</h3>
                <span class="badge" style="font-size: 0.7rem; margin-top: 0.25rem;">${user.role}</span>
                <p style="margin-top: 1rem; font-size: 0.88rem; color: var(--text-secondary); line-height: 1.5;">${user.bio}</p>
                
                <div class="profile-stat-box">
                    <div>
                        <span class="profile-stat-num">${user.followers}</span>
                        <span class="profile-stat-label">Followers</span>
                    </div>
                    <div>
                        <span class="profile-stat-num">${user.following}</span>
                        <span class="profile-stat-label">Following</span>
                    </div>
                </div>

                <div style="display: flex; justify-content: center; gap: 1rem; margin-bottom: 1.5rem;">
                    <c:if test="${not empty user.githubUrl}">
                        <a href="${user.githubUrl}" target="_blank" style="color: var(--text-secondary);">GitHub</a>
                    </c:if>
                    <c:if test="${not empty user.twitterUrl}">
                        <a href="${user.twitterUrl}" target="_blank" style="color: var(--text-secondary);">Twitter</a>
                    </c:if>
                </div>

                <button class="btn btn-secondary" onclick="toggleEditProfile()" style="width: 100%; justify-content: center;">Edit Profile</button>
            </div>

            <!-- Profile Editor Subform -->
            <div id="edit-profile-box" class="edit-profile-form glass-panel">
                <h4 style="margin-bottom: 1rem;">Update Profile</h4>
                <form action="dashboard?action=updateProfile" method="post">
                    <div class="form-group">
                        <label htmlFor="edit-username">Display Name</label>
                        <input type="text" id="edit-username" name="username" value="${user.username}" required>
                    </div>
                    <div class="form-group">
                        <label htmlFor="edit-bio">Bio</label>
                        <textarea id="edit-bio" name="bio" rows="3">${user.bio}</textarea>
                    </div>
                    <div class="form-group">
                        <label htmlFor="edit-pic">Profile Picture URL</label>
                        <input type="url" id="edit-pic" name="profilePic" value="${user.profilePic}">
                    </div>
                    <div class="form-group">
                        <label htmlFor="edit-git">GitHub URL</label>
                        <input type="url" id="edit-git" name="githubUrl" value="${user.githubUrl}">
                    </div>
                    <div class="form-group">
                        <label htmlFor="edit-twit">Twitter URL</label>
                        <input type="url" id="edit-twit" name="twitterUrl" value="${user.twitterUrl}">
                    </div>
                    <div style="display: flex; gap: 8px; margin-top: 1.5rem;">
                        <button type="button" class="btn btn-secondary" onclick="toggleEditProfile()" style="flex: 1; justify-content: center;">Cancel</button>
                        <button type="submit" class="btn btn-primary" style="flex: 1; justify-content: center;">Save</button>
                    </div>
                </form>
            </div>
        </aside>

        <!-- Main workspace dashboard content -->
        <section>
            <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 2rem;">
                <div>
                    <h2>My Dashboard</h2>
                    <p style="color: var(--text-secondary);">Write articles, manage comments, and track metrics.</p>
                </div>
                <a href="dashboard?action=new" class="btn btn-primary">
                    <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <line x1="12" y1="5" x2="12" y2="19"></line>
                        <line x1="5" y1="12" x2="19" y2="12"></line>
                    </svg>
                    Write Article
                </a>
            </div>

            <!-- Stats Boxes -->
            <div class="metrics-row">
                <div class="metric-box glass-panel">
                    <span class="metric-value">${fn:length(userBlogs)}</span>
                    <span class="metric-label">Total Articles</span>
                </div>
                <div class="metric-box glass-panel">
                    <%
                        List<com.blog.model.Blog> list = (List<com.blog.model.Blog>) request.getAttribute("userBlogs");
                        int sumViews = 0;
                        if (list != null) {
                            for (com.blog.model.Blog b : list) sumViews += b.getViews();
                        }
                        request.setAttribute("sumViews", sumViews);
                    %>
                    <span class="metric-value">${sumViews}</span>
                    <span class="metric-label">Total Reads</span>
                </div>
                <div class="metric-box glass-panel">
                    <span class="metric-value">Active</span>
                    <span class="metric-label">Writing Status</span>
                </div>
            </div>

            <!-- Blogs List Panel Table -->
            <div class="table-panel glass-panel">
                <h4 style="margin-bottom: 1.5rem;">My Published & Draft Articles</h4>
                
                <c:choose>
                    <c:when test="${not empty userBlogs}">
                        <div style="overflow-x: auto;">
                            <table class="custom-table">
                                <thead>
                                    <tr>
                                        <th>Title</th>
                                        <th>Category</th>
                                        <th>Status</th>
                                        <th>Date</th>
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
                                            <td><span style="font-weight: 500;">${blog.category}</span></td>
                                            <td>
                                                <span class="status-badge ${blog.status == 'Draft' ? 'draft' : 'published'}">
                                                    ${blog.status}
                                                </span>
                                            </td>
                                            <td style="color: var(--text-muted); font-size: 0.85rem;">${blog.date}</td>
                                            <td>${blog.views}</td>
                                            <td style="text-align: right;">
                                                <div style="display: flex; gap: 8px; justify-content: flex-end;">
                                                    <a href="dashboard?action=edit&id=${blog.id}" class="btn btn-secondary" style="padding: 0.35rem 0.75rem; font-size: 0.8rem; border-radius: var(--radius-sm);" title="Edit">Edit</a>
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
                        <p style="text-align: center; color: var(--text-muted); padding: 3rem 0;">You haven't written any articles yet. Create one now!</p>
                    </c:otherwise>
                </c:choose>
            </div>
        </section>
    </main>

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

    <script>
        function toggleEditProfile() {
            const box = document.getElementById('edit-profile-box');
            if (box) {
                box.style.display = box.style.display === 'none' ? 'block' : 'none';
            }
        }
    </script>
    <script src="${pageContext.request.contextPath}/assets/js/main.js"></script>
</body>
</html>
