package com.taobao.dao;

import com.taobao.common.DBUtil;
import com.taobao.model.Order;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

public class OrderDao {

    public int save(Order order) {
        String sql = "INSERT INTO `order`(order_no,customer_id,shop_id,total_amount,status,address,pay_type) VALUES(?,?,?,?,?,?,?)";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql, PreparedStatement.RETURN_GENERATED_KEYS)) {
            ps.setString(1, order.getOrderNo());
            ps.setLong(2, order.getCustomerId());
            ps.setLong(3, order.getShopId());
            ps.setBigDecimal(4, order.getTotalAmount());
            ps.setString(5, order.getStatus());
            ps.setString(6, order.getAddress());
            ps.setString(7, order.getPayType());
            int rows = ps.executeUpdate();
            if (rows > 0) {
                ResultSet rs = ps.getGeneratedKeys();
                if (rs.next()) {
                    order.setId(rs.getLong(1));
                }
            }
            return rows;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    public Order findByOrderNo(String orderNo) {
        String sql = "SELECT * FROM `order` WHERE order_no = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, orderNo);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                Order o = new Order();
                o.setId(rs.getLong("id"));
                o.setOrderNo(rs.getString("order_no"));
                o.setCustomerId(rs.getLong("customer_id"));
                o.setShopId(rs.getLong("shop_id"));
                o.setTotalAmount(rs.getBigDecimal("total_amount"));
                o.setStatus(rs.getString("status"));
                o.setAddress(rs.getString("address"));
                o.setPayType(rs.getString("pay_type"));
                o.setCreateTime(rs.getTimestamp("create_time"));
                o.setPayTime(rs.getTimestamp("pay_time"));
                o.setShipTime(rs.getTimestamp("ship_time"));
                o.setReceiveTime(rs.getTimestamp("receive_time"));
                return o;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public int updateStatus(String orderNo, String status) {
        String sql = "UPDATE `order` SET status = ? WHERE order_no = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, status);
            ps.setString(2, orderNo);
            return ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    public int updatePayTime(String orderNo) {
        String sql = "UPDATE `order` SET pay_time = NOW() WHERE order_no = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, orderNo);
            return ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    public int updateReceiveTime(String orderNo) {
        String sql = "UPDATE `order` SET receive_time = NOW() WHERE order_no = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, orderNo);
            return ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    public ResultSet listByCustomer(Long customerId) throws SQLException {
        String sql = "SELECT * FROM `order` WHERE customer_id = ? ORDER BY create_time DESC";
        Connection conn = DBUtil.getConnection();
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setLong(1, customerId);
        return ps.executeQuery();
    }

    public ResultSet listByShop(Long shopId) throws SQLException {
        String sql = "SELECT * FROM `order` WHERE shop_id = ? ORDER BY create_time DESC";
        Connection conn = DBUtil.getConnection();
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setLong(1, shopId);
        return ps.executeQuery();
    }

    public int updateShipInfo(String orderNo) {
        String sql = "UPDATE `order` SET status='SHIPPED', ship_time = NOW() WHERE order_no = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, orderNo);
            return ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }
}

