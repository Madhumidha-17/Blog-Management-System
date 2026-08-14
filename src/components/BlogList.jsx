import React, { useState } from 'react';
import BlogCard from './BlogCard';

const CATEGORIES = ['All', 'Design', 'Development', 'Marketing', 'Business'];

function BlogList({ blogs, onViewPost }) {
  const [searchQuery, setSearchQuery] = useState('');
  const [selectedCategory, setSelectedCategory] = useState('All');

  // Filter only published blogs (status is undefined/published, or not 'Draft')
  const publishedBlogs = blogs.filter(b => b.status !== 'Draft');

  const filteredBlogs = publishedBlogs.filter(post => {
    const matchesSearch = post.title.toLowerCase().includes(searchQuery.toLowerCase()) || 
                          post.snippet.toLowerCase().includes(searchQuery.toLowerCase()) ||
                          post.content.toLowerCase().includes(searchQuery.toLowerCase());
                          
    const matchesCategory = selectedCategory === 'All' || post.category === selectedCategory;
    
    return matchesSearch && matchesCategory;
  });

  // Pick first blog as featured if it exists
  const featuredPost = publishedBlogs[0];

  return (
    <div className="container animate-fade-in">
      {/* Hero / Featured section */}
      {featuredPost && searchQuery === '' && selectedCategory === 'All' && (
        <section className="featured-section glass-panel" onClick={() => onViewPost(featuredPost.id)}>
          <div className="featured-image-wrapper">
            <img 
              src={featuredPost.coverImage || 'https://images.unsplash.com/photo-1499750310107-5fef28a66643?w=800&auto=format&fit=crop&q=80'} 
              alt={featuredPost.title} 
              className="featured-image"
            />
          </div>
          <div className="featured-content">
            <div className="featured-meta">
              <span className={`badge ${featuredPost.category?.toLowerCase() === 'design' ? '' : 'badge-purple'}`}>
                Featured: {featuredPost.category}
              </span>
              <span className="read-time">{featuredPost.readTime}</span>
            </div>
            <h2 className="featured-title">{featuredPost.title}</h2>
            <p className="featured-snippet">{featuredPost.snippet}</p>
            <div className="featured-footer">
              <div className="author-info">
                <div className="avatar">{featuredPost.author?.charAt(0) || 'A'}</div>
                <div>
                  <p className="author-name">{featuredPost.author || 'Anonymous'}</p>
                  <p className="post-date">{featuredPost.date}</p>
                </div>
              </div>
              <span className="read-more-link">
                Read Article 
                <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round">
                  <line x1="5" y1="12" x2="19" y2="12"></line>
                  <polyline points="12 5 19 12 12 19"></polyline>
                </svg>
              </span>
            </div>
          </div>
        </section>
      )}

      {/* Search & Filter Header */}
      <section className="feed-header">
        <h2 className="section-title">Latest Articles</h2>
        
        <div className="filter-bar">
          <div className="search-box">
            <svg className="search-icon" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round">
              <circle cx="11" cy="11" r="8"></circle>
              <line x1="21" y1="21" x2="16.65" y2="16.65"></line>
            </svg>
            <input 
              type="text" 
              placeholder="Search posts..." 
              value={searchQuery}
              onChange={(e) => setSearchQuery(e.target.value)}
            />
          </div>

          <div className="categories-list">
            {CATEGORIES.map(category => (
              <button 
                key={category}
                className={`category-btn ${selectedCategory === category ? 'active' : ''}`}
                onClick={() => setSelectedCategory(category)}
              >
                {category}
              </button>
            ))}
          </div>
        </div>
      </section>

      {/* Grid of posts */}
      {filteredBlogs.length > 0 ? (
        <div className="blogs-grid">
          {filteredBlogs.map(post => (
            <BlogCard 
              key={post.id} 
              post={post} 
              onClick={() => onViewPost(post.id)} 
            />
          ))}
        </div>
      ) : (
        <div className="empty-state glass-panel">
          <svg width="48" height="48" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="1.5" strokeLinecap="round" strokeLinejoin="round" style={{color: 'var(--text-muted)'}}>
            <circle cx="12" cy="12" r="10"></circle>
            <line x1="8" y1="12" x2="16" y2="12"></line>
          </svg>
          <h3>No articles found</h3>
          <p>We couldn't find any articles matching your search criteria or category filter.</p>
        </div>
      )}
    </div>
  );
}

export default BlogList;
