import React, { useState, useEffect } from 'react';

const CATEGORIES = ['Design', 'Development', 'Marketing', 'Business', 'General'];
const PRESET_IMAGES = [
  { name: 'Abstract Art', url: 'https://images.unsplash.com/photo-1618005182384-a83a8bd57fbe?w=800&auto=format&fit=crop&q=80' },
  { name: 'Coding Code', url: 'https://images.unsplash.com/photo-1555066931-4365d14bab8c?w=800&auto=format&fit=crop&q=80' },
  { name: 'Workspace Pen', url: 'https://images.unsplash.com/photo-1455390582262-044cdead277a?w=800&auto=format&fit=crop&q=80' },
  { name: 'Design Board', url: 'https://images.unsplash.com/photo-1541462608141-2f58c6e68e5d?w=800&auto=format&fit=crop&q=80' }
];

function PostEditor({ post, onSave, onCancel }) {
  const [title, setTitle] = useState('');
  const [snippet, setSnippet] = useState('');
  const [content, setContent] = useState('');
  const [category, setCategory] = useState('Design');
  const [author, setAuthor] = useState('');
  const [coverImage, setCoverImage] = useState('');
  const [status, setStatus] = useState('Published');

  // Fill in form values when editing a post
  useEffect(() => {
    if (post) {
      setTitle(post.title || '');
      setSnippet(post.snippet || '');
      setContent(post.content || '');
      setCategory(post.category || 'Design');
      setAuthor(post.author || '');
      setCoverImage(post.coverImage || '');
      setStatus(post.status || 'Published');
    } else {
      setTitle('');
      setSnippet('');
      setContent('');
      setCategory('Design');
      setAuthor('Madhumidha');
      setCoverImage(PRESET_IMAGES[0].url);
      setStatus('Published');
    }
  }, [post]);

  const handleSubmit = (e) => {
    e.preventDefault();
    if (!title.trim() || !content.trim() || !author.trim()) return;

    onSave({
      title,
      snippet,
      content,
      category,
      author,
      coverImage,
      status
    });
  };

  return (
    <div className="container editor-container animate-fade-in">
      <div className="editor-layout glass-panel">
        <h2 className="editor-title">{post ? 'Edit Blog Post' : 'Create New Post'}</h2>
        
        <form onSubmit={handleSubmit} className="editor-form">
          <div className="editor-grid">
            <div className="editor-main-fields">
              <div className="form-group">
                <label htmlFor="post-title">Article Title</label>
                <input 
                  type="text" 
                  id="post-title" 
                  placeholder="Enter a catchy title..." 
                  value={title} 
                  onChange={(e) => setTitle(e.target.value)} 
                  required
                />
              </div>

              <div className="form-group">
                <label htmlFor="post-snippet">Brief Snippet</label>
                <input 
                  type="text" 
                  id="post-snippet" 
                  placeholder="A short summary shown in feed..." 
                  value={snippet} 
                  onChange={(e) => setSnippet(e.target.value)} 
                  maxLength="150"
                  required
                />
              </div>

              <div className="form-group">
                <label htmlFor="post-content">Content</label>
                <textarea 
                  id="post-content" 
                  rows="14" 
                  placeholder="Write your story here... You can use formatting rules below." 
                  value={content} 
                  onChange={(e) => setContent(e.target.value)} 
                  required
                ></textarea>
                <div className="formatting-tips">
                  <strong>Formatting Helper:</strong> Use <code>### Heading</code> for headers, <code>- List Item</code> for lists, and <code>```</code> wrap for code blocks.
                </div>
              </div>
            </div>

            <div className="editor-side-fields">
              <div className="form-group">
                <label htmlFor="post-author">Author Name</label>
                <input 
                  type="text" 
                  id="post-author" 
                  value={author} 
                  onChange={(e) => setAuthor(e.target.value)} 
                  required
                />
              </div>

              <div className="form-group">
                <label htmlFor="post-category">Category</label>
                <select 
                  id="post-category" 
                  value={category} 
                  onChange={(e) => setCategory(e.target.value)}
                >
                  {CATEGORIES.map(cat => (
                    <option key={cat} value={cat}>{cat}</option>
                  ))}
                </select>
              </div>

              <div className="form-group">
                <label htmlFor="post-status">Publish Status</label>
                <select 
                  id="post-status" 
                  value={status} 
                  onChange={(e) => setStatus(e.target.value)}
                >
                  <option value="Published">Published (Public)</option>
                  <option value="Draft">Draft (Private)</option>
                </select>
              </div>

              <div className="form-group">
                <label>Cover Image</label>
                <input 
                  type="url" 
                  placeholder="Image URL..." 
                  value={coverImage} 
                  onChange={(e) => setCoverImage(e.target.value)}
                  style={{ marginBottom: '0.75rem' }}
                />
                
                <span className="sub-label">Select Preset Graphic:</span>
                <div className="presets-grid">
                  {PRESET_IMAGES.map((img, i) => (
                    <button 
                      key={i} 
                      type="button" 
                      className={`preset-btn ${coverImage === img.url ? 'active' : ''}`}
                      onClick={() => setCoverImage(img.url)}
                      style={{ backgroundImage: `url(${img.url})` }}
                      title={img.name}
                    >
                      <span className="preset-name">{img.name}</span>
                    </button>
                  ))}
                </div>
              </div>
            </div>
          </div>

          <div className="editor-actions">
            <button type="button" className="btn btn-secondary" onClick={onCancel}>
              Cancel
            </button>
            <button type="submit" className="btn btn-primary">
              {post ? 'Save Changes' : 'Publish Article'}
            </button>
          </div>
        </form>
      </div>
    </div>
  );
}

export default PostEditor;
