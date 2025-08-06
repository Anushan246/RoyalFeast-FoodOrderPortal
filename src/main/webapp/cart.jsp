<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<%@ page import="models.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>RoyalFeast - Cart</title>
    <link rel="stylesheet" href="assets/css/style.css">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
</head>
<body>
    <%
        // Check if user is logged in
        User user = (User) session.getAttribute("user");
        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        @SuppressWarnings("unchecked")
        List<OrderItem> cartItems = (List<OrderItem>) session.getAttribute("cart");
        if (cartItems == null) {
            cartItems = new ArrayList<>();
        }
        
        double total = 0;
        for (OrderItem item : cartItems) {
            total += item.getPrice() * item.getQuantity();
        }
    %>
    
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
                    <li><a href="cart.jsp" class="active">Cart</a></li>
                    <li><a href="orders.jsp">Orders</a></li>
                </ul>
            </nav>
            <div class="user-actions">
                <div class="location-selector">
                    <i class="fas fa-map-marker-alt"></i>
                    <span>Deliver to: <strong>Bangalore</strong></span>
                </div>
                <div class="cart-icon" onclick="location.href='cart.jsp'">
                    <i class="fas fa-shopping-cart"></i>
                    <span class="cart-count" id="cartCount"><%= cartItems.size() %></span>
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
    
    <!-- Cart Banner -->
    <section class="menu-banner">
        <div class="container">
            <h1><i class="fas fa-shopping-cart"></i> Your Cart</h1>
            <p>Review your selected items and proceed to checkout</p>
        </div>
    </section>
    
    <main class="main-content">
        <div class="container">
            <div class="cart-container">
                <% if (cartItems.isEmpty()) { %>
                    <div class="empty-cart">
                        <i class="fas fa-shopping-basket"></i>
                        <h2>Your cart is empty</h2>
                        <p>Add some delicious food items to your cart!</p>
                        <a href="menu.jsp" class="btn btn-primary">
                            <i class="fas fa-utensils"></i> Browse Menu
                        </a>
                    </div>
                <% } else { %>
                    <div class="cart-items">
                        <% for (OrderItem item : cartItems) { %>
                            <div class="cart-item">
                                <div class="item-info">
                                    <h3><%= item.getFoodName() %></h3>
                                    <p class="price">₹<%= String.format("%.2f", item.getPrice()) %></p>
                                </div>
                                <div class="item-actions">
                                    <form action="CartServlet" method="post" class="quantity-form">
                                        <input type="hidden" name="action" value="update">
                                        <input type="hidden" name="foodId" value="<%= item.getFoodId() %>">
                                        <div class="quantity-controls">
                                            <button type="button" class="qty-btn" onclick="updateQuantity(<%= item.getFoodId() %>, -1)">
                                                <i class="fas fa-minus"></i>
                                            </button>
                                            <input type="number" name="quantity" value="<%= item.getQuantity() %>" min="1" class="quantity-input" id="qty-<%= item.getFoodId() %>">
                                            <button type="button" class="qty-btn" onclick="updateQuantity(<%= item.getFoodId() %>, 1)">
                                                <i class="fas fa-plus"></i>
                                            </button>
                                        </div>
                                    </form>
                                    <form action="CartServlet" method="post" class="remove-form">
                                        <input type="hidden" name="action" value="remove">
                                        <input type="hidden" name="foodId" value="<%= item.getFoodId() %>">
                                        <button type="submit" class="btn btn-danger">
                                            <i class="fas fa-trash"></i> Remove
                                        </button>
                                    </form>
                                </div>
                                <div class="item-total">
                                    <p>Total: ₹<%= String.format("%.2f", item.getPrice() * item.getQuantity()) %></p>
                                </div>
                            </div>
                        <% } %>
                    </div>
                    
                    <div class="cart-summary">
                        <div class="summary-item">
                            <span>Subtotal:</span>
                            <span>₹<%= String.format("%.2f", total) %></span>
                        </div>
                        <div class="summary-item">
                            <span>Delivery Fee:</span>
                            <span>₹40.00</span>
                        </div>
                        <div class="summary-item total">
                            <span>Total:</span>
                            <span>₹<%= String.format("%.2f", total + 40) %></span>
                        </div>
                        
                        <div class="cart-actions">
                            <a href="menu.jsp" class="btn btn-secondary">
                                <i class="fas fa-arrow-left"></i> Continue Shopping
                            </a>
                            <a href="checkout.jsp" class="btn btn-primary">
                                <i class="fas fa-credit-card"></i> Proceed to Checkout
                            </a>
                        </div>
                    </div>
                <% } %>
            </div>
        </div>
    </main>
    
    <!-- Footer -->
    <footer class="footer">
        <div class="container">
            <p>&copy; 2024 RoyalFeast. All rights reserved.</p>
        </div>
    </footer>
    
    <script>
        function updateQuantity(foodId, change) {
            const input = document.getElementById('qty-' + foodId);
            let newQuantity = parseInt(input.value) + change;
            if (newQuantity < 1) newQuantity = 1;
            input.value = newQuantity;
            
            // Submit the form
            const form = input.closest('form');
            form.submit();
        }
        
        // Auto-submit quantity changes
        document.querySelectorAll('.quantity-input').forEach(input => {
            input.addEventListener('change', function() {
                this.closest('form').submit();
            });
        });
        
        // Add loading effect to buttons
        document.querySelectorAll('.btn').forEach(button => {
            button.addEventListener('click', function() {
                this.style.opacity = '0.7';
                this.style.pointerEvents = 'none';
            });
        });
    </script>
</body>
</html>