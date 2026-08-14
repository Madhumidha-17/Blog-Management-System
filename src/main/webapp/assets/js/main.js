document.addEventListener('DOMContentLoaded', () => {
    // Theme Switcher Logic
    const initTheme = () => {
        const currentTheme = localStorage.getItem('blogify_theme') || 'dark';
        document.documentElement.setAttribute('data-theme', currentTheme);
        updateThemeToggleIcon(currentTheme);
    };

    const toggleTheme = () => {
        const currentTheme = document.documentElement.getAttribute('data-theme');
        const newTheme = currentTheme === 'light' ? 'dark' : 'light';
        document.documentElement.setAttribute('data-theme', newTheme);
        localStorage.setItem('blogify_theme', newTheme);
        updateThemeToggleIcon(newTheme);
    };

    const updateThemeToggleIcon = (theme) => {
        const toggleBtn = document.getElementById('theme-toggle-btn');
        if (!toggleBtn) return;
        
        if (theme === 'light') {
            toggleBtn.innerHTML = `
                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <path d="M21 12.79A9 9 0 1 1 11.21 3 7 7 0 0 0 21 12.79z"></path>
                </svg>
            `;
        } else {
            toggleBtn.innerHTML = `
                <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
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
            `;
        }
    };

    const themeBtn = document.getElementById('theme-toggle-btn');
    if (themeBtn) {
        themeBtn.addEventListener('click', toggleTheme);
    }
    initTheme();

    // Password Strength Indicator
    const passwordInput = document.getElementById('register-password');
    const strengthIndicator = document.getElementById('password-strength');
    if (passwordInput && strengthIndicator) {
        passwordInput.addEventListener('input', () => {
            const val = passwordInput.value;
            let strength = 0;
            if (val.length >= 6) strength++;
            if (/[a-z]/.test(val) && /[A-Z]/.test(val)) strength++;
            if (/[0-9]/.test(val)) strength++;
            if (/[^a-zA-Z0-9]/.test(val)) strength++;

            let text = 'Weak';
            let color = '#EF4444';
            if (strength === 2) { text = 'Medium'; color = '#F59E0B'; }
            else if (strength >= 3) { text = 'Strong'; color = '#22C55E'; }

            if (val.length === 0) {
                strengthIndicator.style.display = 'none';
            } else {
                strengthIndicator.style.display = 'block';
                strengthIndicator.textContent = `Strength: ${text}`;
                strengthIndicator.style.color = color;
            }
        });
    }

    // Interactive likes without page refresh
    window.likePost = (id) => {
        fetch(`blog?action=like&id=${id}`)
            .then(res => res.text())
            .then(data => {
                if (data.trim() === 'success') {
                    const counter = document.getElementById(`like-count-${id}`);
                    if (counter) {
                        const current = parseInt(counter.textContent);
                        counter.textContent = current + 1;
                    }
                    showToast('Article liked!');
                }
            })
            .catch(err => console.error(err));
    };

    window.likeComment = (id) => {
        fetch(`blog?action=likeComment&id=${id}`)
            .then(res => res.text())
            .then(data => {
                if (data.trim() === 'success') {
                    const counter = document.getElementById(`comment-likes-${id}`);
                    if (counter) {
                        const current = parseInt(counter.textContent);
                        counter.textContent = current + 1;
                    }
                    showToast('Comment liked!');
                }
            })
            .catch(err => console.error(err));
    };

    // Helper for Toast notification banner
    const showToast = (msg) => {
        const toast = document.createElement('div');
        toast.className = 'toast-alert animate-fade-in';
        toast.textContent = msg;
        document.body.appendChild(toast);
        setTimeout(() => {
            toast.remove();
        }, 3000);
    };

    // Toggle comment reply boxes
    window.toggleReplyBox = (commentId) => {
        const box = document.getElementById(`reply-box-${commentId}`);
        if (box) {
            box.style.display = box.style.display === 'none' ? 'block' : 'none';
        }
    };
});
