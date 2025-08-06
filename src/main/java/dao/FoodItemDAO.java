package dao;

import models.FoodItem;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class FoodItemDAO {
    public List<FoodItem> getAllFoodItems() throws SQLException {
        List<FoodItem> items = new ArrayList<>();
        String sql = "SELECT * FROM food_items";
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                items.add(new FoodItem(
                    rs.getInt("id"),
                    rs.getString("name"),
                    rs.getString("description"),
                    rs.getDouble("price"),
                    rs.getDouble("rating"),
                    rs.getString("image_url"),
                    rs.getString("hotel_name"),
                    rs.getString("category")
                ));
            }
        }
        return items;
    }
    
    public FoodItem getFoodItemById(int id) throws SQLException {
        String sql = "SELECT * FROM food_items WHERE id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            pstmt.setInt(1, id);
            try (ResultSet rs = pstmt.executeQuery()) {
                if (rs.next()) {
                    return new FoodItem(
                        rs.getInt("id"),
                        rs.getString("name"),
                        rs.getString("description"),
                        rs.getDouble("price"),
                        rs.getDouble("rating"),
                        rs.getString("image_url"),
                        rs.getString("hotel_name"),
                        rs.getString("category")
                    );
                }
            }
        }
        return null;
    }
} 