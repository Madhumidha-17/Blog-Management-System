package com.blog.model;

public class Blog {
    private int id;
    private String title;
    private String slug;
    private String snippet;
    private String content;
    private String category;
    private String author;
    private int authorId;
    private String date;
    private String readTime;
    private String coverImage;
    private int views;
    private int likes;
    private String status; // "Published" or "Draft"
    private String scheduledDate;

    public Blog() {}

    public Blog(int id, String title, String slug, String snippet, String content, String category, 
                String author, int authorId, String date, String readTime, String coverImage, 
                int views, int likes, String status) {
        this.id = id;
        this.title = title;
        this.slug = slug;
        this.snippet = snippet;
        this.content = content;
        this.category = category;
        this.author = author;
        this.authorId = authorId;
        this.date = date;
        this.readTime = readTime;
        this.coverImage = coverImage;
        this.views = views;
        this.likes = likes;
        this.status = status;
    }

    // Getters and Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }

    public String getSlug() { return slug; }
    public void setSlug(String slug) { this.slug = slug; }

    public String getSnippet() { return snippet; }
    public void setSnippet(String snippet) { this.snippet = snippet; }

    public String getContent() { return content; }
    public void setContent(String content) { this.content = content; }

    public String getCategory() { return category; }
    public void setCategory(String category) { this.category = category; }

    public String getAuthor() { return author; }
    public void setAuthor(String author) { this.author = author; }

    public int getAuthorId() { return authorId; }
    public void setAuthorId(int authorId) { this.authorId = authorId; }

    public String getDate() { return date; }
    public void setDate(String date) { this.date = date; }

    public String getReadTime() { return readTime; }
    public void setReadTime(String readTime) { this.readTime = readTime; }

    public String getCoverImage() { return coverImage; }
    public void setCoverImage(String coverImage) { this.coverImage = coverImage; }

    public int getViews() { return views; }
    public void setViews(int views) { this.views = views; }

    public int getLikes() { return likes; }
    public void setLikes(int likes) { this.likes = likes; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    public String getScheduledDate() { return scheduledDate; }
    public void setScheduledDate(String scheduledDate) { this.scheduledDate = scheduledDate; }
}
