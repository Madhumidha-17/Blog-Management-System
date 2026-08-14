import React from 'react';

function BlogCard({ post, onClick }) {
  const isDesign = post.category?.toLowerCase() === 'design';

  return (
    <article className="blog-card glass-panel animate-fade-in" onClick={onClick}>
      <div className="card-image-wrapper">
        <img 
          src={post.coverImage || 'https://images.unsplash.com/photo-1499750310107-5fef28a66643?w=800&auto=format&fit=crop&q=80'} 
          alt={post.title} 
          className="card-image"
          loading="lazy"
        />
        <span className={`card-category badge ${isDesign ? '' : 'badge-purple'}`}>
          {post.category || 'General'}
        </span>
      </div>
      <div className="card-content">
        <h3 className="card-title">{post.title}</h3>
        <p className="card-snippet">{post.snippet}</p>
        
        <div className="card-footer">
          <div className="author-info">
            <div className="avatar">
              {post.author ? post.author.charAt(0) : 'A'}
            </div>
            <div>
              <p className="author-name">{post.author || 'Anonymous'}</p>
              <p className="post-date">{post.date}</p>
            </div>
          </div>
          <span className="read-time">{post.readTime}</span>
        </div>
      </div>
    </article>
  );
}

export default BlogCard;
