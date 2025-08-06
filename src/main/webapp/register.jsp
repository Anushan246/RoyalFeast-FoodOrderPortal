<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>RoyalFeast - Register</title>
    <link rel="stylesheet" href="assets/css/style.css">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
</head>
<body class="register-page">
    <div class="register-container">
        <div class="register-form">
            <div class="logo-section">
                <div class="logo-icon">
                    <i class="fas fa-utensils"></i>
                </div>
                <h2>Create Account</h2>
                <p>Join RoyalFeast for the best dining experience</p>
            </div>
            
            <% if (request.getAttribute("error") != null) { %>
                <div class="error-message">
                    <%= request.getAttribute("error") %>
                </div>
            <% } %>
            
            <form action="RegisterServlet" method="post" class="register-form-content" id="registerForm">
                <div class="input-group">
                    <div class="icon-container">
                        <i class="fas fa-user"></i>
                    </div>
                    <input type="text" name="name" placeholder="Full Name" required>
                </div>
                
                <div class="input-group">
                    <div class="icon-container">
                        <i class="fas fa-envelope"></i>
                    </div>
                    <input type="email" name="email" placeholder="Email Address" required>
                </div>
                
                <div class="input-group">
                    <div class="icon-container">
                        <i class="fas fa-phone"></i>
                    </div>
                    <input type="tel" name="phone" placeholder="Phone Number" required>
                </div>
                
                <div class="input-group">
                    <div class="icon-container">
                        <i class="fas fa-lock"></i>
                    </div>
                    <input type="password" name="password" placeholder="Password" required>
                </div>
                
                <div class="input-group">
                    <div class="icon-container">
                        <i class="fas fa-lock"></i>
                    </div>
                    <input type="password" name="confirmPassword" placeholder="Confirm Password" required>
                </div>
                
                <div class="form-options">
                    <label>
                        <input type="checkbox" name="terms" required> I agree to Terms & Conditions
                    </label>
                </div>
                
                <button type="submit" class="register-btn">
                    <i class="fas fa-user-plus"></i> Create Account
                </button>
            </form>
            
            <div class="login-link">
                <p>Already have an account? <a href="login.jsp">Sign In</a></p>
            </div>
        </div>
        
        <div class="register-sidebar">
            <h1>Join RoyalFeast</h1>
            <h3>Premium Food Experience</h3>
            <p>Get access to exclusive restaurants and special offers</p>
            <div class="benefits">
                <div class="benefit-item">
                    <i class="fas fa-truck"></i>
                    <span>Fast Delivery</span>
                </div>
                <div class="benefit-item">
                    <i class="fas fa-star"></i>
                    <span>Premium Quality</span>
                </div>
                <div class="benefit-item">
                    <i class="fas fa-shield-alt"></i>
                    <span>Secure Payment</span>
                </div>
            </div>
        </div>
    </div>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
        }

        .register-container {
            display: flex;
            max-width: 1200px;
            width: 100%;
            background: white;
            border-radius: 20px;
            box-shadow: 0 20px 40px rgba(0,0,0,0.1);
            overflow: hidden;
        }

        .register-form {
            flex: 1;
            padding: 50px;
            background: white;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
        }

        .logo-section {
            text-align: center;
            margin-bottom: 40px;
            width: 100%;
        }

        .logo-icon {
            width: 80px;
            height: 80px;
            background: linear-gradient(135deg, #4CAF50, #45a049);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 20px;
            animation: logo-bounce 2s infinite;
        }

        @keyframes logo-bounce {
            0%, 100% { transform: translateY(0); }
            50% { transform: translateY(-10px); }
        }

        .logo-icon i {
            font-size: 40px;
            color: white;
        }

        .logo-section h2 {
            font-size: 32px;
            color: #333;
            margin-bottom: 10px;
            font-weight: 700;
        }

        .logo-section p {
            color: #666;
            font-size: 16px;
        }

        .error-message {
            background: #ffebee;
            color: #c62828;
            padding: 15px;
            border-radius: 8px;
            margin-bottom: 20px;
            border-left: 4px solid #c62828;
            font-weight: 500;
        }

        .register-form-content {
            display: flex;
            flex-direction: column;
            gap: 20px;
            width: 100%;
            max-width: 400px;
            align-items: center;
        }

        .input-group {
            position: relative;
            display: flex;
            align-items: center;
            background: #f8f9fa;
            border-radius: 12px;
            padding: 5px 10px;
            transition: all 0.3s ease;
            border: 2px solid transparent;
            width: 100%;
        }

        .input-group:focus-within {
            border-color: #4CAF50;
            background: white;
            box-shadow: 0 0 0 3px rgba(76, 175, 80, 0.1);
        }

        .icon-container {
            position: absolute;
            left: -40px;
            top: 50%;
            transform: translateY(-50%);
            width: 30px;
            height: 30px;
            display: flex;
            align-items: center;
            justify-content: center;
            background: #4CAF50;
            border-radius: 50%;
            z-index: 10;
        }

        .icon-container i {
            color: white;
            font-size: 16px;
        }

        .input-group input {
            flex: 1;
            border: none;
            background: transparent;
            padding: 15px 0;
            font-size: 16px;
            color: #333;
            outline: none;
        }

        .input-group input::placeholder {
            color: #999;
        }

        .form-options {
            display: flex;
            align-items: center;
            gap: 10px;
            margin: 10px 0;
            width: 100%;
            justify-content: center;
        }

        .form-options label {
            display: flex;
            align-items: center;
            gap: 10px;
            color: #555;
            font-size: 14px;
            cursor: pointer;
        }

        .form-options input[type="checkbox"] {
            width: 18px;
            height: 18px;
            accent-color: #4CAF50;
        }

        .register-btn {
            background: linear-gradient(135deg, #4CAF50, #45a049);
            color: white;
            border: none;
            padding: 16px 32px;
            border-radius: 12px;
            font-size: 18px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            margin-top: 20px;
            text-transform: uppercase;
            letter-spacing: 1px;
            width: 100%;
            max-width: 400px;
        }

        .register-btn:hover {
            background: linear-gradient(135deg, #45a049, #3d8b40);
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(76, 175, 80, 0.3);
        }

        .register-btn:active {
            transform: translateY(0);
        }

        .login-link {
            text-align: center;
            margin-top: 30px;
            padding-top: 20px;
            border-top: 1px solid #eee;
            width: 100%;
        }

        .login-link p {
            color: #666;
            font-size: 16px;
        }

        .login-link a {
            color: #4CAF50;
            text-decoration: none;
            font-weight: 600;
            transition: color 0.3s ease;
        }

        .login-link a:hover {
            color: #45a049;
            text-decoration: underline;
        }

        .register-sidebar {
            flex: 1;
            background: linear-gradient(135deg, #4CAF50, #45a049);
            color: white;
            padding: 50px;
            display: flex;
            flex-direction: column;
            justify-content: center;
            position: relative;
            overflow: hidden;
        }

        .register-sidebar::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: url('data:image/svg+xml,<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 100 100"><defs><pattern id="grain" width="100" height="100" patternUnits="userSpaceOnUse"><circle cx="25" cy="25" r="1" fill="white" opacity="0.1"/><circle cx="75" cy="75" r="1" fill="white" opacity="0.1"/><circle cx="50" cy="10" r="0.5" fill="white" opacity="0.1"/><circle cx="10" cy="60" r="0.5" fill="white" opacity="0.1"/><circle cx="90" cy="40" r="0.5" fill="white" opacity="0.1"/></pattern></defs><rect width="100" height="100" fill="url(%23grain)"/></svg>');
        }

        .register-sidebar h1 {
            font-size: 36px;
            margin-bottom: 10px;
            font-weight: 700;
            position: relative;
            z-index: 1;
        }

        .register-sidebar h3 {
            font-size: 24px;
            margin-bottom: 20px;
            opacity: 0.9;
            position: relative;
            z-index: 1;
        }

        .register-sidebar p {
            font-size: 18px;
            margin-bottom: 40px;
            opacity: 0.8;
            line-height: 1.6;
            position: relative;
            z-index: 1;
        }

        .benefits {
            display: flex;
            flex-direction: column;
            gap: 20px;
            position: relative;
            z-index: 1;
        }

        .benefit-item {
            display: flex;
            align-items: center;
            gap: 15px;
            padding: 15px;
            background: rgba(255,255,255,0.1);
            border-radius: 12px;
            backdrop-filter: blur(10px);
            transition: all 0.3s ease;
        }

        .benefit-item:hover {
            background: rgba(255,255,255,0.2);
            transform: translateX(10px);
        }

        .benefit-item i {
            font-size: 24px;
            width: 40px;
            height: 40px;
            background: rgba(255,255,255,0.2);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .benefit-item span {
            font-size: 16px;
            font-weight: 500;
        }

        @media (max-width: 768px) {
            .register-container {
                flex-direction: column;
                margin: 10px;
            }

            .register-form {
                padding: 30px 20px;
            }

            .register-sidebar {
                padding: 30px 20px;
            }

            .logo-section h2 {
                font-size: 24px;
            }

            .register-sidebar h1 {
                font-size: 28px;
            }

            .register-sidebar h3 {
                font-size: 20px;
            }
        }
    </style>

    <script>
        // Form validation
        document.getElementById('registerForm').addEventListener('submit', function(e) {
            const password = document.querySelector('input[name="password"]').value;
            const confirmPassword = document.querySelector('input[name="confirmPassword"]').value;
            
            if (password !== confirmPassword) {
                e.preventDefault();
                alert('Passwords do not match!');
                return false;
            }
            
            if (password.length < 6) {
                e.preventDefault();
                alert('Password must be at least 6 characters long!');
                return false;
            }
        });

        // Phone number validation
        document.querySelector('input[name="phone"]').addEventListener('input', function() {
            this.value = this.value.replace(/[^0-9]/g, '');
        });
    </script>
</body>
</html>