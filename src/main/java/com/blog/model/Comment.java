package com.blog.model;

public class Comment {
    private int id;
    private int blogId;
    private String author;
    private String content;
    private String date;
    private int likes;
    private int parentId; // For nested replies

    public Comment() {}

    public Comment(int id, int blogId, String author, String content, String date, int likes, int parentId) {
        this.id = id;
        this.blogId = blogId;
        this.author = author;
        this.content = content;
        this.date = date;
        this.likes = likes;
        this.parentId = parentId;
    }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public int getBlogId() { return blogId; }
    public void setBlogId(int blogId) { this.blogId = blogId; }

    public String getAuthor() { return author; }
    public void setAuthor(String author) { this.author = author; }

    public String getContent() { return content; }
    public void setContent(String content) { this.content = content; }

    public String getDate() { return date; }
    public void setDate(String date) { this.date = date; }

    public int getLikes() { return likes; }
    public void setLikes(int likes) { this.likes = likes; }

    public int getParentId() { return parentId; }
    public void setParentId(int parentId) { this.parentId = parentId; }
}
