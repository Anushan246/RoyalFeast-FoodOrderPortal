package servlets;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import dao.FoodItemDAO;
import models.FoodItem;
import models.OrderItem;
import models.User;
public class CartServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        if (user == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        String action = request.getParameter("action");
        
        if ("add".equals(action)) {
            addToCart(request, response, session);
        } else if ("update".equals(action)) {
            updateCart(request, response, session);
        } else if ("remove".equals(action)) {
            removeFromCart(request, response, session);
        } else {
            response.sendRedirect("cart.jsp");
        }
    }
    
    private void addToCart(HttpServletRequest request, HttpServletResponse response, HttpSession session) 
            throws ServletException, IOException {
        
        String foodIdParam = request.getParameter("foodId");
        String quantityParam = request.getParameter("quantity");
        
        if (foodIdParam == null || quantityParam == null) {
            response.sendRedirect("menu.jsp");
            return;
        }
        
        try {
            int foodId = Integer.parseInt(foodIdParam);
            int quantity = Integer.parseInt(quantityParam);
            
            if (quantity <= 0) {
                response.sendRedirect("menu.jsp");
                return;
            }
            
            FoodItemDAO foodDAO = new FoodItemDAO();
            FoodItem foodItem = null;
            try {
                foodItem = foodDAO.getFoodItemById(foodId);
            } catch (java.sql.SQLException e) {
                // Handle DB error: log and show error message
                e.printStackTrace();
                request.setAttribute("error", "Database error occurred while retrieving food item.");
                request.getRequestDispatcher("cart.jsp").forward(request, response);
                return;
            }
            
            if (foodItem == null) {
                response.sendRedirect("menu.jsp");
                return;
            }
            
            @SuppressWarnings("unchecked")
            List<OrderItem> cart = (List<OrderItem>) session.getAttribute("cart");
            if (cart == null) {
                cart = new ArrayList<>();
                session.setAttribute("cart", cart);
            }
            
            // Check if item already exists in cart
            boolean itemExists = false;
            for (OrderItem item : cart) {
                if (item.getFoodId() == foodId) {
                    item.setQuantity(item.getQuantity() + quantity);
                    itemExists = true;
                    break;
                }
            }
            
            if (!itemExists) {
                OrderItem newItem = new OrderItem();
                newItem.setFoodId(foodId);
                newItem.setQuantity(quantity);
                newItem.setPrice(foodItem.getPrice());
                newItem.setFoodName(foodItem.getName());
                cart.add(newItem);
            }
            
            response.sendRedirect("cart.jsp");
            
        } catch (NumberFormatException e) {
            response.sendRedirect("menu.jsp");
        }
    }
    
    private void updateCart(HttpServletRequest request, HttpServletResponse response, HttpSession session) 
            throws ServletException, IOException {
        
        String foodIdParam = request.getParameter("foodId");
        String quantityParam = request.getParameter("quantity");
        
        if (foodIdParam == null || quantityParam == null) {
            response.sendRedirect("cart.jsp");
            return;
        }
        
        try {
            int foodId = Integer.parseInt(foodIdParam);
            int quantity = Integer.parseInt(quantityParam);
            
            @SuppressWarnings("unchecked")
            List<OrderItem> cart = (List<OrderItem>) session.getAttribute("cart");
            
            if (cart != null) {
                for (OrderItem item : cart) {
                    if (item.getFoodId() == foodId) {
                        if (quantity <= 0) {
                            cart.remove(item);
                        } else {
                            item.setQuantity(quantity);
                        }
                        break;
                    }
                }
            }
            
            response.sendRedirect("cart.jsp");
            
        } catch (NumberFormatException e) {
            response.sendRedirect("cart.jsp");
        }
    }
    
    private void removeFromCart(HttpServletRequest request, HttpServletResponse response, HttpSession session) 
            throws ServletException, IOException {
        
        String foodIdParam = request.getParameter("foodId");
        
        if (foodIdParam == null) {
            response.sendRedirect("cart.jsp");
            return;
        }
        
        try {
            int foodId = Integer.parseInt(foodIdParam);
            
            @SuppressWarnings("unchecked")
            List<OrderItem> cart = (List<OrderItem>) session.getAttribute("cart");
            
            if (cart != null) {
                cart.removeIf(item -> item.getFoodId() == foodId);
            }
            
            response.sendRedirect("cart.jsp");
            
        } catch (NumberFormatException e) {
            response.sendRedirect("cart.jsp");
        }
    }
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        response.sendRedirect("cart.jsp");
    }
} 