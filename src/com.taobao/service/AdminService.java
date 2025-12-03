package com.taobao.service;

import com.taobao.common.DBUtil;
import com.taobao.dao.ShopDao;
import com.taobao.dao.UserDao;
import com.taobao.model.Shop;
import com.taobao.model.User;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class AdminService {

    private final ShopDao shopDao = new ShopDao();
    private final UserDao userDao = new UserDao();

    public List<Shop> listAllShops() {
        return shopDao.findAll();
    }

    public boolean changeShopStatus(Long shopId, String status) {
        return shopDao.updateStatus(shopId, status) > 0;
    }

    public List<User> listCustomers() {
        List<User> list = new ArrayList<>();
        String sql = "SELECT * FROM user WHERE role='CUSTOMER'";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                User u = new User();
                u.setId(rs.getLong("id"));
                u.setUsername(rs.getString("username"));
                u.setEmail(rs.getString("email"));
                u.setPhone(rs.getString("phone"));
                u.setStatus(rs.getInt("status"));
                u.setRole(rs.getString("role"));
                list.add(u);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public boolean changeUserStatus(Long userId, int status) {
        String sql = "UPDATE user SET status=? WHERE id=?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, status);
            ps.setLong(2, userId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public Map<String, Object> loadStatistics() {
        Map<String, Object> stats = new HashMap<>();
        String totalOrderSql = "SELECT COUNT(*) AS total_order, IFNULL(SUM(total_amount),0) AS total_amount FROM `order`";
        String hotProductSql = "SELECT product_id,SUM(quantity) qty FROM order_item GROUP BY product_id ORDER BY qty DESC LIMIT 5";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(totalOrderSql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                stats.put("orderCount", rs.getLong("total_order"));
                stats.put("totalAmount", rs.getBigDecimal("total_amount"));
            }
            PreparedStatement ps2 = conn.prepareStatement(hotProductSql);
            ResultSet rs2 = ps2.executeQuery();
            List<Map<String, Object>> hotProducts = new ArrayList<>();
            while (rs2.next()) {
                Map<String, Object> row = new HashMap<>();
                row.put("productId", rs2.getLong("product_id"));
                row.put("quantity", rs2.getInt("qty"));
                hotProducts.add(row);
            }
            stats.put("hotProducts", hotProducts);
            rs2.close();
            ps2.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return stats;
    }
}


