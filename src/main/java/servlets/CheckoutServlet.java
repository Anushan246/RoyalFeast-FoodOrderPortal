package servlets;

import java.io.IOException;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import dao.OrderDAO;
import models.Order;
import models.OrderItem;
import models.User;
public class CheckoutServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        // Get form data
        String customerName = request.getParameter("customerName");
        String customerPhone = request.getParameter("customerPhone");
        String deliveryAddress = request.getParameter("deliveryAddress");
        String paymentMethod = request.getParameter("paymentMethod");
        
        // Validate required fields
        if (customerName == null || customerName.trim().isEmpty() ||
            customerPhone == null || customerPhone.trim().isEmpty() ||
            deliveryAddress == null || deliveryAddress.trim().isEmpty() ||
            paymentMethod == null || paymentMethod.trim().isEmpty()) {
            request.setAttribute("error", "All fields are required");
            request.getRequestDispatcher("checkout.jsp").forward(request, response);
            return;
        }
        
        // Get cart items from session
        @SuppressWarnings("unchecked")
        List<OrderItem> cartItems = (List<OrderItem>) session.getAttribute("cart");
        
        if (cartItems == null || cartItems.isEmpty()) {
            request.setAttribute("error", "Your cart is empty");
            request.getRequestDispatcher("cart.jsp").forward(request, response);
            return;
        }
        
        // Calculate total
        double totalAmount = 0;
        for (OrderItem item : cartItems) {
            totalAmount += item.getPrice() * item.getQuantity();
        }
        
        try {
            // Create order
            Order order = new Order();
            order.setUserId(user.getId());
            order.setTotalAmount(totalAmount);
            order.setDeliveryAddress(deliveryAddress);
            order.setPaymentMethod(paymentMethod);
            order.setCustomerName(customerName);
            order.setCustomerPhone(customerPhone);
            order.setStatus("pending");
            
            OrderDAO orderDAO = new OrderDAO();
            int orderId = orderDAO.createOrder(order);
            
            if (orderId > 0) {
                // Create order items
                boolean itemsCreated = orderDAO.createOrderItems(orderId, cartItems);
                
                if (itemsCreated) {
                    // Clear cart
                    session.removeAttribute("cart");
                    
                    // Redirect to order confirmation
                    response.sendRedirect("OrderConfirmationServlet?orderId=" + orderId);
                } else {
                    request.setAttribute("error", "Failed to create order items");
                    request.getRequestDispatcher("checkout.jsp").forward(request, response);
                }
            } else {
                request.setAttribute("error", "Failed to create order");
                request.getRequestDispatcher("checkout.jsp").forward(request, response);
            }
            
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "An error occurred while placing your order");
            request.getRequestDispatcher("checkout.jsp").forward(request, response);
        }
    }
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        // Check if cart has items
        @SuppressWarnings("unchecked")
        List<OrderItem> cartItems = (List<OrderItem>) session.getAttribute("cart");
        
        if (cartItems == null || cartItems.isEmpty()) {
            response.sendRedirect("cart.jsp");
            return;
        }
        
        response.sendRedirect("checkout.jsp");
    }
} 