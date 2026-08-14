package com.blog.controller;

import com.blog.dao.BlogDAO;
import com.blog.dao.CategoryDAO;
import com.blog.model.Blog;
import com.blog.model.Category;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "HomeServlet", urlPatterns = {"", "/home"})
public class HomeServlet extends HttpServlet {
    private final BlogDAO blogDAO = new BlogDAO();
    private final CategoryDAO categoryDAO = new CategoryDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String query = request.getParameter("query");
        String category = request.getParameter("category");
        String sortBy = request.getParameter("sortBy");

        List<Blog> blogs = blogDAO.searchBlogs(query, category, null, null, sortBy);
        List<Category> categories = categoryDAO.getAllCategories();

        request.setAttribute("blogs", blogs);
        request.setAttribute("categories", categories);
        request.setAttribute("selectedCategory", category != null ? category : "All");
        request.setAttribute("searchQuery", query != null ? query : "");
        request.setAttribute("sortBy", sortBy != null ? sortBy : "latest");

        // Set featured post if query/category is empty
        if ((query == null || query.trim().isEmpty()) && (category == null || category.equals("All") || category.trim().isEmpty())) {
            List<Blog> allBlogs = blogDAO.getAllBlogs();
            // Find first published blog for featured section
            Blog featured = null;
            for (Blog b : allBlogs) {
                if (!"Draft".equalsIgnoreCase(b.getStatus())) {
                    featured = b;
                    break;
                }
            }
            request.setAttribute("featuredPost", featured);
        }

        request.getRequestDispatcher("/index.jsp").forward(request, response);
    }
}
