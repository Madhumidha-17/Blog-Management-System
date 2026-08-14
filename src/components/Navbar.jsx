import React from 'react';

function Navbar({ currentPage, setCurrentPage, theme, onToggleTheme }) {
  return (
    <header className="navbar glass-panel">
      <div className="container nav-container">
        <div className="brand" onClick={() => setCurrentPage('home')}>
          <svg width="28" height="28" viewBox="0 0 24 24" fill="none" xmlns="http://www.w3.org/2000/svg">
            <path d="M12 2L2 7L12 12L22 7L12 2Z" fill="url(#brand-grad)" />
            <path d="M2 17L12 22L22 17M2 12L12 17L22 12" stroke="url(#brand-grad)" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round" />
            <defs>
              <linearGradient id="brand-grad" x1="2" y1="2" x2="22" y2="22" gradientUnits="userSpaceOnUse">
                <stop stopColor="hsl(236, 72%, 57%)" />
                <stop offset="1" stopColor="hsl(271, 91%, 65%)" />
              </linearGradient>
            </defs>
          </svg>
          <span className="brand-name">Blogify</span>
        </div>

        <nav className="nav-links">
          <button 
            className={`nav-item ${currentPage === 'home' ? 'active' : ''}`}
            onClick={() => setCurrentPage('home')}
          >
            Feed
          </button>
          <button 
            className={`nav-item ${currentPage === 'dashboard' || currentPage === 'editor' ? 'active' : ''}`}
            onClick={() => setCurrentPage('dashboard')}
          >
            Dashboard
          </button>
        </nav>

        <div className="nav-actions">
          <button className="theme-toggle btn-secondary" onClick={onToggleTheme} aria-label="Toggle theme">
            {theme === 'light' ? (
              // Moon Icon
              <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round">
                <path d="M21 12.79A9 9 0 1 1 11.21 3 7 7 0 0 0 21 12.79z"></path>
              </svg>
            ) : (
              // Sun Icon
              <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth="2" strokeLinecap="round" strokeLinejoin="round">
                <circle cx="12" cy="12" r="5"></circle>
                <line x1="12" y1="1" x2="12" y2="3"></line>
                <line x1="12" y1="21" x2="12" y2="23"></line>
                <line x1="4.22" y1="4.22" x2="5.64" y2="5.64"></line>
                <line x1="18.36" y1="18.36" x2="19.78" y2="19.78"></line>
                <line x1="1" y1="12" x2="3" y2="12"></line>
                <line x1="21" y1="12" x2="23" y2="12"></line>
                <line x1="4.22" y1="19.78" x2="5.64" y2="18.36"></line>
                <line x1="18.36" y1="5.64" x2="19.78" y2="4.22"></line>
              </svg>
            )}
          </button>
        </div>
      </div>
    </header>
  );
}

export default Navbar;
