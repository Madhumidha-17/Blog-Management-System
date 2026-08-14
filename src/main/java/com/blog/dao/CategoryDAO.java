package com.blog.dao;

import com.blog.model.Category;
import com.blog.util.DatabaseConnection;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class CategoryDAO {
    private static final List<Category> mockCategories = new ArrayList<>();

    static {
        mockCategories.add(new Category(1, "Design", "paint-brush", "https://images.unsplash.com/photo-1618005182384-a83a8bd57fbe?w=400&auto=format&fit=crop&q=80"));
        mockCategories.add(new Category(2, "Development", "code", "https://images.unsplash.com/photo-1555066931-4365d14bab8c?w=400&auto=format&fit=crop&q=80"));
        mockCategories.add(new Category(3, "Marketing", "trending-up", "https://images.unsplash.com/photo-1460925895917-afdab827c52f?w=400&auto=format&fit=crop&q=80"));
        mockCategories.add(new Category(4, "Business", "briefcase", "https://images.unsplash.com/photo-1454165804606-c3d57bc86b40?w=400&auto=format&fit=crop&q=80"));
        mockCategories.add(new Category(5, "General", "globe", "https://images.unsplash.com/photo-1499750310107-5fef28a66643?w=400&auto=format&fit=crop&q=80"));
    }

    public List<Category> getAllCategories() {
        Connection conn = DatabaseConnection.getConnection();
        if (conn == null) {
            return mockCategories;
        }

        List<Category> list = new ArrayList<>();
        String sql = "SELECT * FROM categories";
        try (PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                list.add(new Category(
                    rs.getInt("id"),
                    rs.getString("name"),
                    rs.getString("icon"),
                    rs.getString("image")
                ));
            }
        } catch (Exception e) {
            System.err.println("SQL Get Categories error: " + e.getMessage());
            return mockCategories; // Fallback on query error
        } finally {
            try { conn.close(); } catch (Exception ignored) {}
        }
        return list.isEmpty() ? mockCategories : list;
    }

    public boolean addCategory(Category category) {
        Connection conn = DatabaseConnection.getConnection();
        if (conn == null) {
            category.setId(mockCategories.size() + 1);
            mockCategories.add(category);
            return true;
        }

        String sql = "INSERT INTO categories (name, icon, image) VALUES (?, ?, ?)";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, category.getName());
            ps.setString(2, category.getIcon());
            ps.setString(3, category.getImage());
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            System.err.println("SQL Add Category error: " + e.getMessage());
            return false;
        } finally {
            try { conn.close(); } catch (Exception ignored) {}
        }
    }

    public boolean deleteCategory(int id) {
        Connection conn = DatabaseConnection.getConnection();
        if (conn == null) {
            return mockCategories.removeIf(c -> c.getId() == id);
        }

        String sql = "DELETE FROM categories WHERE id = ?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            System.err.println("SQL Delete Category error: " + e.getMessage());
            return false;
        } finally {
            try { conn.close(); } catch (Exception ignored) {}
        }
    }
}
