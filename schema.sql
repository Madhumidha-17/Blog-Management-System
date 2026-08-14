-- Database Schema for Blog Management System
CREATE DATABASE IF NOT EXISTS blog_db;
USE blog_db;

-- 1. Users Table
CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    bio TEXT,
    profile_pic VARCHAR(255),
    role VARCHAR(20) DEFAULT 'USER',
    github_url VARCHAR(255),
    twitter_url VARCHAR(255),
    followers INT DEFAULT 0,
    following INT DEFAULT 0
);

-- 2. Categories Table
CREATE TABLE IF NOT EXISTS categories (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE,
    icon VARCHAR(50),
    image VARCHAR(255)
);

-- 3. Blogs Table
CREATE TABLE IF NOT EXISTS blogs (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    slug VARCHAR(255) NOT NULL UNIQUE,
    snippet VARCHAR(255),
    content LONGTEXT NOT NULL,
    category VARCHAR(50) NOT NULL,
    author VARCHAR(100) NOT NULL,
    author_id INT NOT NULL,
    date VARCHAR(20) NOT NULL,
    read_time VARCHAR(20),
    cover_image VARCHAR(255),
    views INT DEFAULT 0,
    likes INT DEFAULT 0,
    status VARCHAR(20) DEFAULT 'Published',
    scheduled_date VARCHAR(20),
    FOREIGN KEY (author_id) REFERENCES users(id) ON DELETE CASCADE
);

-- 4. Comments Table
CREATE TABLE IF NOT EXISTS comments (
    id INT AUTO_INCREMENT PRIMARY KEY,
    blog_id INT NOT NULL,
    author VARCHAR(100) NOT NULL,
    content TEXT NOT NULL,
    date VARCHAR(20) NOT NULL,
    likes INT DEFAULT 0,
    parent_id INT DEFAULT 0,
    FOREIGN KEY (blog_id) REFERENCES blogs(id) ON DELETE CASCADE
);

-- Seed Default Data

-- Users Seed
INSERT INTO users (id, username, email, password, bio, profile_pic, role, github_url, twitter_url, followers, following) 
VALUES 
(1, 'Madhumidha', 'admin@blogify.com', 'admin123', 'Lead Content Creator & Web Designer. Lover of minimal architecture and clean typography.', 'https://images.unsplash.com/photo-1494790108377-be9c29b29330?w=150&auto=format&fit=crop&q=80', 'ADMIN', 'https://github.com/Madhumidha-17', 'https://twitter.com', 1420, 120),
(2, 'Developer John', 'user@blogify.com', 'user123', 'Full Stack Engineer building web apps in Java and React.', 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=150&auto=format&fit=crop&q=80', 'USER', NULL, NULL, 320, 80)
ON DUPLICATE KEY UPDATE username=username;

-- Categories Seed
INSERT INTO categories (id, name, icon, image) 
VALUES 
(1, 'Design', 'paint-brush', 'https://images.unsplash.com/photo-1618005182384-a83a8bd57fbe?w=400&auto=format&fit=crop&q=80'),
(2, 'Development', 'code', 'https://images.unsplash.com/photo-1555066931-4365d14bab8c?w=400&auto=format&fit=crop&q=80'),
(3, 'Marketing', 'trending-up', 'https://images.unsplash.com/photo-1460925895917-afdab827c52f?w=400&auto=format&fit=crop&q=80'),
(4, 'Business', 'briefcase', 'https://images.unsplash.com/photo-1454165804606-c3d57bc86b40?w=400&auto=format&fit=crop&q=80'),
(5, 'General', 'globe', 'https://images.unsplash.com/photo-1499750310107-5fef28a66643?w=400&auto=format&fit=crop&q=80')
ON DUPLICATE KEY UPDATE name=name;

-- Blogs Seed
INSERT INTO blogs (id, title, slug, snippet, content, category, author, author_id, date, read_time, cover_image, views, likes, status) 
VALUES 
(1, 'The Art of Modern CSS: Tailored HSL Colors & Glassmorphism', 'the-art-of-modern-css-hsl-colors-glassmorphism', 'Explore how custom properties, advanced gradients, and glassmorphism are shaping modern web design in 2026.', 'Web design is undergoing a massive revolution. In 2026, we have moved beyond static color palettes and rigid borders into a world of dynamic, organic, and responsive interfaces. Two of the most powerful tools in a modern developer\'s toolkit are HSL (Hue, Saturation, Lightness) color values and glassmorphism.\n\n### Why HSL is a Game-Changer\nUnlike hex codes or RGB values, HSL represents color in a way that is intuitive to humans. \n- **Hue**: The color wheel angle from 0 to 360 (Red is 0, Green is 120, Blue is 240).\n- **Saturation**: The purity of the color, from 0% (grayscale) to 100% (full vibrant color).\n- **Lightness**: The brightness of the color, from 0% (black) to 100% (white).\n\nBy defining color systems in HSL, we can programmatically generate lighter, darker, or more saturated accents simply by adjusting the third value. This makes creating theme switchers (Light/Dark mode) incredibly straightforward.\n\n### The Physics of Glassmorphism\nGlassmorphism combines frosted glass textures, semi-transparent layers, and vibrant backdrop filters to create depth in digital spaces. The secret recipe involves:\n1. A semi-transparent background color (e.g., `rgba(255, 255, 255, 0.2)`).\n2. A subtle border that catches the light (`rgba(255, 255, 255, 0.4)`).\n3. The magic ingredient: `backdrop-filter: blur(12px)` to blur elements lying behind.\n\nWhen combined with smooth transitions and subtle hover elevations, glassmorphism makes web platforms feel tactile, luxury-oriented, and premium.', 'Design', 'Madhumidha', 1, '2026-08-10', '4 min read', 'https://images.unsplash.com/photo-1618005182384-a83a8bd57fbe?w=800&auto=format&fit=crop&q=80', 342, 85, 'Published')
ON DUPLICATE KEY UPDATE title=title;

-- Comments Seed
INSERT INTO comments (id, blog_id, author, content, date, likes, parent_id) 
VALUES 
(1, 1, 'Madhan', 'Incredible breakdown! The HSL color explanation clicked instantly.', '2026-08-11', 5, 0),
(2, 1, 'Sophia', 'Love the glassmorphism CSS formulas. Im going to apply them to my portfolio.', '2026-08-12', 3, 0)
ON DUPLICATE KEY UPDATE author=author;
