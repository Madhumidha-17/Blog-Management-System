<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Blogify | Editor</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
    <style>
        .editor-form-grid {
            display: grid;
            grid-template-columns: 1.8fr 1fr;
            gap: 2rem;
        }
        @media (max-width: 900px) {
            .editor-form-grid {
                grid-template-columns: 1fr;
            }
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
            </ul>
        </div>
    </header>

    <main class="container editor-wrapper animate-fade-in" style="margin-top: 2rem; margin-bottom: 4rem;">
        <div class="editor-layout glass-panel">
            <h2 style="margin-bottom: 2rem; border-bottom: 1px solid var(--border-color); padding-bottom: 1rem;">
                <c:choose>
                    <c:when test="${not empty blog}">Edit Article</c:when>
                    <c:otherwise>Create New Article</c:otherwise>
                </c:choose>
            </h2>

            <form action="dashboard?action=savePost" method="post">
                <c:if test="${not empty blog}">
                    <input type="hidden" name="id" value="${blog.id}">
                </c:if>
                
                <div class="editor-form-grid">
                    <div style="display: flex; flex-direction: column; gap: 1.25rem;">
                        <div class="form-group">
                            <label htmlFor="title">Article Title</label>
                            <input type="text" id="title" name="title" placeholder="Enter a catchy title..." value="${blog.title}" required class="editor-title-input" style="width: 100%;">
                        </div>

                        <div class="form-group">
                            <label htmlFor="snippet">Brief Snippet</label>
                            <input type="text" id="snippet" name="snippet" placeholder="A short description shown in the feed grid..." value="${blog.snippet}" maxlength="150" required>
                        </div>

                        <div class="form-group">
                            <label htmlFor="content">Content</label>
                            <textarea id="content" name="content" rows="16" placeholder="Write your story here..." required style="resize: vertical;">${blog.content}</textarea>
                            <div style="font-size: 0.75rem; color: var(--text-muted); margin-top: 0.5rem;">
                                <strong>Formatting Helper:</strong> Use <code>### Heading</code> for headers, <code>- List Item</code> for lists, and <code>```</code> wraps for code blocks.
                            </div>
                        </div>
                    </div>

                    <div style="display: flex; flex-direction: column; gap: 1.25rem; border-left: 1px solid var(--border-color); padding-left: 2rem;" class="editor-side-panel">
                        <div class="form-group">
                            <label htmlFor="category">Category</label>
                            <select id="category" name="category">
                                <c:forEach var="cat" items="${categories}">
                                    <option value="${cat.name}" ${blog.category == cat.name ? 'selected' : ''}>${cat.name}</option>
                                </c:forEach>
                            </select>
                        </div>

                        <div class="form-group">
                            <label htmlFor="status">Publish Status</label>
                            <select id="status" name="status">
                                <option value="Published" ${blog.status == 'Published' ? 'selected' : ''}>Published (Public)</option>
                                <option value="Draft" ${blog.status == 'Draft' ? 'selected' : ''}>Draft (Private)</option>
                            </select>
                        </div>

                        <div class="form-group">
                            <label htmlFor="scheduledDate">Schedule Publish (Optional)</label>
                            <input type="date" id="scheduledDate" name="scheduledDate" value="${blog.scheduledDate}">
                        </div>

                        <div class="form-group">
                            <label htmlFor="coverImage">Cover Image URL</label>
                            <input type="url" id="coverImage" name="coverImage" placeholder="https://unsplash.com/..." value="${blog.coverImage}">
                            <div style="font-size: 0.75rem; color: var(--text-muted); margin-top: 0.5rem; line-height: 1.4;">
                                Enter any image URL or leave blank to use the default abstract cover graphic.
                            </div>
                        </div>

                        <!-- Image presets pickers -->
                        <div class="form-group">
                            <label>Preset Background Banners</label>
                            <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 8px; margin-top: 8px;">
                                <button type="button" class="btn btn-secondary" onclick="document.getElementById('coverImage').value='https://images.unsplash.com/photo-1618005182384-a83a8bd57fbe?w=800&auto=format&fit=crop&q=80'" style="padding: 0.5rem; font-size: 0.72rem; justify-content: center;">Abstract Art</button>
                                <button type="button" class="btn btn-secondary" onclick="document.getElementById('coverImage').value='https://images.unsplash.com/photo-1555066931-4365d14bab8c?w=800&auto=format&fit=crop&q=80'" style="padding: 0.5rem; font-size: 0.72rem; justify-content: center;">Coding Block</button>
                                <button type="button" class="btn btn-secondary" onclick="document.getElementById('coverImage').value='https://images.unsplash.com/photo-1455390582262-044cdead277a?w=800&auto=format&fit=crop&q=80'" style="padding: 0.5rem; font-size: 0.72rem; justify-content: center;">Workspace Pen</button>
                                <button type="button" class="btn btn-secondary" onclick="document.getElementById('coverImage').value='https://images.unsplash.com/photo-1460925895917-afdab827c52f?w=800&auto=format&fit=crop&q=80'" style="padding: 0.5rem; font-size: 0.72rem; justify-content: center;">Marketing Graph</button>
                            </div>
                        </div>
                    </div>
                </div>

                <div style="display: flex; gap: 12px; justify-content: flex-end; border-top: 1px solid var(--border-color); padding-top: 1.5rem; margin-top: 2rem;">
                    <a href="dashboard" class="btn btn-secondary">Cancel</a>
                    <button type="submit" class="btn btn-primary">Save Article</button>
                </div>
            </form>
        </div>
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

    <script src="${pageContext.request.contextPath}/assets/js/main.js"></script>
</body>
</html>
