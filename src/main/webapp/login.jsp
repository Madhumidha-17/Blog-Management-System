<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Blogify | Login</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
    <style>
        .password-input-wrapper {
            position: relative;
        }
        .toggle-password-btn {
            position: absolute;
            right: 1rem;
            top: 50%;
            transform: translateY(-50%);
            background: transparent;
            border: 0;
            padding: 0;
            color: var(--text-muted);
            cursor: pointer;
            display: flex;
        }
    </style>
</head>
<body style="min-height: 100vh; display: flex; align-items: center; justify-content: center;">
    <div class="auth-container glass-panel animate-fade-in">
        <h2 class="auth-title">Welcome Back</h2>
        
        <c:if test="${not empty error}">
            <div style="background-color: rgba(239, 68, 68, 0.1); color: var(--color-danger); padding: 0.75rem 1rem; border-radius: var(--radius-sm); font-size: 0.88rem; margin-bottom: 1.5rem; text-align: center; border: 1px solid rgba(239, 68, 68, 0.2);">
                ${error}
            </div>
        </c:if>

        <form action="login" method="post">
            <div class="form-group">
                <label htmlFor="email">Email Address</label>
                <input type="email" id="email" name="email" placeholder="you@example.com" required>
            </div>
            
            <div class="form-group">
                <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 0.5rem;">
                    <label htmlFor="login-password" style="margin-bottom: 0;">Password</label>
                    <a href="#" style="font-size: 0.8rem; color: var(--color-primary); text-decoration: none;">Forgot password?</a>
                </div>
                <div class="password-input-wrapper">
                    <input type="password" id="login-password" name="password" placeholder="Enter password" required>
                    <button type="button" class="toggle-password-btn" onclick="togglePasswordVisibility('login-password')">
                        <!-- Eye icon -->
                        <svg id="eye-icon-login-password" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <path d="M1 12s4-8 11-8 11 8 11 8-3 8-10 8-11-8-11-8z"></path>
                            <circle cx="12" cy="12" r="3"></circle>
                        </svg>
                    </button>
                </div>
            </div>

            <div style="display: flex; align-items: center; gap: 8px; margin-bottom: 1.5rem; font-size: 0.85rem; color: var(--text-secondary);">
                <input type="checkbox" id="rememberMe" name="rememberMe" style="width: auto; cursor: pointer;">
                <label htmlFor="rememberMe" style="margin: 0; cursor: pointer;">Remember me on this device</label>
            </div>

            <div class="form-actions">
                <button type="submit" class="btn btn-primary">Sign In</button>
            </div>
        </form>

        <div class="auth-switch">
            Don't have an account? <a href="${pageContext.request.contextPath}/register">Register here</a>
        </div>
        
        <div style="text-align: center; margin-top: 1.5rem;">
            <a href="${pageContext.request.contextPath}/home" style="font-size: 0.88rem; color: var(--text-muted); text-decoration: none;">&larr; Back to Feed</a>
        </div>
    </div>

    <script>
        function togglePasswordVisibility(fieldId) {
            const input = document.getElementById(fieldId);
            const icon = document.getElementById('eye-icon-' + fieldId);
            if (input && input.type === 'password') {
                input.type = 'text';
                icon.innerHTML = `
                    <line x1="1" y1="1" x2="23" y2="23"></line>
                    <path d="M9 9a3 3 0 1 1-6 0 3 3 0 0 1 6 0z"></path>
                    <path d="M17.06 17.06A8.55 8.55 0 0 1 12 19c-7 0-11-8-11-8a18.5 18.5 0 0 1 4.18-5.18M9.54 9.54a3 3 0 0 0 4.24 4.24"></path>
                    <path d="M10.47 10.47A3 3 0 0 0 12 12c.56 0 1.1-.15 1.57-.42"></path>
                    <path d="M22.9 12c-.1.2-3.1 7-10.9 7-1.4 0-2.8-.2-4.1-.7m-3.2-3.2A11.1 11.1 0 0 1 2 12a18.5 18.5 0 0 1 20.9 0c-.5.5-2.2 2.2-4.7 3.5"></path>
                `;
            } else if (input) {
                input.type = 'password';
                icon.innerHTML = `
                    <path d="M1 12s4-8 11-8 11 8 11 8-3 8-10 8-11-8-11-8z"></path>
                    <circle cx="12" cy="12" r="3"></circle>
                `;
            }
        }
    </script>
    <script src="${pageContext.request.contextPath}/assets/js/main.js"></script>
</body>
</html>
