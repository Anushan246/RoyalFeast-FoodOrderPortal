<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>RoyalFeast - Login</title>
    <link rel="stylesheet" href="assets/css/style.css">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
</head>
<body class="login-page">
    <div class="login-container">
        <div class="logo-section">
            <div class="logo-icon">
                <i class="fas fa-utensils"></i>
            </div>
            <h2>Welcome Back</h2>
            <p>Sign in to continue to RoyalFeast</p>
        </div>
        
        <% if (request.getAttribute("error") != null) { %>
            <div class="error-message">
                <%= request.getAttribute("error") %>
            </div>
        <% } %>
        
        <form action="LoginServlet" method="post" class="login-form" id="loginForm">
            <div class="input-group">
                <i class="fas fa-envelope"></i>
                <input type="email" name="email" placeholder="you@yourmail.com" required>
            </div>
            
            <div class="input-group">
                <i class="fas fa-phone"></i>
                <input type="tel" name="phone" placeholder="Phone Number" required>
            </div>
            
            <div class="input-group">
                <i class="fas fa-lock"></i>
                <input type="password" name="password" placeholder="Password" required>
            </div>
            
            <div class="form-options">
                <label>
                    <input type="checkbox" name="remember" id="rememberMe"> Remember me
                </label>
                <a href="#" class="forgot-password">forgot password</a>
            </div>
            
            <button type="submit" class="login-btn">
                Next >
            </button>
        </form>
        
        <div class="register-link">
            <p>Don't have an account? <a href="register.jsp">Sign Up</a></p>
        </div>
    </div>
    
    <div class="login-sidebar">
        <h1>Food website</h1>
        <h3>Login Page</h3>
        <p>Discover the finest restaurants and cuisines</p>
        <div class="trending-badge">
            <i class="fas fa-fire"></i> Trending now
        </div>
        <div class="colorful-icons">
            <div class="icon red"></div>
            <div class="icon green"></div>
            <div class="icon blue"></div>
            <div class="icon orange"></div>
            <div class="icon purple"></div>
        </div>
    </div>

    <script>
        // Load saved credentials if remember me was checked
        document.addEventListener('DOMContentLoaded', function() {
            const savedEmail = localStorage.getItem('savedEmail');
            const savedPhone = localStorage.getItem('savedPhone');
            const rememberMe = localStorage.getItem('rememberMe');
            
            if (savedEmail && rememberMe === 'true') {
                document.querySelector('input[name="email"]').value = savedEmail;
                document.querySelector('input[name="phone"]').value = savedPhone || '';
                document.getElementById('rememberMe').checked = true;
            }
        });

        // Save credentials when form is submitted
        document.getElementById('loginForm').addEventListener('submit', function() {
            const email = document.querySelector('input[name="email"]').value;
            const phone = document.querySelector('input[name="phone"]').value;
            const rememberMe = document.getElementById('rememberMe').checked;
            
            if (rememberMe) {
                localStorage.setItem('savedEmail', email);
                localStorage.setItem('savedPhone', phone);
                localStorage.setItem('rememberMe', 'true');
            } else {
                localStorage.removeItem('savedEmail');
                localStorage.removeItem('savedPhone');
                localStorage.removeItem('rememberMe');
            }
        });
    </script>
</body>
</html>