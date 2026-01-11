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
        System.out.println("AdminService.deleteShop() - 开始删除店铺: " + shopId);
        try {
            // 先尝试删除店铺相关的订单（如果有外键约束）
            try {
                String deleteOrdersSql = "DELETE FROM orders WHERE shop_id = ?";
                try (Connection conn = DBUtil.getConnection();
                     PreparedStatement ps = conn.prepareStatement(deleteOrdersSql)) {
                    ps.setLong(1, shopId);
                    int orderCount = ps.executeUpdate();
                    System.out.println("删除了 " + orderCount + " 条相关订单");
                }
            } catch (Exception e) {
                System.out.println("删除店铺订单时出错（可能没有相关订单或外键约束）: " + e.getMessage());
            }

            // 删除店铺
            String sql = "DELETE FROM shop WHERE id = ?";
            try (Connection conn = DBUtil.getConnection();
                 PreparedStatement ps = conn.prepareStatement(sql)) {
                ps.setLong(1, shopId);
                int result = ps.executeUpdate();
                System.out.println("AdminService.deleteShop() - 删除结果: " + result);
                return result > 0;
            }
        } catch (SQLException e) {
            e.printStackTrace();
            System.err.println("AdminService.deleteShop() - SQL异常: " + e.getMessage());
        } catch (Exception e) {
            e.printStackTrace();
            System.err.println("AdminService.deleteShop() - 异常: " + e.getMessage());
        }
        return false;
    }

    // 全新的逻辑：获取所有非管理员用户，然后在Java代码中过滤
    public List<User> listCustomers() {
        List<User> allUsers = userDao.findAll();
        List<User> customers = new ArrayList<>();

        for (User user : allUsers) {
            // 排除管理员
            if (user.getRole() != null && user.getRole().equalsIgnoreCase("ADMIN")) {
                continue;
            }
            // 检查是否为顾客（CUSTOMER 或 SHOP）
            if (user.getRole() == null ||
                    user.getRole().trim().isEmpty() ||
                    user.getRole().equalsIgnoreCase("CUSTOMER") ||
                    user.getRole().equalsIgnoreCase("SHOP")) {
                customers.add(user);
            }
        }

        // 按创建时间倒序排序
        customers.sort((u1, u2) -> {
            if (u1.getCreateTime() == null || u2.getCreateTime() == null) {
                return 0;
            }
            return u2.getCreateTime().compareTo(u1.getCreateTime());
        });

        return customers;
    }

    public List<User> listCustomersByStatus(int status) {
        List<User> allCustomers = listCustomers();
        List<User> filteredCustomers = new ArrayList<>();

        for (User user : allCustomers) {
            if (user.getStatus() != null && user.getStatus() == status) {
                filteredCustomers.add(user);
            }
        }

        return filteredCustomers;
    }

    public List<User> searchCustomers(String keyword) {
        if (keyword == null || keyword.trim().isEmpty()) {
            return listCustomers();
        }

        List<User> allUsers = userDao.search(keyword);
        List<User> filteredCustomers = new ArrayList<>();

        for (User user : allUsers) {
            // 排除管理员
            if (user.getRole() != null && user.getRole().equalsIgnoreCase("ADMIN")) {
                continue;
            }
            // 检查是否为顾客
            if (user.getRole() == null ||
                    user.getRole().trim().isEmpty() ||
                    user.getRole().equalsIgnoreCase("CUSTOMER") ||
                    user.getRole().equalsIgnoreCase("SHOP")) {
                filteredCustomers.add(user);
            }
        }

        // 按创建时间倒序排序
        filteredCustomers.sort((u1, u2) -> {
            if (u1.getCreateTime() == null || u2.getCreateTime() == null) {
                return 0;
            }
            return u2.getCreateTime().compareTo(u1.getCreateTime());
        });

        return filteredCustomers;
    }

    public boolean changeUserStatus(Long userId, int status) {
        return userDao.updateStatus(userId, status) > 0;
    }

    public boolean deleteUser(Long userId) {
        System.out.println("AdminService.deleteUser() - 开始删除用户: " + userId);

        // 先检查用户角色，如果是管理员则不允许删除
        User user = userDao.findById(userId);
        if (user != null && user.getRole() != null && user.getRole().equalsIgnoreCase("ADMIN")) {
            System.out.println("AdminService.deleteUser() - 不能删除管理员用户: " + userId);
            return false;
        }

        try {
            // 先检查用户是否有店铺，如果有店铺需要先处理
            String findShopSql = "SELECT id FROM shop WHERE owner_id = ?";
            try (Connection conn = DBUtil.getConnection();
                 PreparedStatement ps = conn.prepareStatement(findShopSql)) {
                ps.setLong(1, userId);
                ResultSet rs = ps.executeQuery();
                if (rs.next()) {
                    System.out.println("用户拥有店铺，不能直接删除用户");
                    return false; // 用户有店铺，不能直接删除
                }
            }

            System.out.println("AdminService.deleteUser() - 调用userDao.delete()");
            int result = userDao.delete(userId);
            System.out.println("AdminService.deleteUser() - 删除结果: " + result);
            return result > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            System.err.println("AdminService.deleteUser() - SQL异常: " + e.getMessage());
        } catch (Exception e) {
            e.printStackTrace();
            System.err.println("AdminService.deleteUser() - 异常: " + e.getMessage());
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
            // 获取所有非管理员用户（顾客）的统计信息
            List<User> allCustomers = listCustomers();
            int totalCustomers = allCustomers.size();
            int activeCustomers = 0;
            int inactiveCustomers = 0;

            for (User customer : allCustomers) {
                if (customer.getStatus() != null && customer.getStatus() == 1) {
                    activeCustomers++;
                } else {
                    inactiveCustomers++;
                }
            }

            // 保存统计信息
            stats.put("CUSTOMERCount", totalCustomers);
            stats.put("totalCustomers", totalCustomers); // 添加一个一致的键名
            stats.put("activeUsers", activeCustomers);
            stats.put("activeCustomers", activeCustomers); // 添加一个一致的键名
            stats.put("inactiveUsers", inactiveCustomers);
            stats.put("inactiveCustomers", inactiveCustomers); // 添加一个一致的键名

            // 单独统计管理员和店主数量
            int adminCount = 0;
            int shopOwnerCount = 0;
            List<User> allUsers = userDao.findAll();

            for (User user : allUsers) {
                String role = user.getRole();
                if (role != null) {
                    if (role.equalsIgnoreCase("ADMIN")) {
                        adminCount++;
                    } else if (role.equalsIgnoreCase("SHOP")) {
                        shopOwnerCount++;
                    }
                }
            }

            stats.put("ADMINCount", adminCount);
            stats.put("SHOPCount", shopOwnerCount);
            stats.put("totalUsers", allUsers.size()); // 所有用户总数

            // 店铺统计
            String shopSql = "SELECT status, COUNT(*) as count FROM shop GROUP BY status";
            try (PreparedStatement ps = conn.prepareStatement(shopSql);
                 ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    String status = rs.getString("status");
                    int count = rs.getInt("count");
                    if ("PENDING".equals(status)) {
                        stats.put("PENDINGShopCount", count);
                        stats.put("pendingShops", count);
                    } else if ("NORMAL".equals(status)) {
                        stats.put("NORMALShopCount", count);
                        stats.put("normalShops", count);
                    } else if ("CLOSED".equals(status)) {
                        stats.put("CLOSEDShopCount", count);
                        stats.put("closedShops", count);
                    } else if ("REJECTED".equals(status)) {
                        stats.put("REJECTEDShopCount", count);
                        stats.put("rejectedShops", count);
                    }
                }
            }

            // 总店铺数
            String totalShopSql = "SELECT COUNT(*) as total FROM shop";
            try (PreparedStatement ps = conn.prepareStatement(totalShopSql);
                 ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    stats.put("totalShopCount", rs.getInt("total"));
                    stats.put("totalShops", rs.getInt("total"));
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
                    stats.put("todayAmount", String.format("%.2f", rs.getDouble("total")));
                }
            }

            // 总订单统计
            String orderSql = "SELECT COUNT(*) as count, IFNULL(SUM(total_amount), 0) as total FROM orders";
            try (PreparedStatement ps = conn.prepareStatement(orderSql);
                 ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    int orderCount = rs.getInt("count");
                    double totalAmount = rs.getDouble("total");
                    stats.put("totalOrderCount", orderCount);
                    stats.put("orderCount", orderCount); // 仪表盘需要的字段
                    stats.put("totalOrderAmount", String.format("%.2f", totalAmount));
                    stats.put("totalAmount", String.format("%.2f", totalAmount));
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
        stats.putIfAbsent("totalCustomers", 0);
        stats.putIfAbsent("SHOPCount", 0);
        stats.putIfAbsent("totalUsers", 0);
        stats.putIfAbsent("activeUsers", 0);
        stats.putIfAbsent("activeCustomers", 0);
        stats.putIfAbsent("inactiveUsers", 0);
        stats.putIfAbsent("inactiveCustomers", 0);
        stats.putIfAbsent("PENDINGShopCount", 0);
        stats.putIfAbsent("NORMALShopCount", 0);
        stats.putIfAbsent("CLOSEDShopCount", 0);
        stats.putIfAbsent("REJECTEDShopCount", 0);
        stats.putIfAbsent("pendingShops", 0);
        stats.putIfAbsent("normalShops", 0);
        stats.putIfAbsent("closedShops", 0);
        stats.putIfAbsent("rejectedShops", 0);
        stats.putIfAbsent("totalShopCount", 0);
        stats.putIfAbsent("totalShops", 0);
        stats.putIfAbsent("todayUserCount", 0);
        stats.putIfAbsent("todayOrderCount", 0);
        stats.putIfAbsent("todayOrderTotal", "0.00");
        stats.putIfAbsent("todayAmount", "0.00");
        stats.putIfAbsent("totalOrderCount", 0);
        stats.putIfAbsent("orderCount", 0);
        stats.putIfAbsent("totalOrderAmount", "0.00");
        stats.putIfAbsent("totalAmount", "0.00");
        stats.putIfAbsent("totalProductCount", 0);
        stats.putIfAbsent("onsaleProductCount", 0);

        return stats;
    }
}