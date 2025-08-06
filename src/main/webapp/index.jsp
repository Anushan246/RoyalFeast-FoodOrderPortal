<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // Check if user is logged in
    String userName = (String) session.getAttribute("userName");
    String userRole = (String) session.getAttribute("userRole");
    boolean isLoggedIn = userName != null;
%>
<!DOCTYPE html>
<html>
<head>
    <title>RoyalFeast - Premium Food Ordering</title>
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
                    <li><a href="index.jsp" class="active">Home</a></li>
                    <li><a href="menu.jsp">Menu</a></li>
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
                    <input type="text" placeholder="Search dishes...">
                    <i class="fas fa-search"></i>
                </div>
                <div class="cart-icon" onclick="location.href='cart.jsp'">
                    <i class="fas fa-shopping-cart"></i>
                    <span class="cart-count" id="cartCount">0</span>
                </div>
                <div class="user-menu">
                    <i class="fas fa-user"></i>
                    <div class="dropdown">
                        <% if (isLoggedIn) { %>
                            <span class="user-name">Welcome, <%= userName %></span>
                            <a href="profile.jsp">Profile</a>
                            <a href="logout.jsp">Logout</a>
                        <% } else { %>
                            <a href="login.jsp">Login</a>
                            <a href="register.jsp">Register</a>
                        <% } %>
                    </div>
                </div>
            </div>
        </div>
    </header>

    <!-- Hero Section -->
    <section class="hero">
        <div class="hero-content">
            <div class="hero-badge">Chef's Special</div>
            <h1 class="hero-title">Freshness in every bite</h1>
            <p class="hero-description">
                Discover the finest restaurants and cuisines from around the world. 
                From traditional favorites to innovative creations, we bring you 
                the best dining experience right to your doorstep.
            </p>
            <div class="hero-buttons">
                <button class="cta-button primary" onclick="location.href='menu.jsp'">
                    <i class="fas fa-utensils"></i> Explore Menu
                </button>
                <button class="cta-button secondary" onclick="location.href='cart.jsp'">
                    <i class="fas fa-shopping-cart"></i> View Cart
                </button>
            </div>
        </div>
        <div class="hero-image">
            <img src="https://images.unsplash.com/photo-1567620905732-2d1ec7ab7445?w=500&h=400&fit=crop" alt="Delicious Food">
        </div>
    </section>

    <!-- Featured Categories -->
    <section class="categories-section">
        <div class="container">
            <h2 class="section-title">Popular Categories</h2>
            <div class="categories-grid">
                <div class="category-card" onclick="location.href='menu.jsp?category=Biryani'">
                    <img src="https://images.unsplash.com/photo-1563379091339-03b21ab4a4f8?w=300&h=200&fit=crop" alt="Biryani">
                    <h3>Biryani</h3>
                    <p>20+ Dishes</p>
                </div>
                <div class="category-card" onclick="location.href='menu.jsp?category=North Indian'">
                    <img src="https://images.unsplash.com/photo-1565557623262-b51c2513a641?w=300&h=200&fit=crop" alt="North Indian">
                    <h3>North Indian</h3>
                    <p>15+ Dishes</p>
                </div>
                <div class="category-card" onclick="location.href='menu.jsp?category=South Indian'">
                    <img src="https://images.unsplash.com/photo-1589302168068-964664d93dc0?w=300&h=200&fit=crop" alt="South Indian">
                    <h3>South Indian</h3>
                    <p>12+ Dishes</p>
                </div>
                <div class="category-card" onclick="location.href='menu.jsp?category=Italian'">
                    <img src="https://images.unsplash.com/photo-1574071318508-1cdbab80d002?w=300&h=200&fit=crop" alt="Italian">
                    <h3>Italian</h3>
                    <p>18+ Dishes</p>
                </div>
            </div>
        </div>
    </section>

    <!-- Featured Dishes -->
    <section class="featured-section">
        <div class="container">
            <h2 class="section-title">Featured Dishes</h2>
            <div class="dishes-grid">
                <div class="dish-card">
                    <div class="dish-image">
                        <img src="https://images.unsplash.com/photo-1565557623262-b51c2513a641?w=300&h=200&fit=crop" alt="Butter Chicken">
                        <div class="dish-badge">Popular</div>
                    </div>
                    <div class="dish-content">
                        <h3>Butter Chicken</h3>
                        <p>Creamy, rich and flavorful Indian curry</p>
                        <div class="dish-meta">
                            <span class="price">₹280</span>
                            <div class="rating">
                                <i class="fas fa-star"></i>
                                <span>4.8</span>
                            </div>
                        </div>
                        <button class="add-to-cart-btn" onclick="addToCart(1, 'Butter Chicken', 280, 'https://images.unsplash.com/photo-1565557623262-b51c2513a641?w=300&h=200&fit=crop')">
                            <i class="fas fa-plus"></i> Add to Cart
                        </button>
                    </div>
                </div>
                <div class="dish-card">
                    <div class="dish-image">
                        <img src="https://images.unsplash.com/photo-1563379091339-03b21ab4a4f8?w=300&h=200&fit=crop" alt="Hyderabadi Biryani">
                        <div class="dish-badge">Chef's Choice</div>
                    </div>
                    <div class="dish-content">
                        <h3>Hyderabadi Biryani</h3>
                        <p>Aromatic basmati rice with tender meat and spices</p>
                        <div class="dish-meta">
                            <span class="price">₹250</span>
                            <div class="rating">
                                <i class="fas fa-star"></i>
                                <span>4.9</span>
                            </div>
                        </div>
                        <button class="add-to-cart-btn" onclick="addToCart(2, 'Hyderabadi Biryani', 250, 'https://images.unsplash.com/photo-1563379091339-03b21ab4a4f8?w=300&h=200&fit=crop')">
                            <i class="fas fa-plus"></i> Add to Cart
                        </button>
                    </div>
                </div>
                <div class="dish-card">
                    <div class="dish-image">
                        <img src="https://images.unsplash.com/photo-1574071318508-1cdbab80d002?w=300&h=200&fit=crop" alt="Pizza Margherita">
                        <div class="dish-badge">New</div>
                    </div>
                    <div class="dish-content">
                        <h3>Pizza Margherita</h3>
                        <p>Classic Italian pizza with mozzarella and basil</p>
                        <div class="dish-meta">
                            <span class="price">₹350</span>
                            <div class="rating">
                                <i class="fas fa-star"></i>
                                <span>4.6</span>
                            </div>
                        </div>
                        <button class="add-to-cart-btn" onclick="addToCart(3, 'Pizza Margherita', 350, 'https://images.unsplash.com/photo-1574071318508-1cdbab80d002?w=300&h=200&fit=crop')">
                            <i class="fas fa-plus"></i> Add to Cart
                        </button>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Footer -->
    <footer class="footer">
        <div class="container">
            <div class="footer-content">
                <div class="footer-section">
                    <h3>RoyalFeast</h3>
                    <p>Premium food ordering platform</p>
                    <div class="social-links">
                        <a href="#"><i class="fab fa-facebook"></i></a>
                        <a href="#"><i class="fab fa-twitter"></i></a>
                        <a href="#"><i class="fab fa-instagram"></i></a>
                    </div>
                </div>
                <div class="footer-section">
                    <h4>Quick Links</h4>
                    <ul>
                        <li><a href="index.jsp">Home</a></li>
                        <li><a href="menu.jsp">Menu</a></li>
                        <li><a href="about.jsp">About</a></li>
                        <li><a href="contact.jsp">Contact</a></li>
                    </ul>
                </div>
                <div class="footer-section">
                    <h4>Contact Info</h4>
                    <p><i class="fas fa-phone"></i> +91 98765 43210</p>
                    <p><i class="fas fa-envelope"></i> info@royalfeast.com</p>
                    <p><i class="fas fa-map-marker-alt"></i> Bangalore, India</p>
                </div>
                <div class="footer-section">
                    <h4>Opening Hours</h4>
                    <p>Monday - Friday: 9 AM - 11 PM</p>
                    <p>Saturday - Sunday: 10 AM - 12 AM</p>
                </div>
            </div>
            <div class="footer-bottom">
                <p>&copy; 2025 RoyalFeast. All rights reserved.</p>
            </div>
        </div>
    </footer>

    <script src="assets/js/main.js"></script>
</body>
</html>