import React from 'react';

function Dashboard({ blogs, onEdit, onDelete, onCreateNew, onView }) {
  // Stats calculations
  const totalPosts = blogs.length;
  const totalViews = blogs.reduce((sum, b) => sum + (b.views || 0), 0);
  const totalComments = blogs.reduce((sum, b) => sum + (b.comments?.length || 0), 0);
  const publishedCount = blogs.filter(b => b.status !== 'Draft').length;

  return (
    <div className="container dashboard-container animate-fade-in">
      <header className="dashboard-header">
        <div>
          <h1 className="dashboard-title">Blog Dashboard</h1>
          <p className="dashboard-subtitle">Manage your content, see statistics, and write new articles.</p>
        </div>
        <button className="btn btn-primary" onClick={onCreateNew}>
          <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round">
            <line x1="12" y1="5" x2="12" y2="19"></line>
            <line x1="5" y1="12" x2="19" y2="12"></line>
          </svg>
          Write New Post
        </button>
      </header>

      {/* Stats Cards Row */}
      <section className="stats-row">
        <div className="stat-card glass-panel">
          <div className="stat-icon-wrapper blue">
            <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round">
              <path d="M12 20h9"></path>
              <path d="M16.5 3.5a2.121 2.121 0 0 1 3 3L7 19l-4 1 1-4L16.5 3.5z"></path>
            </svg>
          </div>
          <div className="stat-data">
            <span className="stat-value">{totalPosts}</span>
            <span className="stat-label">Total Articles</span>
          </div>
        </div>

        <div className="stat-card glass-panel">
          <div className="stat-icon-wrapper green">
            <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round">
              <path d="M2 12s3-7 10-7 10 7 10 7-3 7-10 7-10-7-10-7z"></path>
              <circle cx="12" cy="12" r="3"></circle>
            </svg>
          </div>
          <div className="stat-data">
            <span className="stat-value">{totalViews}</span>
            <span className="stat-label">Total Views</span>
          </div>
        </div>

        <div className="stat-card glass-panel">
          <div className="stat-icon-wrapper purple">
            <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round">
              <path d="M21 15a2 2 0 0 1-2 2H7l-4 4V5a2 2 0 0 1 2-2h14a2 2 0 0 1 2 2z"></path>
            </svg>
          </div>
          <div className="stat-data">
            <span className="stat-value">{totalComments}</span>
            <span className="stat-label">Comments</span>
          </div>
        </div>

        <div className="stat-card glass-panel">
          <div className="stat-icon-wrapper gold">
            <svg width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round">
              <path d="M22 11.08V12a10 10 0 1 1-5.93-9.14"></path>
              <polyline points="22 4 12 14.01 9 11.01"></polyline>
            </svg>
          </div>
          <div className="stat-data">
            <span className="stat-value">{publishedCount}</span>
            <span className="stat-label">Published Posts</span>
          </div>
        </div>
      </section>

      {/* Posts Table */}
      <section className="dashboard-table-container glass-panel">
        <h3 className="table-section-title">All Blog Articles</h3>
        
        {blogs.length > 0 ? (
          <div className="table-responsive">
            <table className="dashboard-table">
              <thead>
                <tr>
                  <th>Title</th>
                  <th>Category</th>
                  <th>Status</th>
                  <th>Date</th>
                  <th>Views</th>
                  <th>Comments</th>
                  <th style={{ textAlign: 'right' }}>Actions</th>
                </tr>
              </thead>
              <tbody>
                {blogs.map(post => (
                  <tr key={post.id}>
                    <td>
                      <div className="table-post-title" onClick={() => onView(post.id)}>
                        {post.title}
                      </div>
                    </td>
                    <td>
                      <span className="table-category">{post.category || 'General'}</span>
                    </td>
                    <td>
                      <span className={`status-badge ${post.status === 'Draft' ? 'draft' : 'published'}`}>
                        {post.status || 'Published'}
                      </span>
                    </td>
                    <td>
                      <span className="table-date">{post.date}</span>
                    </td>
                    <td>{post.views || 0}</td>
                    <td>{post.comments?.length || 0}</td>
                    <td>
                      <div className="table-actions">
                        <button className="btn btn-secondary action-icon-btn" onClick={() => onEdit(post)} title="Edit Article">
                          <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2.5" strokeLinecap="round" strokeLinejoin="round">
                            <path d="M12 20h9"></path>
                            <path d="M16.5 3.5a2.121 2.121 0 0 1 3 3L7 19l-4 1 1-4L16.5 3.5z"></path>
                          </svg>
                        </button>
                        <button className="btn btn-danger action-icon-btn" onClick={() => onDelete(post.id)} title="Delete Article">
                          <svg width="15" height="15" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2.5" strokeLinecap="round" strokeLinejoin="round">
                            <polyline points="3 6 5 6 21 6"></polyline>
                            <path d="M19 6v14a2 2 0 0 1-2 2H7a2 2 0 0 1-2-2V6m3 0V4a2 2 0 0 1 2-2h4a2 2 0 0 1 2 2v2"></path>
                          </svg>
                        </button>
                      </div>
                    </td>
                  </tr>
                ))}
              </tbody>
            </table>
          </div>
        ) : (
          <div className="empty-table-state">
            <p>No blog posts found. Get started by writing your first article!</p>
            <button className="btn btn-primary" onClick={onCreateNew} style={{ marginTop: '1rem' }}>
              Create a Blog Post
            </button>
          </div>
        )}
      </section>
    </div>
  );
}

export default Dashboard;
