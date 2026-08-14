package com.blog.controller;

import com.blog.dao.BlogDAO;
import com.blog.dao.CommentDAO;
import com.blog.model.Blog;
import com.blog.model.Comment;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.time.LocalDate;
import java.util.List;

@WebServlet(name = "BlogServlet", urlPatterns = {"/blog", "/blog/*"})
public class BlogServlet extends HttpServlet {
    private final BlogDAO blogDAO = new BlogDAO();
    private final CommentDAO commentDAO = new CommentDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        
        if ("like".equalsIgnoreCase(action)) {
            handleLike(request, response);
            return;
        } else if ("likeComment".equalsIgnoreCase(action)) {
            handleLikeComment(request, response);
            return;
        }

        // Default: view blog detail
        String idStr = request.getParameter("id");
        String slug = request.getParameter("slug");
        Blog blog = null;

        if (idStr != null) {
            try {
                int id = Integer.parseInt(idStr);
                blog = blogDAO.getBlogById(id);
            } catch (NumberFormatException ignored) {}
        } else if (slug != null) {
            blog = blogDAO.getBlogBySlug(slug);
        }

        if (blog == null) {
            response.sendError(HttpServletResponse.SC_NOT_FOUND, "Blog Post Not Found");
            return;
        }

        // Increment Views
        blogDAO.incrementViews(blog.getId());
        // Reload with incremented views
        blog.setViews(blog.getViews() + 1);

        List<Comment> comments = commentDAO.getCommentsByBlogId(blog.getId());
        List<Blog> related = blogDAO.searchBlogs(null, blog.getCategory(), null, null, "popular");
        // Remove current blog from related list
        final Blog finalBlog = blog;
        related.removeIf(b -> b.getId() == finalBlog.getId());
        if (related.size() > 3) {
            related = related.subList(0, 3);
        }

        request.setAttribute("blog", blog);
        request.setAttribute("comments", comments);
        request.setAttribute("relatedBlogs", related);

        request.getRequestDispatcher("/blog-detail.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        if ("addComment".equalsIgnoreCase(action)) {
            handleAddComment(request, response);
        } else if ("delete".equalsIgnoreCase(action)) {
            handleDeleteBlog(request, response);
        }
    }

    private void handleLike(HttpServletRequest request, HttpServletResponse response) 
            throws IOException {
        String idStr = request.getParameter("id");
        if (idStr != null) {
            try {
                int id = Integer.parseInt(idStr);
                blogDAO.incrementLikes(id);
                response.getWriter().write("success");
                return;
            } catch (Exception ignored) {}
        }
        response.sendError(HttpServletResponse.SC_BAD_REQUEST);
    }

    private void handleLikeComment(HttpServletRequest request, HttpServletResponse response) 
            throws IOException {
        String idStr = request.getParameter("id");
        if (idStr != null) {
            try {
                int id = Integer.parseInt(idStr);
                commentDAO.likeComment(id);
                response.getWriter().write("success");
                return;
            } catch (Exception ignored) {}
        }
        response.sendError(HttpServletResponse.SC_BAD_REQUEST);
    }

    private void handleAddComment(HttpServletRequest request, HttpServletResponse response) 
            throws IOException {
        String idStr = request.getParameter("blogId");
        String author = request.getParameter("author");
        String content = request.getParameter("content");
        String parentIdStr = request.getParameter("parentId");

        if (idStr != null && author != null && content != null && !author.trim().isEmpty() && !content.trim().isEmpty()) {
            try {
                int blogId = Integer.parseInt(idStr);
                int parentId = parentIdStr != null ? Integer.parseInt(parentIdStr) : 0;
                
                Comment comment = new Comment();
                comment.setBlogId(blogId);
                comment.setAuthor(author);
                comment.setContent(content);
                comment.setDate(LocalDate.now().toString());
                comment.setLikes(0);
                comment.setParentId(parentId);
                
                if (commentDAO.addComment(comment)) {
                    response.sendRedirect(request.getContextPath() + "/blog?id=" + blogId + "#comments");
                    return;
                }
            } catch (Exception e) {
                System.err.println("Add comment exception: " + e.getMessage());
            }
        }
        response.sendRedirect(request.getContextPath() + "/home");
    }

    private void handleDeleteBlog(HttpServletRequest request, HttpServletResponse response) 
            throws IOException {
        String idStr = request.getParameter("id");
        if (idStr != null) {
            try {
                int id = Integer.parseInt(idStr);
                blogDAO.deleteBlog(id);
                response.sendRedirect(request.getContextPath() + "/dashboard?msg=deleted");
                return;
            } catch (Exception ignored) {}
        }
        response.sendRedirect(request.getContextPath() + "/dashboard");
    }
}
