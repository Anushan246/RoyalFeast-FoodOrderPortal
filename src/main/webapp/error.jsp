<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page isErrorPage="true" %>
<!DOCTYPE html>
<html>
<head>
    <title>RoyalFeast - Error</title>
    <link rel="stylesheet" href="assets/css/style.css">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
</head>
<body>
    <!-- Header -->
    <header class="header">
        <div class="nav-container">
            <div class="logo">
                <div class="logo-icon">
                    <i class="fas fa-utensils"></i>
                </div>
                <span class="logo-text">RoyalFeast</span>
            </div>
            <nav>
                <ul class="nav-links">
                    <li><a href="index.jsp">Home</a></li>
                    <li><a href="menu.jsp">Menu</a></li>
                    <li><a href="cart.jsp">Cart</a></li>
                    <li><a href="orders.jsp">Orders</a></li>
                </ul>
            </nav>
        </div>
    </header>

    <main class="main-content">
        <div class="container">
            <div style="text-align: center; padding: 60px 20px;">
                <div style="font-size: 120px; color: #4CAF50; margin-bottom: 20px;">
                    <i class="fas fa-exclamation-triangle"></i>
                </div>
                
                <h1 style="font-size: 36px; color: #333; margin-bottom: 20px;">
                    <% if (response.getStatus() == 404) { %>
                        Page Not Found
                    <% } else if (response.getStatus() == 500) { %>
                        Server Error
                    <% } else { %>
                        Something Went Wrong
                    <% } %>
                </h1>
                
                <p style="font-size: 18px; color: #666; margin-bottom: 40px; max-width: 600px; margin-left: auto; margin-right: auto;">
                    <% if (response.getStatus() == 404) { %>
                        The page you're looking for doesn't exist. It might have been moved or deleted.
                    <% } else if (response.getStatus() == 500) { %>
                        We're experiencing some technical difficulties. Please try again later.
                    <% } else { %>
                        An unexpected error occurred. Please try again or contact support if the problem persists.
                    <% } %>
                </p>
                
                <div style="display: flex; gap: 20px; justify-content: center; flex-wrap: wrap;">
                    <a href="index.jsp" class="btn btn-primary" style="text-decoration: none;">
                        <i class="fas fa-home"></i> Go to Home
                    </a>
                    <a href="menu.jsp" class="btn btn-secondary" style="text-decoration: none;">
                        <i class="fas fa-utensils"></i> Browse Menu
                    </a>
                </div>
                
                <% if (exception != null) { %>
                    <div style="margin-top: 40px; padding: 20px; background: #f8f8f8; border-radius: 8px; text-align: left; max-width: 800px; margin-left: auto; margin-right: auto;">
                        <h3 style="color: #333; margin-bottom: 10px;">Error Details:</h3>
                        <p style="color: #666; font-family: monospace; word-break: break-all;">
                            <%= exception.getMessage() %>
                        </p>
                    </div>
                <% } %>
            </div>
        </div>
    </main>

    <!-- Footer -->
    <footer class="footer">
        <div class="container">
            <p>&copy; 2025 RoyalFeast. All rights reserved.</p>
        </div>
    </footer>
</body>
</html> 