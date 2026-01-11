package com.taobao.dao;

import com.taobao.common.DBUtil;
import com.taobao.model.Logistics;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class LogisticsDao {

    public int save(Logistics logistics) {
        String sql = "INSERT INTO logistics(order_id,company,tracking_no,status) VALUES(?,?,?,?)";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setLong(1, logistics.getOrderId());
            ps.setString(2, logistics.getCompany());
            ps.setString(3, logistics.getTrackingNo());
            ps.setString(4, logistics.getStatus());
            return ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    public Logistics findByOrderId(Long orderId) {
        String sql = "SELECT * FROM logistics WHERE order_id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setLong(1, orderId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                Logistics l = new Logistics();
                l.setId(rs.getLong("id"));
                l.setOrderId(rs.getLong("order_id"));
                l.setCompany(rs.getString("company"));
                l.setTrackingNo(rs.getString("tracking_no"));
                l.setStatus(rs.getString("status"));
                l.setUpdateTime(rs.getTimestamp("update_time"));
                return l;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public int updateStatus(Long orderId, String status) {
        String sql = "UPDATE logistics SET status=?, update_time=NOW() WHERE order_id=?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, status);
            ps.setLong(2, orderId);
            return ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }
}



