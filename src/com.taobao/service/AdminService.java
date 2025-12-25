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
import java.util.*;

public class AdminService {

    private final ShopDao shopDao = new ShopDao();
    private final UserDao userDao = new UserDao();

    public List<Shop> listAllShops() {
        return shopDao.findAll();
    }

    public List<Shop> listPendingShops() {
        List<Shop> list = new ArrayList<>();
        String sql = "SELECT * FROM shop WHERE status = 'PENDING' ORDER BY create_time DESC";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Shop shop = new Shop();
                shop.setId(rs.getLong("id"));
                shop.setOwnerId(rs.getLong("owner_id"));
                shop.setName(rs.getString("name"));
                shop.setDescription(rs.getString("description"));
                shop.setLogo(rs.getString("logo"));
                shop.setStatus(rs.getString("status"));
                shop.setCreateTime(rs.getTimestamp("create_time"));
                list.add(shop);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<Shop> listShopsByStatus(String status) {
        List<Shop> list = new ArrayList<>();
        String sql = "SELECT * FROM shop WHERE status = ? ORDER BY create_time DESC";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, status);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Shop shop = new Shop();
                shop.setId(rs.getLong("id"));
                shop.setOwnerId(rs.getLong("owner_id"));
                shop.setName(rs.getString("name"));
                shop.setDescription(rs.getString("description"));
                shop.setLogo(rs.getString("logo"));
                shop.setStatus(rs.getString("status"));
                shop.setCreateTime(rs.getTimestamp("create_time"));
                list.add(shop);
            }
            rs.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<Shop> searchShops(String keyword, String status) {
        List<Shop> list = new ArrayList<>();
        StringBuilder sql = new StringBuilder("SELECT s.*, u.username as owner_name, u.email as owner_email, u.phone as owner_phone ");
        sql.append("FROM shop s LEFT JOIN user u ON s.owner_id = u.id WHERE 1=1 ");

        if (keyword != null && !keyword.trim().isEmpty()) {
            sql.append("AND (s.name LIKE ? OR u.username LIKE ? OR u.email LIKE ? OR u.phone LIKE ?) ");
        }

        if (status != null && !status.isEmpty()) {
            sql.append("AND s.status = ? ");
        }

        sql.append("ORDER BY s.create_time DESC");

        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql.toString())) {

            int paramIndex = 1;
            if (keyword != null && !keyword.trim().isEmpty()) {
                String searchPattern = "%" + keyword + "%";
                ps.setString(paramIndex++, searchPattern);
                ps.setString(paramIndex++, searchPattern);
                ps.setString(paramIndex++, searchPattern);
                ps.setString(paramIndex++, searchPattern);
            }

            if (status != null && !status.isEmpty()) {
                ps.setString(paramIndex++, status.toUpperCase());
            }

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Shop shop = new Shop();
                shop.setId(rs.getLong("id"));
                shop.setOwnerId(rs.getLong("owner_id"));
                shop.setName(rs.getString("name"));
                shop.setDescription(rs.getString("description"));
                shop.setLogo(rs.getString("logo"));
                shop.setStatus(rs.getString("status"));
                shop.setCreateTime(rs.getTimestamp("create_time"));
                shop.setOwnerName(rs.getString("owner_name"));
                shop.setOwnerEmail(rs.getString("owner_email"));
                shop.setOwnerPhone(rs.getString("owner_phone"));
                list.add(shop);
            }
            rs.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public boolean changeShopStatus(Long shopId, String status) {
        String sql = "UPDATE shop SET status = ? WHERE id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, status);
            ps.setLong(2, shopId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean rejectShop(Long shopId, String reason) {
        String sql = "UPDATE shop SET status = 'REJECTED', reject_reason = ? WHERE id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, reason);
            ps.setLong(2, shopId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean deleteShop(Long shopId) {
        String sql = "DELETE FROM shop WHERE id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setLong(1, shopId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public List<User> listCustomers() {
        List<User> list = new ArrayList<>();
        String sql = "SELECT * FROM user WHERE role='CUSTOMER' ORDER BY create_time DESC";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                User user = new User();
                user.setId(rs.getLong("id"));
                user.setUsername(rs.getString("username"));
                user.setEmail(rs.getString("email"));
                user.setPhone(rs.getString("phone"));
                user.setStatus(rs.getInt("status"));
                user.setRole(rs.getString("role"));
                user.setCreateTime(rs.getTimestamp("create_time"));
                list.add(user);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<User> listCustomersByStatus(int status) {
        List<User> list = new ArrayList<>();
        String sql = "SELECT * FROM user WHERE role='CUSTOMER' AND status = ? ORDER BY create_time DESC";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, status);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                User user = new User();
                user.setId(rs.getLong("id"));
                user.setUsername(rs.getString("username"));
                user.setEmail(rs.getString("email"));
                user.setPhone(rs.getString("phone"));
                user.setStatus(rs.getInt("status"));
                user.setRole(rs.getString("role"));
                user.setCreateTime(rs.getTimestamp("create_time"));
                list.add(user);
            }
            rs.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<User> searchCustomers(String keyword) {
        List<User> list = new ArrayList<>();
        if (keyword == null || keyword.trim().isEmpty()) {
            return listCustomers();
        }

        String sql = "SELECT * FROM user WHERE role='CUSTOMER' AND (username LIKE ? OR email LIKE ? OR phone LIKE ?) ORDER BY create_time DESC";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            String searchPattern = "%" + keyword + "%";
            ps.setString(1, searchPattern);
            ps.setString(2, searchPattern);
            ps.setString(3, searchPattern);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                User user = new User();
                user.setId(rs.getLong("id"));
                user.setUsername(rs.getString("username"));
                user.setEmail(rs.getString("email"));
                user.setPhone(rs.getString("phone"));
                user.setStatus(rs.getInt("status"));
                user.setRole(rs.getString("role"));
                user.setCreateTime(rs.getTimestamp("create_time"));
                list.add(user);
            }
            rs.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public boolean changeUserStatus(Long userId, int status) {
        String sql = "UPDATE user SET status = ? WHERE id = ?";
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

    public boolean deleteUser(Long userId) {
        String sql = "DELETE FROM user WHERE id = ? AND role='CUSTOMER'";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setLong(1, userId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public Shop getShopWithOwner(Long shopId) {
        String sql = "SELECT s.*, u.username as owner_name, u.email as owner_email, u.phone as owner_phone FROM shop s LEFT JOIN user u ON s.owner_id = u.id WHERE s.id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setLong(1, shopId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                Shop shop = new Shop();
                shop.setId(rs.getLong("id"));
                shop.setOwnerId(rs.getLong("owner_id"));
                shop.setName(rs.getString("name"));
                shop.setDescription(rs.getString("description"));
                shop.setLogo(rs.getString("logo"));
                shop.setStatus(rs.getString("status"));
                shop.setRejectReason(rs.getString("reject_reason"));
                shop.setCreateTime(rs.getTimestamp("create_time"));
                shop.setOwnerName(rs.getString("owner_name"));
                shop.setOwnerEmail(rs.getString("owner_email"));
                shop.setOwnerPhone(rs.getString("owner_phone"));
                return shop;
            }
            rs.close();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public Map<String, Object> getShopStats(Long shopId) {
        Map<String, Object> stats = new HashMap<>();

        // 默认值
        stats.put("totalOrders", 0);
        stats.put("totalSales", "0.00");
        stats.put("totalProducts", 0);
        stats.put("onsaleProducts", 0);

        try (Connection conn = DBUtil.getConnection()) {
            // 获取订单统计
            String orderSql = "SELECT COUNT(*) as total_orders, IFNULL(SUM(total_amount), 0) as total_sales FROM orders WHERE shop_id = ?";
            try (PreparedStatement ps = conn.prepareStatement(orderSql)) {
                ps.setLong(1, shopId);
                ResultSet rs = ps.executeQuery();
                if (rs.next()) {
                    stats.put("totalOrders", rs.getInt("total_orders"));
                    stats.put("totalSales", String.format("%.2f", rs.getDouble("total_sales")));
                }
                rs.close();
            }

            // 获取商品总数
            String productSql = "SELECT COUNT(*) as total_products FROM product WHERE shop_id = ?";
            try (PreparedStatement ps = conn.prepareStatement(productSql)) {
                ps.setLong(1, shopId);
                ResultSet rs = ps.executeQuery();
                if (rs.next()) {
                    stats.put("totalProducts", rs.getInt("total_products"));
                }
                rs.close();
            }

            // 获取在售商品数
            String onsaleSql = "SELECT COUNT(*) as onsale_products FROM product WHERE shop_id = ? AND status = 'ON_SALE'";
            try (PreparedStatement ps = conn.prepareStatement(onsaleSql)) {
                ps.setLong(1, shopId);
                ResultSet rs = ps.executeQuery();
                if (rs.next()) {
                    stats.put("onsaleProducts", rs.getInt("onsale_products"));
                }
                rs.close();
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return stats;
    }

    public Map<String, Object> getUserStats(Long userId) {
        Map<String, Object> stats = new HashMap<>();

        // 默认值
        stats.put("totalOrders", 0);
        stats.put("totalSpent", "0.00");
        stats.put("paidOrders", 0);
        stats.put("shippedOrders", 0);
        stats.put("receivedOrders", 0);

        try (Connection conn = DBUtil.getConnection()) {
            // 获取总订单数和总消费额
            String totalSql = "SELECT COUNT(*) as total_orders, IFNULL(SUM(total_amount), 0) as total_spent FROM orders WHERE user_id = ?";
            try (PreparedStatement ps = conn.prepareStatement(totalSql)) {
                ps.setLong(1, userId);
                ResultSet rs = ps.executeQuery();
                if (rs.next()) {
                    stats.put("totalOrders", rs.getInt("total_orders"));
                    stats.put("totalSpent", String.format("%.2f", rs.getDouble("total_spent")));
                }
                rs.close();
            }

            // 获取不同状态的订单数
            String[] statuses = {"PAID", "SHIPPED", "RECEIVED"};
            for (String status : statuses) {
                String statusSql = "SELECT COUNT(*) as count FROM orders WHERE user_id = ? AND status = ?";
                try (PreparedStatement ps = conn.prepareStatement(statusSql)) {
                    ps.setLong(1, userId);
                    ps.setString(2, status);
                    ResultSet rs = ps.executeQuery();
                    if (rs.next()) {
                        String key = status.toLowerCase() + "Orders";
                        stats.put(key, rs.getInt("count"));
                    }
                    rs.close();
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return stats;
    }

    public Map<String, Object> loadStatistics() {
        Map<String, Object> stats = new HashMap<>();

        try (Connection conn = DBUtil.getConnection()) {
            // 用户统计
            String userSql = "SELECT role, COUNT(*) as count FROM user GROUP BY role";
            try (PreparedStatement ps = conn.prepareStatement(userSql);
                 ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    String role = rs.getString("role");
                    int count = rs.getInt("count");
                    stats.put(role + "Count", count);
                }
            }

            // 店铺统计
            String shopSql = "SELECT status, COUNT(*) as count FROM shop GROUP BY status";
            try (PreparedStatement ps = conn.prepareStatement(shopSql);
                 ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    String status = rs.getString("status");
                    int count = rs.getInt("count");
                    stats.put(status + "ShopCount", count);
                }
            }

            // 总店铺数
            String totalShopSql = "SELECT COUNT(*) as total FROM shop";
            try (PreparedStatement ps = conn.prepareStatement(totalShopSql);
                 ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    stats.put("totalShopCount", rs.getInt("total"));
                }
            }

            // 今日新增用户
            String todayUserSql = "SELECT COUNT(*) as count FROM user WHERE DATE(create_time) = CURDATE()";
            try (PreparedStatement ps = conn.prepareStatement(todayUserSql);
                 ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    stats.put("todayUserCount", rs.getInt("count"));
                }
            }

            // 今日新增订单
            String todayOrderSql = "SELECT COUNT(*) as count, IFNULL(SUM(total_amount), 0) as total FROM orders WHERE DATE(create_time) = CURDATE()";
            try (PreparedStatement ps = conn.prepareStatement(todayOrderSql);
                 ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    stats.put("todayOrderCount", rs.getInt("count"));
                    stats.put("todayOrderTotal", String.format("%.2f", rs.getDouble("total")));
                }
            }

            // 总订单统计
            String orderSql = "SELECT COUNT(*) as count, IFNULL(SUM(total_amount), 0) as total FROM orders";
            try (PreparedStatement ps = conn.prepareStatement(orderSql);
                 ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    stats.put("totalOrderCount", rs.getInt("count"));
                    stats.put("totalOrderAmount", String.format("%.2f", rs.getDouble("total")));
                }
            }

            // 商品统计
            String productSql = "SELECT COUNT(*) as total, COUNT(CASE WHEN status = 'ON_SALE' THEN 1 END) as onsale FROM product";
            try (PreparedStatement ps = conn.prepareStatement(productSql);
                 ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    stats.put("totalProductCount", rs.getInt("total"));
                    stats.put("onsaleProductCount", rs.getInt("onsale"));
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        // 设置默认值
        stats.putIfAbsent("ADMINCount", 0);
        stats.putIfAbsent("CUSTOMERCount", 0);
        stats.putIfAbsent("SHOPCount", 0);
        stats.putIfAbsent("PENDINGShopCount", 0);
        stats.putIfAbsent("NORMALShopCount", 0);
        stats.putIfAbsent("CLOSEDShopCount", 0);
        stats.putIfAbsent("REJECTEDShopCount", 0);
        stats.putIfAbsent("totalShopCount", 0);
        stats.putIfAbsent("todayUserCount", 0);
        stats.putIfAbsent("todayOrderCount", 0);
        stats.putIfAbsent("todayOrderTotal", "0.00");
        stats.putIfAbsent("totalOrderCount", 0);
        stats.putIfAbsent("totalOrderAmount", "0.00");
        stats.putIfAbsent("totalProductCount", 0);
        stats.putIfAbsent("onsaleProductCount", 0);

        return stats;
    }
}