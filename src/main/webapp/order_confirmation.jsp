<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*" %>
<%@ page import="models.*" %>
<%@ page import="java.text.SimpleDateFormat" %>
<!DOCTYPE html>
<html>
<head>
    <title>RoyalFeast - Order Confirmation</title>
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
        
        Order order = (Order) request.getAttribute("order");
        if (order == null) {
            response.sendRedirect("index.jsp");
            return;
        }
        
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
    
    <div class="container">
        
        <main class="main-content">
            <div class="confirmation-container">
                <div class="confirmation-header">
                    <div class="success-icon">
                        <i class="fas fa-check-circle"></i>
                    </div>
                    <h1>Thank you, <%= order.getCustomerName() %>!</h1>
                    <p>Your order has been placed successfully.</p>
                </div>
                
                <div class="confirmation-content">
                    <div class="order-details">
                        <h2>Order Details</h2>
                        <div class="detail-item">
                            <span class="label">Order ID:</span>
                            <span class="value">#<%= order.getId() %></span>
                        </div>
                        <div class="detail-item">
                            <span class="label">Order Date:</span>
                            <span class="value"><%= dateFormat.format(order.getDateTime()) %></span>
                        </div>
                        <div class="detail-item">
                            <span class="label">Status:</span>
                            <span class="value status-<%= order.getStatus() %>"><%= order.getStatus().toUpperCase() %></span>
                        </div>
                        <div class="detail-item">
                            <span class="label">Payment Method:</span>
                            <span class="value"><%= order.getPaymentMethod() %></span>
                        </div>
                    </div>
                    
                    <div class="delivery-info">
                        <h2>Delivery Information</h2>
                        <div class="detail-item">
                            <span class="label">Name:</span>
                            <span class="value"><%= order.getCustomerName() %></span>
                        </div>
                        <div class="detail-item">
                            <span class="label">Phone:</span>
                            <span class="value"><%= order.getCustomerPhone() %></span>
                        </div>
                        <div class="detail-item">
                            <span class="label">Address:</span>
                            <span class="value"><%= order.getDeliveryAddress() %></span>
                        </div>
                    </div>
                    
                    <div class="order-summary">
                        <h2>Items Ordered</h2>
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
                        
                        <div class="order-totals">
                            <div class="total-item">
                                <span>Subtotal:</span>
                                <span>₹<%= String.format("%.2f", order.getTotalAmount() - 40) %></span>
                            </div>
                            <div class="total-item">
                                <span>Delivery Fee:</span>
                                <span>₹40.00</span>
                            </div>
                            <div class="total-item final-total">
                                <span>Total:</span>
                                <span>₹<%= String.format("%.2f", order.getTotalAmount()) %></span>
                            </div>
                        </div>
                    </div>
                </div>
                
                <div class="confirmation-actions">
                    <a href="index.jsp" class="btn btn-primary">
                        <i class="fas fa-home"></i> Continue Shopping
                    </a>
                    <a href="orders.jsp" class="btn btn-secondary">
                        <i class="fas fa-list"></i> View All Orders
                    </a>
                    <a href="menu.jsp" class="btn btn-success">
                        <i class="fas fa-utensils"></i> Order More Food
                    </a>
                </div>
                
                <div class="delivery-note">
                    <h3><i class="fas fa-info-circle"></i> What's Next?</h3>
                    <ul>
                        <li>We'll send you an email confirmation with tracking details</li>
                        <li>Your order will be prepared and delivered within 30-45 minutes</li>
                        <li>You can track your order status in the Orders section</li>
                        <li>For any queries, please contact our customer support</li>
                    </ul>
                </div>
            </div>
        </main>
    </div>
    
         <style>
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
             text-decoration: none;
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
             gap: 25px;
             align-items: center;
         }
         
         .nav a {
             color: white;
             text-decoration: none;
             font-weight: 500;
             padding: 10px 16px;
             border-radius: 8px;
             transition: all 0.3s ease;
             position: relative;
             overflow: hidden;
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
             background: rgba(255,255,255,0.1);
             transform: translateY(-2px);
             box-shadow: 0 4px 12px rgba(0,0,0,0.2);
         }
         
         .nav a.active {
             background: linear-gradient(135deg, #4CAF50, #45a049);
             box-shadow: 0 4px 12px rgba(76, 175, 80, 0.3);
         }
         
         .nav a.active:hover {
             background: linear-gradient(135deg, #45a049, #3d8b40);
             transform: translateY(-2px) scale(1.05);
         }
         
         .nav a i {
             margin-right: 6px;
             transition: transform 0.3s ease;
         }
         
         .nav a:hover i {
             transform: scale(1.2) rotate(5deg);
         }
         
         .nav a.active i {
             animation: icon-pulse 2s infinite;
         }
         
         @keyframes icon-pulse {
             0%, 100% { transform: scale(1); }
             50% { transform: scale(1.1); }
         }
         
         /* Main Content Styles */
         .main-content {
             background: linear-gradient(135deg, #f8f9fa, #e9ecef);
             min-height: calc(100vh - 80px);
             padding: 40px 0;
         }
         
         .confirmation-container {
             max-width: 800px;
             margin: 0 auto;
             padding: 20px;
         }
        
        .confirmation-header {
            text-align: center;
            margin-bottom: 40px;
            padding: 30px;
            background: linear-gradient(135deg, #4CAF50, #45a049);
            border-radius: 15px;
            color: white;
        }
        
        .success-icon {
            font-size: 80px;
            margin-bottom: 20px;
            color: #fff;
        }
        
        .confirmation-header h1 {
            font-size: 32px;
            margin-bottom: 10px;
            color: white;
        }
        
        .confirmation-header p {
            font-size: 18px;
            opacity: 0.9;
        }
        
        .confirmation-content {
            background: white;
            border-radius: 12px;
            padding: 30px;
            margin-bottom: 30px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
        }
        
        .order-details, .delivery-info, .order-summary {
            margin-bottom: 30px;
        }
        
        .order-details h2, .delivery-info h2, .order-summary h2 {
            color: #333;
            margin-bottom: 20px;
            padding-bottom: 10px;
            border-bottom: 2px solid #f0f0f0;
        }
        
        .detail-item {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 12px 0;
            border-bottom: 1px solid #f8f8f8;
        }
        
        .detail-item:last-child {
            border-bottom: none;
        }
        
        .label {
            font-weight: 600;
            color: #555;
        }
        
        .value {
            color: #333;
            font-weight: 500;
        }
        
        .status-pending {
            color: #ff9800;
            font-weight: bold;
        }
        
        .status-delivered {
            color: #4CAF50;
            font-weight: bold;
        }
        
        .status-cancelled {
            color: #f44336;
            font-weight: bold;
        }
        
        .order-items {
            margin-bottom: 20px;
        }
        
        .order-item {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 15px 0;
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
            font-size: 16px;
        }
        
        .order-totals {
            border-top: 2px solid #f0f0f0;
            padding-top: 20px;
        }
        
        .total-item {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 8px 0;
            font-size: 16px;
        }
        
        .final-total {
            font-size: 20px;
            font-weight: bold;
            color: #4CAF50;
            border-top: 2px solid #f0f0f0;
            padding-top: 15px;
            margin-top: 10px;
        }
        
        .confirmation-actions {
            display: flex;
            gap: 15px;
            justify-content: center;
            align-items: center;
            margin: 40px 0;
            flex-wrap: wrap;
        }
        
                 .confirmation-actions .btn {
             padding: 14px 28px;
             border: none;
             border-radius: 12px;
             font-size: 16px;
             font-weight: 600;
             cursor: pointer;
             transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
             display: flex;
             align-items: center;
             gap: 10px;
             text-decoration: none;
             min-width: 200px;
             justify-content: center;
             box-shadow: 0 4px 15px rgba(0,0,0,0.15);
             position: relative;
             overflow: hidden;
             text-transform: uppercase;
             letter-spacing: 0.5px;
         }
         
         .confirmation-actions .btn::before {
             content: '';
             position: absolute;
             top: 0;
             left: -100%;
             width: 100%;
             height: 100%;
             background: linear-gradient(90deg, transparent, rgba(255,255,255,0.2), transparent);
             transition: left 0.5s;
         }
         
         .confirmation-actions .btn:hover::before {
             left: 100%;
         }
         
         .confirmation-actions .btn:active {
             transform: translateY(-2px) scale(0.98);
             transition: all 0.1s ease;
         }
         
         .confirmation-actions .btn i {
             transition: transform 0.3s ease;
         }
         
         .confirmation-actions .btn:hover i {
             transform: scale(1.2) rotate(5deg);
         }
        
                 .confirmation-actions .btn-primary {
             background: linear-gradient(135deg, #4CAF50, #45a049, #66bb6a);
             color: white;
             animation: pulse-green 2s infinite;
         }
         
         @keyframes pulse-green {
             0% { box-shadow: 0 4px 15px rgba(76, 175, 80, 0.15); }
             50% { box-shadow: 0 4px 20px rgba(76, 175, 80, 0.25); }
             100% { box-shadow: 0 4px 15px rgba(76, 175, 80, 0.15); }
         }
        
                 .confirmation-actions .btn-primary:hover {
             background: linear-gradient(135deg, #45a049, #3d8b40);
             transform: translateY(-4px) scale(1.05);
             box-shadow: 0 8px 25px rgba(76, 175, 80, 0.4);
             border-radius: 15px;
         }
        
        .confirmation-actions .btn-secondary {
            background: linear-gradient(135deg, #6c757d, #5a6268);
            color: white;
        }
        
                 .confirmation-actions .btn-secondary:hover {
             background: linear-gradient(135deg, #5a6268, #495057);
             transform: translateY(-4px) scale(1.05);
             box-shadow: 0 8px 25px rgba(108, 117, 125, 0.4);
             border-radius: 15px;
         }
        
        .confirmation-actions .btn-success {
            background: linear-gradient(135deg, #28a745, #20c997);
            color: white;
        }
        
                 .confirmation-actions .btn-success:hover {
             background: linear-gradient(135deg, #20c997, #17a2b8);
             transform: translateY(-4px) scale(1.05);
             box-shadow: 0 8px 25px rgba(40, 167, 69, 0.4);
             border-radius: 15px;
         }
        
        .delivery-note {
            background: #f8f9fa;
            border-radius: 12px;
            padding: 25px;
            margin-top: 30px;
            border-left: 4px solid #4CAF50;
        }
        
        .delivery-note h3 {
            color: #333;
            margin-bottom: 15px;
            display: flex;
            align-items: center;
            gap: 10px;
        }
        
        .delivery-note ul {
            list-style: none;
            padding: 0;
        }
        
        .delivery-note li {
            padding: 8px 0;
            color: #555;
            position: relative;
            padding-left: 25px;
        }
        
        .delivery-note li:before {
            content: "✓";
            position: absolute;
            left: 0;
            color: #4CAF50;
            font-weight: bold;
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
             
             .confirmation-container {
                 padding: 15px;
             }
            
            .confirmation-header {
                padding: 20px;
            }
            
            .confirmation-header h1 {
                font-size: 24px;
            }
            
            .confirmation-content {
                padding: 20px;
            }
            
            .confirmation-actions {
                flex-direction: column;
                gap: 12px;
            }
            
            .confirmation-actions .btn {
                min-width: 100%;
                padding: 14px 20px;
            }
            
            .detail-item {
                flex-direction: column;
                align-items: flex-start;
                gap: 5px;
            }
            
            .order-item {
                flex-direction: column;
                align-items: flex-start;
                gap: 8px;
            }
        }
    </style>
</body>
</html> 