package com.taobao.dao;

import com.taobao.common.DBUtil;
import com.taobao.model.Shop;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class ShopDao {

    public Shop findByOwnerId(Long ownerId) {
        String sql = "SELECT * FROM shop WHERE owner_id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setLong(1, ownerId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return mapRow(rs);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    // 添加 findById 方法
    public Shop findById(Long shopId) {
        String sql = "SELECT * FROM shop WHERE id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setLong(1, shopId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return mapRow(rs);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public List<Shop> findAll() {
        String sql = "SELECT * FROM shop";
        List<Shop> list = new ArrayList<>();
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                list.add(mapRow(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public int updateStatus(Long shopId, String status) {
        String sql = "UPDATE shop SET status = ? WHERE id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, status);
            ps.setLong(2, shopId);
            return ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    // 添加 updateRejectReason 方法
    public int updateRejectReason(Long shopId, String reason) {
        String sql = "UPDATE shop SET reject_reason = ? WHERE id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, reason);
            ps.setLong(2, shopId);
            return ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    // 更新店铺资料（包括分类）
    public int updateProfile(Shop shop) {
        String sql = "UPDATE shop SET name=?, description=?, logo=?, category=? WHERE id=?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, shop.getName());
            ps.setString(2, shop.getDescription());
            ps.setString(3, shop.getLogo());
            ps.setString(4, shop.getCategory());
            ps.setLong(5, shop.getId());
            return ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    public long save(Shop shop) {
        System.out.println("=== ShopDao.save() 开始 ===");
        System.out.println("店铺信息: name=" + shop.getName() + ", ownerId=" + shop.getOwnerId() + ", status=" + shop.getStatus());

        String sql = "INSERT INTO shop (owner_id, name, description, logo, status, category) VALUES (?, ?, ?, ?, ?, ?)";

        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql, PreparedStatement.RETURN_GENERATED_KEYS)) {

            System.out.println("准备SQL语句: " + sql);

            ps.setLong(1, shop.getOwnerId());
            ps.setString(2, shop.getName());
            ps.setString(3, shop.getDescription());
            ps.setString(4, shop.getLogo());
            ps.setString(5, shop.getStatus() != null ? shop.getStatus() : "PENDING");
            ps.setString(6, shop.getCategory());

            System.out.println("SQL参数设置完成");

            int rows = ps.executeUpdate();
            System.out.println("executeUpdate返回: " + rows + " 行受影响");

            if (rows > 0) {
                ResultSet rs = ps.getGeneratedKeys();
                if (rs.next()) {
                    long generatedId = rs.getLong(1);
                    System.out.println("生成的主键ID: " + generatedId);
                    System.out.println("=== ShopDao.save() 成功 ===");
                    return generatedId;
                }
                rs.close();
            }

        } catch (SQLException e) {
            System.err.println("ShopDao.save() SQL错误:");
            e.printStackTrace();
            System.out.println("=== ShopDao.save() 失败 ===");
        }

        return 0;
    }

    // 添加 delete 方法
    public int delete(Long shopId) {
        String sql = "DELETE FROM shop WHERE id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setLong(1, shopId);
            return ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    // 添加搜索方法
    public List<Shop> search(String keyword) {
        List<Shop> list = new ArrayList<>();
        String sql = "SELECT s.*, u.username as owner_name, u.email as owner_email, u.phone as owner_phone " +
                "FROM shop s LEFT JOIN user u ON s.owner_id = u.id " +
                "WHERE s.name LIKE ? OR u.username LIKE ? OR u.email LIKE ? OR u.phone LIKE ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            String searchPattern = "%" + keyword + "%";
            ps.setString(1, searchPattern);
            ps.setString(2, searchPattern);
            ps.setString(3, searchPattern);
            ps.setString(4, searchPattern);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Shop shop = mapRow(rs);
                shop.setOwnerName(rs.getString("owner_name"));
                shop.setOwnerEmail(rs.getString("owner_email"));
                shop.setOwnerPhone(rs.getString("owner_phone"));
                list.add(shop);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    private Shop mapRow(ResultSet rs) throws SQLException {
        Shop shop = new Shop();
        shop.setId(rs.getLong("id"));
        shop.setOwnerId(rs.getLong("owner_id"));
        shop.setName(rs.getString("name"));
        shop.setDescription(rs.getString("description"));
        shop.setLogo(rs.getString("logo"));
        shop.setStatus(rs.getString("status"));
        shop.setCreateTime(rs.getTimestamp("create_time"));
        // 添加 category 字段的映射
        try {
            shop.setCategory(rs.getString("category"));
        } catch (SQLException e) {
            // 如果数据库表中没有 category 字段，忽略
        }
        // 添加 reject_reason 字段的映射
        try {
            shop.setRejectReason(rs.getString("reject_reason"));
        } catch (SQLException e) {
            // 如果数据库表中没有 reject_reason 字段，忽略
        }
        return shop;
    }
}