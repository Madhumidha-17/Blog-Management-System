import React, { useState, useEffect } from 'react';
import Navbar from './components/Navbar';
import BlogList from './components/BlogList';
import BlogPost from './components/BlogPost';
import Dashboard from './components/Dashboard';
import PostEditor from './components/PostEditor';

// Beautiful default blogs data
const DEFAULT_BLOGS = [
  {
    id: '1',
    title: 'The Art of Modern CSS: Tailored HSL Colors & Glassmorphism',
    snippet: 'Explore how custom properties, advanced gradients, and glassmorphism are shaping modern web design in 2026.',
    content: `Web design is undergoing a massive revolution. In 2026, we have moved beyond static color palettes and rigid borders into a world of dynamic, organic, and responsive interfaces. Two of the most powerful tools in a modern developer's toolkit are HSL (Hue, Saturation, Lightness) color values and glassmorphism.

### Why HSL is a Game-Changer
Unlike hex codes or RGB values, HSL represents color in a way that is intuitive to humans. 
- **Hue**: The color wheel angle from 0 to 360 (Red is 0, Green is 120, Blue is 240).
- **Saturation**: The purity of the color, from 0% (grayscale) to 100% (full vibrant color).
- **Lightness**: The brightness of the color, from 0% (black) to 100% (white).

By defining color systems in HSL, we can programmatically generate lighter, darker, or more saturated accents simply by adjusting the third value. This makes creating theme switchers (Light/Dark mode) incredibly straightforward.

### The Physics of Glassmorphism
Glassmorphism combines frosted glass textures, semi-transparent layers, and vibrant backdrop filters to create depth in digital spaces. The secret recipe involves:
1. A semi-transparent background color (e.g., \`rgba(255, 255, 255, 0.2)\`).
2. A subtle border that catches the light (\`rgba(255, 255, 255, 0.4)\`).
3. The magic ingredient: \`backdrop-filter: blur(12px)\` to blur elements lying behind.

When combined with smooth transitions and subtle hover elevations, glassmorphism makes web platforms feel tactile, luxury-oriented, and premium.`,
    category: 'Design',
    author: 'Elena Rostova',
    date: '2026-08-10',
    readTime: '4 min read',
    coverImage: 'https://images.unsplash.com/photo-1618005182384-a83a8bd57fbe?w=800&auto=format&fit=crop&q=80',
    views: 342,
    comments: [
      { id: '1-c1', author: 'Madhan', content: 'Incredible breakdown! The HSL color explanation clicked instantly.', date: '2026-08-11' },
      { id: '1-c2', author: 'Sophia', content: 'Love the glassmorphism CSS formulas. Im going to apply them to my portfolio.', date: '2026-08-12' }
    ]
  },
  {
    id: '2',
    title: 'Decoupling Frontend Logic: The Power of SPA State Routers',
    snippet: 'Why simple state-based routing is highly robust for static-site hostings like GitHub Pages, eliminating 404 redirection issues.',
    content: `When building modern single-page applications, developers default to complex routing libraries like React Router. However, when deploying static builds to platforms like GitHub Pages, client-side routing often hits a roadblock: refreshing a route like \`/dashboard\` returns a 404 server error.

### The GitHub Pages 404 Dilemma
Because GitHub Pages searches for a physical directory or file (like \`dashboard.html\` or \`/dashboard/index.html\`), it fails to route it back to your single \`index.html\` entry point. While there are hacks involving custom \`404.html\` files that redirect using session storage, they add complexity and latency.

### The State Router: Elegance in Simplicity
For prototypes, management dashboards, and portfolio systems, a state-based router is often the most robust solution. By using a single piece of global state:
\`\`\`javascript
const [currentPage, setCurrentPage] = useState('home');
\`\`\`
We can conditionally render our components. 

#### Benefits:
- **Zero Configuration**: Deploys flawlessly on any static web server.
- **Micro-Transitions**: Easily animate page-to-page transitions because components mount and unmount in a single React context.
- **State Integrity**: Maintain complex parent states (like filter queries or drafts) even when navigating between screens.

By keeping the routing local to React state, we create applications that feel instantaneous and completely eliminate server-side routing failures.`,
    category: 'Development',
    author: 'Marcus Chen',
    date: '2026-08-12',
    readTime: '6 min read',
    coverImage: 'https://images.unsplash.com/photo-1555066931-4365d14bab8c?w=800&auto=format&fit=crop&q=80',
    views: 218,
    comments: [
      { id: '2-c1', author: 'Ramesh', content: 'So true! Pushing React Router builds to gh-pages is always a hassle. This approach is perfect for prototypes.', date: '2026-08-13' }
    ]
  },
  {
    id: '3',
    title: 'The Blueprint for Premium Typography and Layouts',
    snippet: 'Unlocking readability with ideal line lengths, fluid font scales, and clean semantic structural hierarchies.',
    content: `A website's styling can look gorgeous, but if the content is unreadable, the design fails. Typography is the invisible force that directs readers, keeps them engaged, and converts them. Here is a checklist for setting up premium text layouts:

### 1. The 65-Character Rule
For comfortable reading, a line of text should contain between 45 and 75 characters (including spaces). 65 characters is the sweet spot. Any wider, and the reader's eye struggles to find the start of the next line; any narrower, and the frequent wrapping breaks comprehension.
\`\`\`css
.reading-content {
  max-width: 65ch;
  margin: 0 auto;
}
\`\`\`

### 2. Line Height Ratio
Text size and line-height are tightly coupled. Body text should have a line height of \`1.6\` to \`1.75\`. Headlines, being larger, require tighter line-heights (\`1.2\` to \`1.3\`) to keep them visually cohesive.

### 3. Fluid Typography
Using \`rem\` units combined with viewport units allows text sizes to scale smoothly across phone screens and 4K displays.
\`\`\`css
h1 {
  font-size: clamp(2rem, 4vw + 1rem, 3.5rem);
}
\`\`\`

By respecting the balance between empty space (whitespace) and typographic scale, you elevate an ordinary blog template into an elegant editorial experience.`,
    category: 'Design',
    author: 'Aria Thompson',
    date: '2026-08-14',
    readTime: '3 min read',
    coverImage: 'https://images.unsplash.com/photo-1455390582262-044cdead277a?w=800&auto=format&fit=crop&q=80',
    views: 189,
    comments: []
  }
];

