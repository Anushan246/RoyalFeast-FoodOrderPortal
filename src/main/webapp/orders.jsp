<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<%@ page import="models.*" %>
<%@ page import="dao.*" %>
<%@ page import="java.text.SimpleDateFormat" %>
<!DOCTYPE html>
<html>
<head>
    <title>RoyalFeast - My Orders</title>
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
        
        OrderDAO orderDAO = new OrderDAO();
        List<Order> orders = orderDAO.getOrdersByUserId(user.getId());
        SimpleDateFormat dateFormat = new SimpleDateFormat("dd MMM yyyy, hh:mm a");
    %>
    
    <header class="header">
        <div class="nav-container">
            <div class="logo">
                <i class="fas fa-utensils"></i>
                <span>RoyalFeast</span>
            </div>
            <nav class="nav">
                <a href="index.jsp"><i class="fas fa-home"></i> Home</a>
                <a href="menu.jsp"><i class="fas fa-utensils"></i> Menu</a>
                <a href="cart.jsp"><i class="fas fa-shopping-cart"></i> Cart</a>
                <a href="orders.jsp" class="active"><i class="fas fa-list"></i> Orders</a>
                <a href="profile.jsp"><i class="fas fa-user"></i> Profile</a>
                <a href="logout.jsp"><i class="fas fa-sign-out-alt"></i> Logout</a>
            </nav>
        </div>
    </header>

        <main class="main-content">
            <div class="orders-container">
                <h1><i class="fas fa-list"></i> My Orders</h1>
                
                <% if (orders.isEmpty()) { %>
                    <div class="empty-orders">
                        <i class="fas fa-shopping-bag"></i>
                        <h2>No orders yet</h2>
                        <p>Start ordering delicious food to see your order history here!</p>
                        <a href="menu.jsp" class="btn btn-primary">Browse Menu</a>
                </div>
                <% } else { %>
                    <div class="orders-list">
                        <% for (Order order : orders) { %>
                    <div class="order-card">
                        <div class="order-header">
                            <div class="order-info">
                                        <h3>Order #<%= order.getId() %></h3>
                                        <p class="order-date"><%= dateFormat.format(order.getDateTime()) %></p>
                            </div>
                                    <div class="order-status">
                                        <span class="status-badge status-<%= order.getStatus() %>">
                                            <%= order.getStatus().toUpperCase() %>
                                        </span>
                            </div>
                        </div>
                                
                        <div class="order-items">
                                    <% for (OrderItem item : order.getItems()) { %>
                            <div class="order-item">
                                            <div class="item-info">
                                                <h4><%= item.getFoodName() %></h4>
                                                <p>Quantity: <%= item.getQuantity() %></p>
                                            </div>
                                            <div class="item-price">
                                                ₹<%= String.format("%.2f", item.getPrice() * item.getQuantity()) %>
                                </div>
                            </div>
                                    <% } %>
                    </div>

                                <div class="order-footer">
                            <div class="order-total">
                                        <span>Total:</span>
                                        <span class="total-amount">₹<%= String.format("%.2f", order.getTotalAmount()) %></span>
                            </div>
                                    <div class="order-details">
                                        <p><strong>Payment:</strong> <%= order.getPaymentMethod() %></p>
                                        <p><strong>Delivery Address:</strong> <%= order.getDeliveryAddress() %></p>
                        </div>
                                    <div class="order-actions">
                                        <button class="btn btn-secondary" onclick="viewOrderDetails(<%= order.getId() %>)">
                                            <i class="fas fa-eye"></i> View Details
                                        </button>
                                        <% if ("delivered".equals(order.getStatus()) || "cancelled".equals(order.getStatus())) { %>
                                            <button class="btn btn-primary" onclick="reorder(<%= order.getId() %>)">
                                                <i class="fas fa-redo"></i> Reorder
                                            </button>
                                        <% } %>
                                        <% if ("pending".equals(order.getStatus())) { %>
                                            <button class="btn btn-danger" onclick="cancelOrder(<%= order.getId() %>)">
                                                <i class="fas fa-times"></i> Cancel Order
                                            </button>
                                        <% } %>
                                    </div>
                                </div>
                            </div>
                        <% } %>
                    </div>
                <% } %>
            </div>
        </main>
        </div>
    
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #f8f9fa, #e9ecef);
            min-height: 100vh;
        }
        
        /* Header Styles */
        .header {
            background: linear-gradient(135deg, #2c3e50, #34495e);
            padding: 15px 0;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
            position: sticky;
            top: 0;
            z-index: 1000;
        }
        
        .nav-container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        
        .logo {
            display: flex;
            align-items: center;
            gap: 12px;
            color: white;
            font-size: 24px;
            font-weight: bold;
        }
        
        .logo i {
            font-size: 32px;
            color: #4CAF50;
            animation: logo-bounce 2s infinite;
        }
        
        @keyframes logo-bounce {
            0%, 100% { transform: translateY(0); }
            50% { transform: translateY(-5px); }
        }
        
        .nav {
            display: flex;
            gap: 20px;
            align-items: center;
            flex-wrap: wrap;
            justify-content: center;
        }
        
        .nav a {
            color: white;
            text-decoration: none;
            font-weight: 600;
            padding: 12px 18px;
            border-radius: 10px;
            transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
            position: relative;
            overflow: hidden;
            display: flex;
            align-items: center;
            gap: 8px;
            min-width: 120px;
            justify-content: center;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
        }
        
        .nav a::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(255,255,255,0.1), transparent);
            transition: left 0.5s;
        }
        
        .nav a:hover::before {
            left: 100%;
        }
        
        .nav a:hover {
            background: linear-gradient(135deg, rgba(255,255,255,0.15), rgba(255,255,255,0.1));
            transform: translateY(-3px) scale(1.05);
            box-shadow: 0 6px 20px rgba(0,0,0,0.25);
            border-radius: 12px;
        }
        
        .nav a.active {
            background: linear-gradient(135deg, #4CAF50, #45a049, #66bb6a);
            box-shadow: 0 4px 15px rgba(76, 175, 80, 0.4);
            animation: active-pulse 2s infinite;
        }
        
        @keyframes active-pulse {
            0%, 100% { box-shadow: 0 4px 15px rgba(76, 175, 80, 0.4); }
            50% { box-shadow: 0 4px 20px rgba(76, 175, 80, 0.6); }
        }
        
        .nav a.active:hover {
            background: linear-gradient(135deg, #45a049, #3d8b40, #4CAF50);
            transform: translateY(-3px) scale(1.08);
            box-shadow: 0 8px 25px rgba(76, 175, 80, 0.5);
            border-radius: 15px;
        }
        
        .nav a i {
            font-size: 16px;
            transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
            position: relative;
        }
        
        .nav a:hover i {
            transform: scale(1.3) rotate(8deg);
            color: #4CAF50;
        }
        
        .nav a.active i {
            animation: icon-pulse 2s infinite;
            color: white;
        }
        
        @keyframes icon-pulse {
            0%, 100% { transform: scale(1); }
            50% { transform: scale(1.2); }
        }
        
        .nav a:active {
            transform: translateY(-1px) scale(0.98);
            transition: all 0.1s ease;
        }
        
        /* Main Content Styles */
        .main-content {
            background: linear-gradient(135deg, #f8f9fa, #e9ecef);
            min-height: calc(100vh - 80px);
            padding: 40px 0;
        }
        
        .orders-container {
            max-width: 1000px;
            margin: 0 auto;
            padding: 20px;
        }
        
        .orders-container h1 {
            color: #333;
            margin-bottom: 30px;
            display: flex;
            align-items: center;
            gap: 10px;
        }
        
        .empty-orders {
            text-align: center;
            padding: 60px 20px;
        }
        
        .empty-orders i {
            font-size: 80px;
            color: #ccc;
            margin-bottom: 20px;
        }
        
        .empty-orders h2 {
            color: #666;
            margin-bottom: 10px;
        }
        
        .empty-orders p {
            color: #999;
            margin-bottom: 30px;
        }
        
        .orders-list {
            display: flex;
            flex-direction: column;
            gap: 20px;
        }
        
        .order-card {
            background: white;
            border-radius: 12px;
            padding: 25px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        
        .order-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
            padding-bottom: 15px;
            border-bottom: 2px solid #f0f0f0;
        }
        
        .order-info h3 {
            color: #333;
            margin-bottom: 5px;
        }
        
        .order-date {
            color: #666;
            font-size: 14px;
        }
        
        .status-badge {
            padding: 6px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: bold;
            text-transform: uppercase;
        }
        
        .order-items {
            margin-bottom: 20px;
        }
        
        .order-item {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 10px 0;
            border-bottom: 1px solid #f0f0f0;
        }
        
        .order-item:last-child {
            border-bottom: none;
        }
        
        .item-info h4 {
            color: #333;
            margin-bottom: 5px;
        }
        
        .item-info p {
            color: #666;
            font-size: 14px;
        }
        
        .item-price {
            color: #4CAF50;
            font-weight: bold;
        }
        
        .order-footer {
            border-top: 2px solid #f0f0f0;
            padding-top: 20px;
        }
        
        .order-total {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 15px;
            font-size: 18px;
            font-weight: bold;
        }
        
        .total-amount {
            color: #4CAF50;
        }
        
        .order-details p {
            color: #666;
            margin-bottom: 5px;
            font-size: 14px;
        }
        
        .order-actions {
            display: flex;
            gap: 10px;
            margin-top: 20px;
            justify-content: flex-end;
            align-items: center;
            flex-wrap: wrap;
        }
        
        .order-actions .btn {
            padding: 8px 16px;
            border: none;
            border-radius: 6px;
            font-size: 14px;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            gap: 6px;
            text-decoration: none;
            min-width: 120px;
            justify-content: center;
        }
        
        .order-actions .btn-secondary {
            background-color: #6c757d;
            color: white;
        }
        
        .order-actions .btn-secondary:hover {
            background-color: #5a6268;
            transform: translateY(-1px);
        }
        
        .order-actions .btn-primary {
            background-color: #4CAF50;
            color: white;
        }
        
        .order-actions .btn-primary:hover {
            background-color: #45a049;
            transform: translateY(-1px);
        }
        
        .order-actions .btn-danger {
            background-color: #dc3545;
            color: white;
        }
        
        .order-actions .btn-danger:hover {
            background-color: #c82333;
            transform: translateY(-1px);
        }
        
        @media (max-width: 768px) {
            .nav-container {
                flex-direction: column;
                gap: 15px;
                padding: 10px 15px;
            }
            
            .logo {
                font-size: 20px;
            }
            
            .logo i {
                font-size: 28px;
            }
            
            .nav {
                gap: 15px;
                flex-wrap: wrap;
                justify-content: center;
            }
            
            .nav a {
                padding: 8px 12px;
                font-size: 14px;
            }
            
            .order-header {
                flex-direction: column;
                align-items: flex-start;
                gap: 10px;
            }
            
            .order-item {
                flex-direction: column;
                align-items: flex-start;
                gap: 5px;
            }
            
            .order-actions {
                justify-content: center;
                margin-top: 15px;
            }
            
            .order-actions .btn {
                min-width: 100px;
                padding: 10px 12px;
                font-size: 13px;
            }
        }
    </style>
    
    <script>
        function viewOrderDetails(orderId) {
            // You can implement a modal or redirect to a detailed view page
            alert('Viewing details for Order #' + orderId);
            // window.location.href = 'order-details.jsp?orderId=' + orderId;
        }
        
        function reorder(orderId) {
            if (confirm('Would you like to reorder the items from Order #' + orderId + '?')) {
                // Implement reorder functionality
                alert('Adding items from Order #' + orderId + ' to cart...');
                // You can make an AJAX call to add items to cart
            }
        }
        
        function cancelOrder(orderId) {
            if (confirm('Are you sure you want to cancel Order #' + orderId + '?')) {
                // Implement cancel order functionality
                alert('Cancelling Order #' + orderId + '...');
                // You can make an AJAX call to cancel the order
            }
        }
    </script>
</body>
</html>