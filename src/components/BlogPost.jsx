import React, { useState } from 'react';

// Custom markdown renderer helper
const renderContent = (content) => {
  if (!content) return null;
  return content.split('\n\n').map((paragraph, index) => {
    // Check for headings
    if (paragraph.startsWith('### ')) {
      return <h3 key={index} className="post-heading-3">{paragraph.substring(4)}</h3>;
    }
    if (paragraph.startsWith('#### ')) {
      return <h4 key={index} className="post-heading-4">{paragraph.substring(5)}</h4>;
    }
    // Check for bullet lists
    if (paragraph.includes('\n- ')) {
      const lines = paragraph.split('\n');
      const intro = lines[0].startsWith('- ') ? '' : lines[0];
      const listItems = lines.filter(l => l.startsWith('- ')).map(l => l.substring(2));
      return (
        <div key={index} className="post-list-wrapper">
          {intro && <p>{intro}</p>}
          <ul className="post-list">
            {listItems.map((item, i) => <li key={i}>{item}</li>)}
          </ul>
        </div>
      );
    }
    // Check for code blocks
    if (paragraph.startsWith('```')) {
      const lines = paragraph.split('\n');
      const language = lines[0].replace('```', '');
      const code = lines.slice(1, -1).join('\n');
      return (
        <pre key={index} className="post-code-block">
          <code className={language}>{code}</code>
        </pre>
      );
    }
    // Default paragraph
    return <p key={index} className="post-paragraph">{paragraph}</p>;
  });
};

function BlogPost({ post, onBack, onAddComment }) {
  const [commentName, setCommentName] = useState('');
  const [commentText, setCommentText] = useState('');
  const [copied, setCopied] = useState(false);

  const handleShare = () => {
    const url = window.location.href;
    navigator.clipboard.writeText(url).then(() => {
      setCopied(true);
      setTimeout(() => setCopied(false), 2000);
    });
  };

  const handleSubmitComment = (e) => {
    e.preventDefault();
    if (!commentName.trim() || !commentText.trim()) return;
    onAddComment(post.id, commentName, commentText);
    setCommentName('');
    setCommentText('');
  };

  return (
    <article className="post-viewcontainer container animate-fade-in">
      <button className="btn btn-secondary back-btn" onClick={onBack}>
        <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round">
          <line x1="19" y1="12" x2="5" y2="12"></line>
          <polyline points="12 19 5 12 12 5"></polyline>
        </svg>
        Back to Feed
      </button>

      <header className="post-header">
        <span className={`badge ${post.category?.toLowerCase() === 'design' ? '' : 'badge-purple'}`}>
          {post.category}
        </span>
        <h1 className="post-title">{post.title}</h1>
        
        <div className="post-meta-row">
          <div className="author-info">
            <div className="avatar">{post.author?.charAt(0) || 'A'}</div>
            <div>
              <p className="author-name">{post.author || 'Anonymous'}</p>
              <p className="post-date">Published on {post.date} &bull; {post.readTime}</p>
            </div>
          </div>
          
          <div className="post-actions">
            <button className="btn btn-secondary action-btn" onClick={handleShare}>
              <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round">
                <circle cx="18" cy="5" r="3"></circle>
                <circle cx="6" cy="12" r="3"></circle>
                <circle cx="18" cy="19" r="3"></circle>
                <line x1="8.59" y1="13.51" x2="15.42" y2="17.49"></line>
                <line x1="15.41" y1="6.51" x2="8.59" y2="10.49"></line>
              </svg>
              {copied ? 'Copied!' : 'Share'}
            </button>
          </div>
        </div>
      </header>

      {post.coverImage && (
        <div className="post-cover-wrapper">
          <img src={post.coverImage} alt={post.title} className="post-cover-image" />
        </div>
      )}

      <div className="post-body">
        {renderContent(post.content)}
      </div>

      <hr className="divider" />

      {/* Comments section */}
      <section className="comments-section">
        <h3 className="section-title">Comments ({post.comments?.length || 0})</h3>
        
        <form className="comment-form glass-panel" onSubmit={handleSubmitComment}>
          <h4>Join the discussion</h4>
          <div className="form-group">
            <input 
              type="text" 
              placeholder="Your Name" 
              value={commentName} 
              onChange={(e) => setCommentName(e.target.value)} 
              required
            />
          </div>
          <div className="form-group">
            <textarea 
              rows="4" 
              placeholder="Add your thoughts..." 
              value={commentText} 
              onChange={(e) => setCommentText(e.target.value)} 
              required
            ></textarea>
          </div>
          <button type="submit" className="btn btn-primary">Post Comment</button>
        </form>

        <div className="comments-list">
          {post.comments && post.comments.length > 0 ? (
            post.comments.map(comment => (
              <div key={comment.id} className="comment-card glass-panel">
                <div className="comment-header">
                  <span className="comment-author">{comment.author}</span>
                  <span className="comment-date">{comment.date}</span>
                </div>
                <p className="comment-content">{comment.content}</p>
              </div>
            ))
          ) : (
            <p className="no-comments">No comments yet. Be the first to share your thoughts!</p>
          )}
        </div>
      </section>
    </article>
  );
}

export default BlogPost;
