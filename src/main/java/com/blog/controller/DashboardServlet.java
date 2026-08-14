package com.blog.controller;

import com.blog.dao.BlogDAO;
import com.blog.dao.CategoryDAO;
import com.blog.dao.UserDAO;
import com.blog.model.Blog;
import com.blog.model.Category;
import com.blog.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.time.LocalDate;
import java.util.List;

@WebServlet(name = "DashboardServlet", urlPatterns = {"/dashboard"})
public class DashboardServlet extends HttpServlet {
    private final BlogDAO blogDAO = new BlogDAO();
    private final CategoryDAO categoryDAO = new CategoryDAO();
    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        User user = (User) session.getAttribute("user");
        String action = request.getParameter("action");

        if ("new".equalsIgnoreCase(action)) {
            List<Category> categories = categoryDAO.getAllCategories();
            request.setAttribute("categories", categories);
            request.getRequestDispatcher("/editor.jsp").forward(request, response);
            return;
        } else if ("edit".equalsIgnoreCase(action)) {
            String idStr = request.getParameter("id");
            if (idStr != null) {
                try {
                    int id = Integer.parseInt(idStr);
                    Blog blog = blogDAO.getBlogById(id);
                    // Check authorization: Admin can edit any, Users can only edit their own
                    if (blog != null && ("ADMIN".equals(user.getRole()) || blog.getAuthorId() == user.getId())) {
                        List<Category> categories = categoryDAO.getAllCategories();
                        request.setAttribute("blog", blog);
                        request.setAttribute("categories", categories);
                        request.getRequestDispatcher("/editor.jsp").forward(request, response);
                        return;
                    }
                } catch (NumberFormatException ignored) {}
            }
            response.sendRedirect(request.getContextPath() + "/dashboard");
            return;
        }

        // Default Dashboard View
        List<Blog> userBlogs;
        if ("ADMIN".equals(user.getRole())) {
            userBlogs = blogDAO.getAllBlogs(); // Admin manages all blogs
        } else {
            userBlogs = blogDAO.searchBlogs(null, null, user.getUsername(), null, "latest"); // User manages their own
        }

        List<Category> categories = categoryDAO.getAllCategories();

        request.setAttribute("userBlogs", userBlogs);
        request.setAttribute("categories", categories);
        
        if ("ADMIN".equals(user.getRole())) {
            request.getRequestDispatcher("/admin-dashboard.jsp").forward(request, response);
        } else {
            request.getRequestDispatcher("/dashboard.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        User user = (User) session.getAttribute("user");
        String action = request.getParameter("action");

        if ("savePost".equalsIgnoreCase(action)) {
            handleSavePost(request, response, user);
        } else if ("updateProfile".equalsIgnoreCase(action)) {
            handleUpdateProfile(request, response, session, user);
        }
    }

    private void handleSavePost(HttpServletRequest request, HttpServletResponse response, User user) 
            throws IOException {
        
        String idStr = request.getParameter("id");
        String title = request.getParameter("title");
        String snippet = request.getParameter("snippet");
        String content = request.getParameter("content");
        String category = request.getParameter("category");
        String coverImage = request.getParameter("coverImage");
        String status = request.getParameter("status");
        String scheduledDate = request.getParameter("scheduledDate");

        if (title == null || content == null || title.trim().isEmpty() || content.trim().isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/dashboard?action=new&error=fields");
            return;
        }

        if (idStr == null || idStr.trim().isEmpty()) {
            // Create New Post
            Blog blog = new Blog();
            blog.setTitle(title);
            blog.setSnippet(snippet != null ? snippet : (content.length() > 100 ? content.substring(0, 100) + "..." : content));
            blog.setContent(content);
            blog.setCategory(category != null ? category : "General");
            blog.setAuthor(user.getUsername());
            blog.setAuthorId(user.getId());
            blog.setDate(LocalDate.now().toString());
            blog.setCoverImage(coverImage != null && !coverImage.trim().isEmpty() ? coverImage : "https://images.unsplash.com/photo-1499750310107-5fef28a66643?w=800&auto=format&fit=crop&q=80");
            blog.setViews(0);
            blog.setLikes(0);
            blog.setStatus(status != null ? status : "Published");
            blog.setScheduledDate(scheduledDate);
            
            // Calc read time
            int words = content.split("\\s+").length;
            int mins = Math.max(1, (int) Math.ceil(words / 200.0));
            blog.setReadTime(mins + " min read");

            blogDAO.addBlog(blog);
        } else {
            // Update Existing Post
            try {
                int id = Integer.parseInt(idStr);
                Blog existing = blogDAO.getBlogById(id);
                if (existing != null && ("ADMIN".equals(user.getRole()) || existing.getAuthorId() == user.getId())) {
                    existing.setTitle(title);
                    existing.setSnippet(snippet != null ? snippet : (content.length() > 100 ? content.substring(0, 100) + "..." : content));
                    existing.setContent(content);
                    existing.setCategory(category != null ? category : "General");
                    existing.setCoverImage(coverImage != null && !coverImage.trim().isEmpty() ? coverImage : "https://images.unsplash.com/photo-1499750310107-5fef28a66643?w=800&auto=format&fit=crop&q=80");
                    existing.setStatus(status != null ? status : "Published");
                    existing.setScheduledDate(scheduledDate);
                    
                    int words = content.split("\\s+").length;
                    int mins = Math.max(1, (int) Math.ceil(words / 200.0));
                    existing.setReadTime(mins + " min read");

                    blogDAO.updateBlog(existing);
                }
            } catch (NumberFormatException ignored) {}
        }

        response.sendRedirect(request.getContextPath() + "/dashboard");
    }

    private void handleUpdateProfile(HttpServletRequest request, HttpServletResponse response, HttpSession session, User user) 
            throws IOException {
        
        String username = request.getParameter("username");
        String bio = request.getParameter("bio");
        String profilePic = request.getParameter("profilePic");
        String githubUrl = request.getParameter("githubUrl");
        String twitterUrl = request.getParameter("twitterUrl");

        if (username != null && !username.trim().isEmpty()) {
            user.setUsername(username);
            user.setBio(bio);
            if (profilePic != null && !profilePic.trim().isEmpty()) {
                user.setProfilePic(profilePic);
            }
            user.setGithubUrl(githubUrl);
            user.setTwitterUrl(twitterUrl);

            if (userDAO.updateUser(user)) {
                session.setAttribute("user", user); // update session
            }
        }
        response.sendRedirect(request.getContextPath() + "/dashboard");
    }
}
