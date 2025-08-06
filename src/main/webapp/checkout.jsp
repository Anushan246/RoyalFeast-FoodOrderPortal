<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<%@ page import="models.*" %>
<!DOCTYPE html>
<html>
<head>
    <title>RoyalFeast - Checkout</title>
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
        if (cartItems == null || cartItems.isEmpty()) {
            response.sendRedirect("cart.jsp");
            return;
        }
        
        double subtotal = 0;
        for (OrderItem item : cartItems) {
            subtotal += item.getPrice() * item.getQuantity();
        }
        double deliveryFee = 40.0;
        double total = subtotal + deliveryFee;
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
                    <li><a href="cart.jsp">Cart</a></li>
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
    
    <!-- Checkout Banner -->
    <section class="menu-banner">
        <div class="container">
            <h1><i class="fas fa-credit-card"></i> Checkout</h1>
            <p>Complete your order with delivery and payment details</p>
        </div>
    </section>
    
    <main class="main-content">
        <div class="container">
            <div class="checkout-container">
                <% if (request.getAttribute("error") != null) { %>
                    <div class="error-message">
                        <i class="fas fa-exclamation-triangle"></i>
                        <%= request.getAttribute("error") %>
                    </div>
                <% } %>
                
                <div class="checkout-content">
                    <div class="checkout-form">
                        <h2><i class="fas fa-shipping-fast"></i> Delivery Information</h2>
                        <form action="CheckoutServlet" method="post" id="checkoutForm">
                            <div class="form-group">
                                <label for="customerName">
                                    <i class="fas fa-user"></i> Full Name *
                                </label>
                                <input type="text" id="customerName" name="customerName" value="<%= user.getName() %>" required>
                            </div>
                            
                            <div class="form-group">
                                <label for="customerPhone">
                                    <i class="fas fa-phone"></i> Mobile Number *
                                </label>
                                <input type="tel" id="customerPhone" name="customerPhone" value="<%= user.getPhone() %>" required>
                            </div>
                            
                            <div class="form-group">
                                <label for="deliveryAddress">
                                    <i class="fas fa-map-marker-alt"></i> Delivery Address *
                                </label>
                                <textarea id="deliveryAddress" name="deliveryAddress" rows="4" placeholder="Enter your complete delivery address" required></textarea>
                            </div>
                            
                            <div class="form-group">
                                <label for="paymentMethod">
                                    <i class="fas fa-credit-card"></i> Payment Method *
                                </label>
                                <select id="paymentMethod" name="paymentMethod" required>
                                    <option value="">Select payment method</option>
                                    <option value="COD">Cash on Delivery (COD)</option>
                                    <option value="UPI">UPI</option>
                                    <option value="Card">Credit/Debit Card</option>
                                </select>
                            </div>
                            
                            <div class="checkout-actions">
                                <a href="cart.jsp" class="btn btn-secondary">
                                    <i class="fas fa-arrow-left"></i> Back to Cart
                                </a>
                                <button type="submit" class="btn btn-primary">
                                    <i class="fas fa-check"></i> Place Order
                                </button>
                            </div>
                        </form>
                    </div>
                    
                    <div class="order-summary">
                        <h2><i class="fas fa-receipt"></i> Order Summary</h2>
                        <div class="order-items">
                            <% for (OrderItem item : cartItems) { %>
                                <div class="order-item">
                                    <div class="item-details">
                                        <h4><%= item.getFoodName() %></h4>
                                        <p>Quantity: <%= item.getQuantity() %></p>
                                    </div>
                                    <div class="item-price">
                                        ₹<%= String.format("%.2f", item.getPrice() * item.getQuantity()) %>
                                    </div>
                                </div>
                            <% } %>
                        </div>
                        
                        <div class="order-totals">
                            <div class="total-item">
                                <span>Subtotal:</span>
                                <span>₹<%= String.format("%.2f", subtotal) %></span>
                            </div>
                            <div class="total-item">
                                <span>Delivery Fee:</span>
                                <span>₹<%= String.format("%.2f", deliveryFee) %></span>
                            </div>
                            <div class="total-item final-total">
                                <span>Total:</span>
                                <span>₹<%= String.format("%.2f", total) %></span>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </main>
    
    <!-- Footer -->
    <footer class="footer">
        <div class="container">
            <p>&copy; 2025 RoyalFeast. All rights reserved.</p>
        </div>
    </footer>
    
    <script>
        // Form validation
        document.getElementById('checkoutForm').addEventListener('submit', function(e) {
            const customerName = document.getElementById('customerName').value.trim();
            const customerPhone = document.getElementById('customerPhone').value.trim();
            const deliveryAddress = document.getElementById('deliveryAddress').value.trim();
            const paymentMethod = document.getElementById('paymentMethod').value;
            
            if (!customerName || !customerPhone || !deliveryAddress || !paymentMethod) {
                e.preventDefault();
                showError('Please fill in all required fields');
                return false;
            }
            
            // Phone number validation
            const phoneRegex = /^[0-9]{10}$/;
            if (!phoneRegex.test(customerPhone)) {
                e.preventDefault();
                showError('Please enter a valid 10-digit phone number');
                return false;
            }
            
            // Show loading state
            const submitBtn = this.querySelector('button[type="submit"]');
            submitBtn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Processing...';
            submitBtn.disabled = true;
        });
        
        // Phone number formatting
        document.getElementById('customerPhone').addEventListener('input', function() {
            this.value = this.value.replace(/[^0-9]/g, '');
        });
        
        // Add loading effect to buttons
        document.querySelectorAll('.btn').forEach(button => {
            button.addEventListener('click', function() {
                if (!this.disabled) {
                    this.style.opacity = '0.7';
                    this.style.pointerEvents = 'none';
                }
            });
        });
        
        function showError(message) {
            const existingError = document.querySelector('.error-message');
            if (existingError) {
                existingError.remove();
            }
            
            const errorDiv = document.createElement('div');
            errorDiv.className = 'error-message';
            errorDiv.innerHTML = `<i class="fas fa-exclamation-triangle"></i> ${message}`;
            
            const form = document.querySelector('.checkout-form');
            form.insertBefore(errorDiv, form.firstChild);
            
            setTimeout(() => {
                errorDiv.remove();
            }, 5000);
        }
    </script>
</body>
</html> 