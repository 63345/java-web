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

    public int updateProfile(Shop shop) {
        String sql = "UPDATE shop SET name=?,description=?,logo=? WHERE id=?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, shop.getName());
            ps.setString(2, shop.getDescription());
            ps.setString(3, shop.getLogo());
            ps.setLong(4, shop.getId());
            return ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    public long save(Shop shop) {
        String sql = "INSERT INTO shop (owner_id, name, description, logo, status) VALUES (?, ?, ?, ?, ?)";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql, PreparedStatement.RETURN_GENERATED_KEYS)) {
            ps.setLong(1, shop.getOwnerId());
            ps.setString(2, shop.getName());
            ps.setString(3, shop.getDescription());
            ps.setString(4, shop.getLogo());
            ps.setString(5, shop.getStatus() != null ? shop.getStatus() : "PENDING");
            ps.executeUpdate();
            ResultSet rs = ps.getGeneratedKeys();
            if (rs.next()) {
                return rs.getLong(1);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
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
        return shop;
    }

    // 在 ShopDao 类中添加以下方法
    public Shop findById(Long id) {
        String sql = "SELECT * FROM shop WHERE id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setLong(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return mapRow(rs);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
}



