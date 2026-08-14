package com.blog.dao;

import com.blog.model.User;
import com.blog.util.DatabaseConnection;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class UserDAO {
    // In-memory mock storage fallback
    private static final List<User> mockUsers = new ArrayList<>();
    
    static {
        // Seed default users
        User admin = new User(1, "Madhumidha", "admin@blogify.com", "admin123", 
                              "Lead Content Creator & Web Designer. Lover of minimal architecture and clean typography.", 
                              "https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=150&auto=format&fit=crop&q=80", 
                              "ADMIN");
        admin.setGithubUrl("https://github.com/Madhumidha-17");
        admin.setTwitterUrl("https://twitter.com");
        admin.setFollowers(1420);
        admin.setFollowing(120);
        
        User testUser = new User(2, "Developer John", "user@blogify.com", "user123", 
                                 "Full Stack Engineer building web apps in Java and React.", 
                                 "https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=150&auto=format&fit=crop&q=80", 
                                 "USER");
        testUser.setFollowers(320);
        testUser.setFollowing(80);

        mockUsers.add(admin);
        mockUsers.add(testUser);
    }

    public User validateUser(String email, String password) {
        Connection conn = DatabaseConnection.getConnection();
        if (conn == null) {
            // Memory fallback mode
            for (User u : mockUsers) {
                if (u.getEmail().equalsIgnoreCase(email) && u.getPassword().equals(password)) {
                    return u;
                }
            }
            return null;
        }

        String sql = "SELECT * FROM users WHERE email = ? AND password = ?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, email);
            ps.setString(2, password);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return extractUserFromResultSet(rs);
                }
            }
        } catch (Exception e) {
            System.err.println("SQL Validation error: " + e.getMessage());
        } finally {
            try { conn.close(); } catch (Exception ignored) {}
        }
        return null;
    }

    public User getUserByEmail(String email) {
        Connection conn = DatabaseConnection.getConnection();
        if (conn == null) {
            for (User u : mockUsers) {
                if (u.getEmail().equalsIgnoreCase(email)) {
                    return u;
                }
            }
            return null;
        }

        String sql = "SELECT * FROM users WHERE email = ?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, email);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return extractUserFromResultSet(rs);
                }
            }
        } catch (Exception e) {
            System.err.println("SQL Get error: " + e.getMessage());
        } finally {
            try { conn.close(); } catch (Exception ignored) {}
        }
        return null;
    }

    public boolean registerUser(User user) {
        Connection conn = DatabaseConnection.getConnection();
        if (conn == null) {
            // Memory fallback
            for (User u : mockUsers) {
                if (u.getEmail().equalsIgnoreCase(user.getEmail())) {
                    return false; // Email already exists
                }
            }
            user.setId(mockUsers.size() + 1);
            mockUsers.add(user);
            return true;
        }

        String sql = "INSERT INTO users (username, email, password, bio, profile_pic, role) VALUES (?, ?, ?, ?, ?, ?)";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, user.getUsername());
            ps.setString(2, user.getEmail());
            ps.setString(3, user.getPassword());
            ps.setString(4, user.getBio());
            ps.setString(5, user.getProfilePic());
            ps.setString(6, user.getRole());
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            System.err.println("SQL Registration error: " + e.getMessage());
            return false;
        } finally {
            try { conn.close(); } catch (Exception ignored) {}
        }
    }

    public boolean updateUser(User user) {
        Connection conn = DatabaseConnection.getConnection();
        if (conn == null) {
            for (int i = 0; i < mockUsers.size(); i++) {
                if (mockUsers.get(i).getId() == user.getId()) {
                    mockUsers.set(i, user);
                    return true;
                }
            }
            return false;
        }

        String sql = "UPDATE users SET username = ?, bio = ?, profile_pic = ?, github_url = ?, twitter_url = ? WHERE id = ?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, user.getUsername());
            ps.setString(2, user.getBio());
            ps.setString(3, user.getProfilePic());
            ps.setString(4, user.getGithubUrl());
            ps.setString(5, user.getTwitterUrl());
            ps.setInt(6, user.getId());
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            System.err.println("SQL Update error: " + e.getMessage());
            return false;
        } finally {
            try { conn.close(); } catch (Exception ignored) {}
        }
    }

    private User extractUserFromResultSet(ResultSet rs) throws Exception {
        User u = new User();
        u.setId(rs.getInt("id"));
        u.setUsername(rs.getString("username"));
        u.setEmail(rs.getString("email"));
        u.setPassword(rs.getString("password"));
        u.setBio(rs.getString("bio"));
        u.setProfilePic(rs.getString("profile_pic"));
        u.setRole(rs.getString("role"));
        u.setGithubUrl(rs.getString("github_url"));
        u.setTwitterUrl(rs.getString("twitter_url"));
        u.setFollowers(rs.getInt("followers"));
        u.setFollowing(rs.getInt("following"));
        return u;
    }
}
