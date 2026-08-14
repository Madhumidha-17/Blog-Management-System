<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Blogify | ${blog.title}</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
    <style>
        .post-container {
            max-width: 780px;
            margin: 2rem auto 4rem auto;
        }
        .post-body p {
            margin-bottom: 1.5rem;
            font-size: 1.125rem;
            line-height: 1.8;
            color: var(--text-secondary);
        }
        .post-body h3 {
            font-size: 1.5rem;
            margin-top: 2.5rem;
            margin-bottom: 1rem;
        }
        .post-body ul {
            margin-bottom: 1.5rem;
            padding-left: 2rem;
        }
        .post-body li {
            margin-bottom: 0.5rem;
            font-size: 1.1rem;
            color: var(--text-secondary);
        }
        .post-body pre {
            background-color: var(--bg-tertiary);
            padding: 1rem 1.5rem;
            border-radius: var(--radius-md);
            overflow-x: auto;
            border: 1px solid var(--border-color);
            margin: 1.5rem 0;
            font-family: monospace;
            font-size: 0.95rem;
        }
        .reply-button {
            background: transparent;
            border: 0;
            color: var(--color-primary);
            font-weight: 600;
            cursor: pointer;
            font-size: 0.82rem;
            padding: 0;
        }
        .comment-reply {
            margin-left: 3rem;
            border-left: 2px solid var(--border-color);
            padding-left: 1.5rem;
            margin-top: 1rem;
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

    <main class="container post-container animate-fade-in">
        <a href="home" class="btn btn-secondary" style="margin-bottom: 2rem; padding: 0.5rem 1rem;">
            &larr; Back to Feed
        </a>

        <article>
            <span class="badge" style="margin-bottom: 1rem;">${blog.category}</span>
            <h1 class="hero-title" style="text-align: left; font-size: clamp(2rem, 4vw, 3rem); line-height: 1.2; margin-bottom: 1.5rem;">
                ${blog.title}
            </h1>

            <div style="display: flex; justify-content: space-between; align-items: center; border-bottom: 1px solid var(--border-color); padding-bottom: 1.5rem; margin-bottom: 2.5rem;">
                <div class="author-info">
                    <div class="avatar">${fn:substring(blog.author, 0, 1)}</div>
                    <div>
                        <p style="font-weight: 600;">${blog.author}</p>
                        <p style="font-size: 0.78rem; color: var(--text-muted);">${blog.date} &bull; ${blog.readTime}</p>
                    </div>
                </div>
                
                <div style="display: flex; gap: 0.75rem;">
                    <button class="btn btn-secondary" onclick="likePost(${blog.id})" style="padding: 0.5rem 1rem;">
                        <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <path d="M14 9V5a3 3 0 0 0-3-3l-4 9v11h11.28a2 2 0 0 0 2-1.7l1.38-9a2 2 0 0 0-2-2.3zM7 22H4a2 2 0 0 1-2-2v-7a2 2 0 0 1 2-2h3"></path>
                        </svg>
                        Like (<span id="like-count-${blog.id}">${blog.likes}</span>)
                    </button>
                    <button class="btn btn-secondary" onclick="navigator.clipboard.writeText(window.location.href); alert('Link copied to clipboard!');" style="padding: 0.5rem 1rem;">
                        <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <path d="M4 12v8a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2v-8"></path>
                            <polyline points="16 6 12 2 8 6"></polyline>
                            <line x1="12" y1="2" x2="12" y2="15"></line>
                        </svg>
                        Share
                    </button>
                </div>
            </div>

            <c:if test="${not empty blog.coverImage}">
                <div style="border-radius: var(--radius-lg); overflow: hidden; height: 380px; width: 100%; margin-bottom: 3rem; box-shadow: var(--shadow-md);">
                    <img src="${blog.coverImage}" alt="${blog.title}" style="width: 100%; height: 100%; object-fit: cover;">
                </div>
            </c:if>

            <div class="post-body">
                <%-- Simple JSP code to render Markdown paragraphs and headers --%>
                <%
                    com.blog.model.Blog currentBlog = (com.blog.model.Blog) request.getAttribute("blog");
                    String rawContent = currentBlog.getContent();
                    if (rawContent != null) {
                        String[] paragraphs = rawContent.split("\n\n");
                        for (String p : paragraphs) {
                            p = p.trim();
                            if (p.startsWith("### ")) {
                                out.println("<h3>" + p.substring(4) + "</h3>");
                            } else if (p.startsWith("#### ")) {
                                out.println("<h4>" + p.substring(5) + "</h4>");
                            } else if (p.startsWith("- ") || p.contains("\n- ")) {
                                out.println("<ul>");
                                String[] items = p.split("\n");
                                for (String item : items) {
                                    if (item.trim().startsWith("- ")) {
                                        out.println("<li>" + item.trim().substring(2) + "</li>");
                                    }
                                }
                                out.println("</ul>");
                            } else if (p.startsWith("```")) {
                                String[] lines = p.split("\n");
                                out.println("<pre><code>");
                                for (int i = 1; i < lines.length - 1; i++) {
                                    out.println(lines[i].replace("<", "&lt;").replace(">", "&gt;"));
                                }
                                out.println("</code></pre>");
                            } else {
                                out.println("<p>" + p + "</p>");
                            }
                        }
                    }
                %>
            </div>
        </article>

        <hr style="border: 0; height: 1px; background-color: var(--border-color); margin: 3rem 0;" />

        <!-- Comments Section -->
        <section id="comments" class="comments-panel">
            <h3 style="margin-bottom: 2rem;">Comments (${fn:length(comments)})</h3>
            
            <form action="blog?action=addComment" method="post" class="comment-form glass-panel" style="padding: 1.5rem; margin-bottom: 3rem;">
                <input type="hidden" name="blogId" value="${blog.id}">
                <input type="hidden" name="parentId" value="0">
                <h4 style="margin-bottom: 1rem;">Join the discussion</h4>
                <div class="form-group">
                    <input type="text" name="author" placeholder="Your Name" value="${sessionScope.user.username}" required>
                </div>
                <div class="form-group">
                    <textarea name="content" rows="4" placeholder="Share your thoughts on this article..." required></textarea>
                </div>
                <button type="submit" class="btn btn-primary">Post Comment</button>
            </form>

            <div class="comments-list">
                <!-- Group top-level comments -->
                <c:forEach var="comment" items="${comments}">
                    <c:if test="${comment.parentId == 0}">
                        <div class="comment-card glass-panel" style="padding: 1.25rem 1.5rem; margin-bottom: 1.5rem;">
                            <div class="comment-header">
                                <span style="font-weight: 600; font-size: 0.95rem;">${comment.author}</span>
                                <span style="color: var(--text-muted); font-size: 0.8rem;">${comment.date}</span>
                            </div>
                            <p style="font-size: 0.95rem; color: var(--text-secondary); margin-bottom: 0.75rem;">${comment.content}</p>
                            
                            <div style="display: flex; gap: 1.5rem; align-items: center;">
                                <button onclick="likeComment(${comment.id})" style="background: transparent; border: 0; color: var(--text-muted); font-size: 0.82rem; cursor: pointer; display: flex; align-items: center; gap: 4px; padding: 0;">
                                    <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                        <path d="M14 9V5a3 3 0 0 0-3-3l-4 9v11h11.28a2 2 0 0 0 2-1.7l1.38-9a2 2 0 0 0-2-2.3zM7 22H4a2 2 0 0 1-2-2v-7a2 2 0 0 1 2-2h3"></path>
                                    </svg>
                                    Like (<span id="comment-likes-${comment.id}">${comment.likes}</span>)
                                </button>
                                <button class="reply-button" onclick="toggleReplyBox(${comment.id})">Reply</button>
                            </div>

                            <!-- Nested Reply Box Form -->
                            <div id="reply-box-${comment.id}" class="comment-reply-box" style="display: none; margin-top: 1rem; padding-top: 1rem; border-top: 1px solid var(--border-color);">
                                <form action="blog?action=addComment" method="post" style="display: flex; flex-direction: column; gap: 8px;">
                                    <input type="hidden" name="blogId" value="${blog.id}">
                                    <input type="hidden" name="parentId" value="${comment.id}">
                                    <input type="text" name="author" placeholder="Your Name" value="${sessionScope.user.username}" style="padding: 0.5rem 0.75rem;" required>
                                    <textarea name="content" rows="2" placeholder="Write a reply..." style="padding: 0.5rem 0.75rem;" required></textarea>
                                    <div style="display: flex; gap: 8px; justify-content: flex-end;">
                                        <button type="button" class="btn btn-secondary" onclick="toggleReplyBox(${comment.id})" style="padding: 0.4rem 0.8rem; font-size: 0.8rem;">Cancel</button>
                                        <button type="submit" class="btn btn-primary" style="padding: 0.4rem 0.8rem; font-size: 0.8rem;">Reply</button>
                                    </div>
                                </form>
                            </div>

                            <!-- Child Replies list -->
                            <c:forEach var="reply" items="${comments}">
                                <c:if test="${reply.parentId == comment.id}">
                                    <div class="comment-reply">
                                        <div class="comment-header">
                                            <span style="font-weight: 600; font-size: 0.9rem;">${reply.author}</span>
                                            <span style="color: var(--text-muted); font-size: 0.75rem;">${reply.date}</span>
                                        </div>
                                        <p style="font-size: 0.9rem; color: var(--text-secondary); margin-bottom: 0.5rem;">${reply.content}</p>
                                        <button onclick="likeComment(${reply.id})" style="background: transparent; border: 0; color: var(--text-muted); font-size: 0.78rem; cursor: pointer; display: flex; align-items: center; gap: 4px; padding: 0;">
                                            <svg width="12" height="12" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                                <path d="M14 9V5a3 3 0 0 0-3-3l-4 9v11h11.28a2 2 0 0 0 2-1.7l1.38-9a2 2 0 0 0-2-2.3zM7 22H4a2 2 0 0 1-2-2v-7a2 2 0 0 1 2-2h3"></path>
                                            </svg>
                                            Like (<span id="comment-likes-${reply.id}">${reply.likes}</span>)
                                        </button>
                                    </div>
                                </c:if>
                            </c:forEach>
                        </div>
                    </c:if>
                </c:forEach>

                <c:if test="${empty comments}">
                    <p style="text-align: center; color: var(--text-muted); padding: 2rem 0;">No comments yet. Be the first to share your thoughts!</p>
                </c:if>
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

    <script src="${pageContext.request.contextPath}/assets/js/main.js"></script>
</body>
</html>
