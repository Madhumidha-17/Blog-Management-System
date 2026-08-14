package com.blog.dao;

import com.blog.model.Blog;
import com.blog.util.DatabaseConnection;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.List;

public class BlogDAO {
    private static final List<Blog> mockBlogs = new ArrayList<>();

    static {
        // Seed default blogs
        Blog blog1 = new Blog(1, "The Art of Modern CSS: Tailored HSL Colors & Glassmorphism", 
                              "the-art-of-modern-css-hsl-colors-glassmorphism",
                              "Explore how custom properties, advanced gradients, and glassmorphism are shaping modern web design in 2026.",
                              "Web design is undergoing a massive revolution. In 2026, we have moved beyond static color palettes and rigid borders into a world of dynamic, organic, and responsive interfaces. Two of the most powerful tools in a modern developer's toolkit are HSL (Hue, Saturation, Lightness) color values and glassmorphism.\n\n### Why HSL is a Game-Changer\nUnlike hex codes or RGB values, HSL represents color in a way that is intuitive to humans. \n- **Hue**: The color wheel angle from 0 to 360 (Red is 0, Green is 120, Blue is 240).\n- **Saturation**: The purity of the color, from 0% (grayscale) to 100% (full vibrant color).\n- **Lightness**: The brightness of the color, from 0% (black) to 100% (white).\n\nBy defining color systems in HSL, we can programmatically generate lighter, darker, or more saturated accents simply by adjusting the third value. This makes creating theme switchers (Light/Dark mode) incredibly straightforward.\n\n### The Physics of Glassmorphism\nGlassmorphism combines frosted glass textures, semi-transparent layers, and vibrant backdrop filters to create depth in digital spaces. The secret recipe involves:\n1. A semi-transparent background color (e.g., `rgba(255, 255, 255, 0.2)`).\n2. A subtle border that catches the light (`rgba(255, 255, 255, 0.4)`).\n3. The magic ingredient: `backdrop-filter: blur(12px)` to blur elements lying behind.\n\nWhen combined with smooth transitions and subtle hover elevations, glassmorphism makes web platforms feel tactile, luxury-oriented, and premium.",
                              "Design", "Madhumidha", 1, "2026-08-10", "4 min read", 
                              "https://images.unsplash.com/photo-1618005182384-a83a8bd57fbe?w=800&auto=format&fit=crop&q=80", 
                              342, 85, "Published");

        Blog blog2 = new Blog(2, "Decoupling Frontend Logic: The Power of SPA State Routers", 
                              "decoupling-frontend-logic-spa-state-routers",
                              "Why simple state-based routing is highly robust for static-site hostings like GitHub Pages, eliminating 404 redirection issues.",
                              "When building modern single-page applications, developers default to complex routing libraries like React Router. However, when deploying static builds to platforms like GitHub Pages, client-side routing often hits a roadblock: refreshing a route like `/dashboard` returns a 404 server error.\n\n### The GitHub Pages 404 Dilemma\nBecause GitHub Pages searches for a physical directory or file (like `dashboard.html` or `/dashboard/index.html`), it fails to route it back to your single `index.html` entry point. While there are hacks involving custom `404.html` files that redirect using session storage, they add complexity and latency.\n\n### The State Router: Elegance in Simplicity\nFor prototypes, management dashboards, and portfolio systems, a state-based router is often the most robust solution. By using a single piece of global state:\n```javascript\nconst [currentPage, setCurrentPage] = useState('home');\n```\nWe can conditionally render our components. \n\n#### Benefits:\n- **Zero Configuration**: Deploys flawlessly on any static web server.\n- **Micro-Transitions**: Easily animate page-to-page transitions because components mount and unmount in a single React context.\n- **State Integrity**: Maintain complex parent states (like filter queries or drafts) even when navigating between screens.\n\nBy keeping the routing local to React state, we create applications that feel instantaneous and completely eliminate server-side routing failures.",
                              "Development", "Marcus Chen", 2, "2026-08-12", "6 min read", 
                              "https://images.unsplash.com/photo-1555066931-4365d14bab8c?w=800&auto=format&fit=crop&q=80", 
                              218, 43, "Published");

        Blog blog3 = new Blog(3, "The Blueprint for Premium Typography and Layouts", 
                              "blueprint-for-premium-typography-layouts",
                              "Unlocking readability with ideal line lengths, fluid font scales, and clean semantic structural hierarchies.",
                              "A website's styling can look gorgeous, but if the content is unreadable, the design fails. Typography is the invisible force that directs readers, keeps them engaged, and converts them. Here is a checklist for setting up premium text layouts:\n\n### 1. The 65-Character Rule\nFor comfortable reading, a line of text should contain between 45 and 75 characters (including spaces). 65 characters is the sweet spot. Any wider, and the reader's eye struggles to find the start of the next line; any narrower, and the frequent wrapping breaks comprehension.\n```css\n.reading-content {\n  max-width: 65ch;\n  margin: 0 auto;\n}\n```\n\n### 2. Line Height Ratio\nText size and line-height are tightly coupled. Body text should have a line height of `1.6` to `1.75`. Headlines, being larger, require tighter line-heights (`1.2` to `1.3`) to keep them visually cohesive.\n\n### 3. Fluid Typography\nUsing `rem` units combined with viewport units allows text sizes to scale smoothly across phone screens and 4K displays.\n```css\nh1 {\n  font-size: clamp(2rem, 4vw + 1rem, 3.5rem);\n}\n```\n\nBy respecting the balance between empty space (whitespace) and typographic scale, you elevate an ordinary blog template into an elegant editorial experience.",
                              "Design", "Aria Thompson", 2, "2026-08-14", "3 min read", 
                              "https://images.unsplash.com/photo-1455390582262-044cdead277a?w=800&auto=format&fit=crop&q=80", 
                              189, 56, "Published");

        mockBlogs.add(blog1);
        mockBlogs.add(blog2);
        mockBlogs.add(blog3);
    }

