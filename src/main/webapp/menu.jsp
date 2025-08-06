<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>RoyalFeast - Menu</title>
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
                    <li><a href="menu.jsp" class="active">Menu</a></li>
                    <li><a href="cart.jsp">Cart</a></li>
                    <li><a href="orders.jsp">Orders</a></li>
                </ul>
            </nav>
            <div class="user-actions">
                <div class="location-selector">
                    <i class="fas fa-map-marker-alt"></i>
                    <span>Deliver to: <strong>Bangalore</strong></span>
                </div>
                <div class="search-box">
                    <input type="text" placeholder="Search dishes..." id="searchInput">
                    <i class="fas fa-search"></i>
                </div>
                <div class="cart-icon" onclick="location.href='cart.jsp'">
                    <i class="fas fa-shopping-cart"></i>
                    <span class="cart-count" id="cartCount">0</span>
                </div>
                <div class="user-menu">
                    <i class="fas fa-user"></i>
                    <div class="dropdown">
                        <a href="profile.jsp">Profile</a>
                        <a href="logout.jsp">Logout</a>
                    </div>
                </div>
            </div>
        </div>
    </header>

    <!-- Menu Banner -->
    <section class="menu-banner">
        <div class="container">
            <h1>Our Menu</h1>
            <p>Discover delicious dishes from around the world</p>
        </div>
    </section>

    <!-- Category Filter -->
    <section class="category-filter">
        <div class="container">
            <div class="category-buttons">
                <button class="category-btn active" data-category="all">All Dishes</button>
                <button class="category-btn" data-category="Biryani">Biryani</button>
                <button class="category-btn" data-category="North Indian">North Indian</button>
                <button class="category-btn" data-category="South Indian">South Indian</button>
                <button class="category-btn" data-category="Asian">Asian</button>
                <button class="category-btn" data-category="Italian">Italian</button>
                <button class="category-btn" data-category="Dessert">Dessert</button>
            </div>
        </div>
    </section>

    <!-- Menu Grid -->
    <section class="menu-section">
        <div class="container">
            <div class="menu-grid" id="menuGrid">
                <!-- Menu items will be loaded here by JavaScript -->
            </div>
        </div>
    </section>

    <!-- Footer -->
    <footer class="footer">
        <div class="container">
            <p>&copy; 2025 RoyalFeast. All rights reserved.</p>
        </div>
    </footer>

    <script src="assets/js/menu.js"></script>
</body>
</html>