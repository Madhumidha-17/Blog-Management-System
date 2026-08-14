package com.blog.dao;

import com.blog.model.Comment;
import com.blog.util.DatabaseConnection;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class CommentDAO {
    private static final Map<Integer, List<Comment>> mockCommentsMap = new HashMap<>();

    static {
        // Seed default comments
        List<Comment> list1 = new ArrayList<>();
        list1.add(new Comment(1, 1, "Madhan", "Incredible breakdown! The HSL color explanation clicked instantly.", "2026-08-11", 5, 0));
        list1.add(new Comment(2, 1, "Sophia", "Love the glassmorphism CSS formulas. Im going to apply them to my portfolio.", "2026-08-12", 3, 0));
        list1.add(new Comment(3, 1, "Alex", "Could you expand more on how SNI filters affect proxy TLS certificates?", "2026-08-12", 1, 1)); // Reply to Madhan
        mockCommentsMap.put(1, list1);

        List<Comment> list2 = new ArrayList<>();
        list2.add(new Comment(4, 2, "Ramesh", "So true! Pushing React Router builds to gh-pages is always a hassle. This approach is perfect for prototypes.", "2026-08-13", 8, 0));
        mockCommentsMap.put(2, list2);
    }

    public List<Comment> getCommentsByBlogId(int blogId) {
        Connection conn = DatabaseConnection.getConnection();
        if (conn == null) {
            return mockCommentsMap.getOrDefault(blogId, new ArrayList<>());
        }

        List<Comment> list = new ArrayList<>();
        String sql = "SELECT * FROM comments WHERE blog_id = ? ORDER BY date ASC";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, blogId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(extractCommentFromResultSet(rs));
                }
            }
        } catch (Exception e) {
            System.err.println("SQL Get Comments error: " + e.getMessage());
            return mockCommentsMap.getOrDefault(blogId, new ArrayList<>());
        } finally {
            try { conn.close(); } catch (Exception ignored) {}
        }
        return list;
    }

    public boolean addComment(Comment comment) {
        Connection conn = DatabaseConnection.getConnection();
        if (conn == null) {
            List<Comment> list = mockCommentsMap.computeIfAbsent(comment.getBlogId(), k -> new ArrayList<>());
            comment.setId(generateMockId());
            list.add(comment);
            return true;
        }

        String sql = "INSERT INTO comments (blog_id, author, content, date, likes, parent_id) VALUES (?, ?, ?, ?, ?, ?)";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, comment.getBlogId());
            ps.setString(2, comment.getAuthor());
            ps.setString(3, comment.getContent());
            ps.setString(4, comment.getDate());
            ps.setInt(5, comment.getLikes());
            ps.setInt(6, comment.getParentId());
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            System.err.println("SQL Insert Comment error: " + e.getMessage());
            return false;
        } finally {
            try { conn.close(); } catch (Exception ignored) {}
        }
    }

    public boolean deleteComment(int id) {
        Connection conn = DatabaseConnection.getConnection();
        if (conn == null) {
            for (List<Comment> list : mockCommentsMap.values()) {
                if (list.removeIf(c -> c.getId() == id)) return true;
            }
            return false;
        }

        String sql = "DELETE FROM comments WHERE id = ?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            System.err.println("SQL Delete Comment error: " + e.getMessage());
            return false;
        } finally {
            try { conn.close(); } catch (Exception ignored) {}
        }
    }

    public void likeComment(int id) {
        Connection conn = DatabaseConnection.getConnection();
        if (conn == null) {
            for (List<Comment> list : mockCommentsMap.values()) {
                for (Comment c : list) {
                    if (c.getId() == id) {
                        c.setLikes(c.getLikes() + 1);
                        return;
                    }
                }
            }
            return;
        }

        String sql = "UPDATE comments SET likes = likes + 1 WHERE id = ?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            ps.executeUpdate();
        } catch (Exception e) {
            System.err.println("SQL Like Comment error: " + e.getMessage());
        } finally {
            try { conn.close(); } catch (Exception ignored) {}
        }
    }

    private int generateMockId() {
        int max = 0;
        for (List<Comment> list : mockCommentsMap.values()) {
            for (Comment c : list) {
                if (c.getId() > max) max = c.getId();
            }
        }
        return max + 1;
    }

    private Comment extractCommentFromResultSet(ResultSet rs) throws Exception {
        return new Comment(
            rs.getInt("id"),
            rs.getInt("blog_id"),
            rs.getString("author"),
            rs.getString("content"),
            rs.getString("date"),
            rs.getInt("likes"),
            rs.getInt("parent_id")
        );
    }
}
