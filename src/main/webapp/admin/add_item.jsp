<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Add Food Item - Admin - RoyalFeast</title>
    <link rel="stylesheet" href="../assets/css/style.css">
</head>
<body>
    <h2>Add Food Item</h2>
    <form action="AddFoodItemServlet" method="post">
        <label>Name:</label><input type="text" name="name" required><br>
        <label>Description:</label><input type="text" name="description" required><br>
        <label>Price:</label><input type="number" name="price" step="0.01" required><br>
        <label>Rating:</label><input type="number" name="rating" min="1" max="5" required><br>
        <label>Image URL:</label><input type="text" name="image_url" required><br>
        <label>Hotel Name:</label><input type="text" name="hotel_name" required><br>
        <label>Category:</label><input type="text" name="category" required><br>
        <input type="submit" value="Add Item">
    </form>
    <a href="view_orders.jsp">View Orders</a>
</body>
</html> 