function App() {
  const [blogs, setBlogs] = useState(() => {
    const saved = localStorage.getItem('antigravity_blogs');
    if (saved) {
      try {
        return JSON.parse(saved);
      } catch (e) {
        console.error(e);
      }
    }
    return DEFAULT_BLOGS;
  });

  const [theme, setTheme] = useState(() => {
    return localStorage.getItem('antigravity_theme') || 'dark';
  });

  const [currentPage, setCurrentPage] = useState('home'); // home, post, dashboard, editor
  const [selectedPostId, setSelectedPostId] = useState(null);
  const [editingPost, setEditingPost] = useState(null);
  const [notification, setNotification] = useState(null);

  // Sync blogs to localStorage
  useEffect(() => {
    localStorage.setItem('antigravity_blogs', JSON.stringify(blogs));
  }, [blogs]);

  // Sync theme
  useEffect(() => {
    document.documentElement.setAttribute('data-theme', theme);
    localStorage.setItem('antigravity_theme', theme);
  }, [theme]);

  // Toast notification helper
  const showNotification = (message, type = 'success') => {
    setNotification({ message, type });
    setTimeout(() => {
      setNotification(null);
    }, 4000);
  };

  const handleToggleTheme = () => {
    setTheme(prev => prev === 'light' ? 'dark' : 'light');
  };

  // Add a new blog or update an existing one
  const handleSavePost = (postData) => {
    if (editingPost) {
      // Edit mode
      setBlogs(prev => prev.map(b => b.id === editingPost.id ? { ...b, ...postData } : b));
      showNotification('Blog post updated successfully!');
    } else {
      // Create mode
      const newPost = {
        id: Date.now().toString(),
        views: 0,
        comments: [],
        date: new Date().toISOString().split('T')[0],
        readTime: `${Math.max(1, Math.ceil(postData.content.split(/\s+/).length / 200))} min read`,
        ...postData
      };
      setBlogs(prev => [newPost, ...prev]);
      showNotification('New blog post published successfully!');
    }
    setCurrentPage('dashboard');
    setEditingPost(null);
  };

  // Delete a post
  const handleDeletePost = (id) => {
    if (window.confirm('Are you sure you want to delete this blog post?')) {
      setBlogs(prev => prev.filter(b => b.id !== id));
      showNotification('Blog post deleted successfully.', 'info');
    }
  };

  // Add comment
  const handleAddComment = (postId, commentAuthor, commentContent) => {
    const newComment = {
      id: Date.now().toString(),
      author: commentAuthor,
      content: commentContent,
      date: new Date().toISOString().split('T')[0]
    };
    
    setBlogs(prev => prev.map(b => {
      if (b.id === postId) {
        return {
          ...b,
          comments: [...b.comments, newComment]
        };
      }
      return b;
    }));
    
    showNotification('Comment added successfully!');
  };

  // Select a blog post to view
  const handleViewPost = (id) => {
    // Increment views counter
    setBlogs(prev => prev.map(b => {
      if (b.id === id) {
        return { ...b, views: b.views + 1 };
      }
      return b;
    }));
    setSelectedPostId(id);
    setCurrentPage('post');
    window.scrollTo({ top: 0, behavior: 'smooth' });
  };

  // Trigger editing a post
  const handleEditPost = (post) => {
    setEditingPost(post);
    setCurrentPage('editor');
  };

  // Find currently selected post
  const currentPost = blogs.find(b => b.id === selectedPostId);

  return (
    <div style={{ minHeight: '100vh', display: 'flex', flexDirection: 'column' }}>
      <Navbar 
        currentPage={currentPage} 
        setCurrentPage={(page) => {
          setCurrentPage(page);
          if (page !== 'editor') setEditingPost(null);
        }} 
        theme={theme} 
        onToggleTheme={handleToggleTheme} 
      />

      {/* Notifications */}
      {notification && (
        <div className={`notification ${notification.type} animate-fade-in`}>
          <span>{notification.message}</span>
          <button className="close-btn" onClick={() => setNotification(null)}>&times;</button>
        </div>
      )}

      <main style={{ flex: 1, padding: '2rem 0' }}>
        {currentPage === 'home' && (
          <BlogList blogs={blogs} onViewPost={handleViewPost} />
        )}
        
        {currentPage === 'post' && currentPost && (
          <BlogPost 
            post={currentPost} 
            onBack={() => setCurrentPage('home')} 
            onAddComment={handleAddComment}
          />
        )}

        {currentPage === 'dashboard' && (
          <Dashboard 
            blogs={blogs} 
            onEdit={handleEditPost} 
            onDelete={handleDeletePost}
            onCreateNew={() => {
              setEditingPost(null);
              setCurrentPage('editor');
            }}
            onView={handleViewPost}
          />
        )}

        {currentPage === 'editor' && (
          <PostEditor 
            post={editingPost} 
            onSave={handleSavePost} 
            onCancel={() => {
              setCurrentPage('dashboard');
              setEditingPost(null);
            }} 
          />
        )}
      </main>

      <footer className="footer">
        <div className="container footer-content">
          <p>&copy; 2026 Blogify Premium. Built with passion & Antigravity.</p>
          <div className="footer-links">
            <span onClick={() => setCurrentPage('home')}>Feed</span>
            <span onClick={() => setCurrentPage('dashboard')}>Dashboard</span>
          </div>
        </div>
      </footer>
    </div>
  );
}

export default App;