    public List<Blog> getAllBlogs() {
        Connection conn = DatabaseConnection.getConnection();
        if (conn == null) {
            return mockBlogs;
        }

        List<Blog> list = new ArrayList<>();
        String sql = "SELECT * FROM blogs ORDER BY date DESC";
        try (PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                list.add(extractBlogFromResultSet(rs));
            }
        } catch (Exception e) {
            System.err.println("SQL Get Blogs error: " + e.getMessage());
            return mockBlogs;
        } finally {
            try { conn.close(); } catch (Exception ignored) {}
        }
        return list.isEmpty() ? mockBlogs : list;
    }

    public Blog getBlogById(int id) {
        Connection conn = DatabaseConnection.getConnection();
        if (conn == null) {
            for (Blog b : mockBlogs) {
                if (b.getId() == id) return b;
            }
            return null;
        }

        String sql = "SELECT * FROM blogs WHERE id = ?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return extractBlogFromResultSet(rs);
                }
            }
        } catch (Exception e) {
            System.err.println("SQL Get Blog ID error: " + e.getMessage());
        } finally {
            try { conn.close(); } catch (Exception ignored) {}
        }
        return null;
    }

    public Blog getBlogBySlug(String slug) {
        Connection conn = DatabaseConnection.getConnection();
        if (conn == null) {
            for (Blog b : mockBlogs) {
                if (b.getSlug().equalsIgnoreCase(slug)) return b;
            }
            return null;
        }

        String sql = "SELECT * FROM blogs WHERE slug = ?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, slug);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return extractBlogFromResultSet(rs);
                }
            }
        } catch (Exception e) {
            System.err.println("SQL Get Blog Slug error: " + e.getMessage());
        } finally {
            try { conn.close(); } catch (Exception ignored) {}
        }
        return null;
    }

    public boolean addBlog(Blog blog) {
        Connection conn = DatabaseConnection.getConnection();
        if (conn == null) {
            blog.setId(mockBlogs.size() + 1);
            if (blog.getSlug() == null || blog.getSlug().isEmpty()) {
                blog.setSlug(generateSlug(blog.getTitle()));
            }
            mockBlogs.add(0, blog);
            return true;
        }

        String sql = "INSERT INTO blogs (title, slug, snippet, content, category, author, author_id, date, read_time, cover_image, views, likes, status, scheduled_date) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, blog.getTitle());
            ps.setString(2, blog.getSlug() != null ? blog.getSlug() : generateSlug(blog.getTitle()));
            ps.setString(3, blog.getSnippet());
            ps.setString(4, blog.getContent());
            ps.setString(5, blog.getCategory());
            ps.setString(6, blog.getAuthor());
            ps.setInt(7, blog.getAuthorId());
            ps.setString(8, blog.getDate());
            ps.setString(9, blog.getReadTime());
            ps.setString(10, blog.getCoverImage());
            ps.setInt(11, blog.getViews());
            ps.setInt(12, blog.getLikes());
            ps.setString(13, blog.getStatus());
            ps.setString(14, blog.getScheduledDate());
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            System.err.println("SQL Insert Blog error: " + e.getMessage());
            return false;
        } finally {
            try { conn.close(); } catch (Exception ignored) {}
        }
    }

    public boolean updateBlog(Blog blog) {
        Connection conn = DatabaseConnection.getConnection();
        if (conn == null) {
            for (int i = 0; i < mockBlogs.size(); i++) {
                if (mockBlogs.get(i).getId() == blog.getId()) {
                    blog.setSlug(generateSlug(blog.getTitle()));
                    mockBlogs.set(i, blog);
                    return true;
                }
            }
            return false;
        }

        String sql = "UPDATE blogs SET title = ?, slug = ?, snippet = ?, content = ?, category = ?, cover_image = ?, status = ?, scheduled_date = ? WHERE id = ?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, blog.getTitle());
            ps.setString(2, generateSlug(blog.getTitle()));
            ps.setString(3, blog.getSnippet());
            ps.setString(4, blog.getContent());
            ps.setString(5, blog.getCategory());
            ps.setString(6, blog.getCoverImage());
            ps.setString(7, blog.getStatus());
            ps.setString(8, blog.getScheduledDate());
            ps.setInt(9, blog.getId());
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            System.err.println("SQL Update Blog error: " + e.getMessage());
            return false;
        } finally {
            try { conn.close(); } catch (Exception ignored) {}
        }
    }

    public boolean deleteBlog(int id) {
        Connection conn = DatabaseConnection.getConnection();
        if (conn == null) {
            return mockBlogs.removeIf(b -> b.getId() == id);
        }

        String sql = "DELETE FROM blogs WHERE id = ?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            System.err.println("SQL Delete Blog error: " + e.getMessage());
            return false;
        } finally {
            try { conn.close(); } catch (Exception ignored) {}
        }
    }

    public void incrementViews(int id) {
        Connection conn = DatabaseConnection.getConnection();
        if (conn == null) {
            for (Blog b : mockBlogs) {
                if (b.getId() == id) {
                    b.setViews(b.getViews() + 1);
                    break;
                }
            }
            return;
        }

        String sql = "UPDATE blogs SET views = views + 1 WHERE id = ?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            ps.executeUpdate();
        } catch (Exception e) {
            System.err.println("SQL Increment Views error: " + e.getMessage());
        } finally {
            try { conn.close(); } catch (Exception ignored) {}
        }
    }

    public void incrementLikes(int id) {
        Connection conn = DatabaseConnection.getConnection();
        if (conn == null) {
            for (Blog b : mockBlogs) {
                if (b.getId() == id) {
                    b.setLikes(b.getLikes() + 1);
                    break;
                }
            }
            return;
        }

        String sql = "UPDATE blogs SET likes = likes + 1 WHERE id = ?";
        try (PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            ps.executeUpdate();
        } catch (Exception e) {
            System.err.println("SQL Increment Likes error: " + e.getMessage());
        } finally {
            try { conn.close(); } catch (Exception ignored) {}
        }
    }

    public List<Blog> searchBlogs(String query, String category, String author, String date, String sortBy) {
        List<Blog> all = getAllBlogs();
        List<Blog> result = new ArrayList<>();

        for (Blog b : all) {
            boolean matchesSearch = true;
            boolean matchesCategory = true;
            boolean matchesAuthor = true;

            if (query != null && !query.trim().isEmpty()) {
                String q = query.toLowerCase();
                matchesSearch = b.getTitle().toLowerCase().contains(q) || 
                                b.getSnippet().toLowerCase().contains(q) || 
                                b.getContent().toLowerCase().contains(q);
            }

            if (category != null && !category.equals("All") && !category.trim().isEmpty()) {
                matchesCategory = b.getCategory().equalsIgnoreCase(category);
            }

            if (author != null && !author.trim().isEmpty()) {
                matchesAuthor = b.getAuthor().equalsIgnoreCase(author);
            }

            if (matchesSearch && matchesCategory && matchesAuthor) {
                result.add(b);
            }
        }

        // Sorting
        if ("popular".equalsIgnoreCase(sortBy)) {
            result.sort((b1, b2) -> Integer.compare(b2.getViews(), b1.getViews()));
        } else {
            // Default latest (by date/id desc)
            result.sort((b1, b2) -> b2.getDate().compareTo(b1.getDate()));
        }

        return result;
    }

    private String generateSlug(String title) {
        if (title == null) return "";
        return title.toLowerCase()
                    .replaceAll("[^a-z0-9\\s]", "")
                    .replaceAll("\\s+", "-");
    }

    private Blog extractBlogFromResultSet(ResultSet rs) throws Exception {
        Blog b = new Blog();
        b.setId(rs.getInt("id"));
        b.setTitle(rs.getString("title"));
        b.setSlug(rs.getString("slug"));
        b.setSnippet(rs.getString("snippet"));
        b.setContent(rs.getString("content"));
        b.setCategory(rs.getString("category"));
        b.setAuthor(rs.getString("author"));
        b.setAuthorId(rs.getInt("author_id"));
        b.setDate(rs.getString("date"));
        b.setReadTime(rs.getString("read_time"));
        b.setCoverImage(rs.getString("cover_image"));
        b.setViews(rs.getInt("views"));
        b.setLikes(rs.getInt("likes"));
        b.setStatus(rs.getString("status"));
        b.setScheduledDate(rs.getString("scheduled_date"));
        return b;
    }
}
