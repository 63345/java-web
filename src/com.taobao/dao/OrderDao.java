package com.taobao.dao;

import com.taobao.common.DBUtil;
import com.taobao.model.Order;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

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

    // 修改：使用List<Order>返回结果
    public List<Order> listByCustomer(Long customerId) {
        List<Order> orders = new ArrayList<>();
        String sql = "SELECT * FROM `order` WHERE customer_id = ? ORDER BY create_time DESC";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setLong(1, customerId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                orders.add(mapRow(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return orders;
    }

    // 修改：使用List<Order>返回结果
    public List<Order> listByShop(Long shopId) {
        List<Order> orders = new ArrayList<>();
        String sql = "SELECT * FROM `order` WHERE shop_id = ? ORDER BY create_time DESC";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setLong(1, shopId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                orders.add(mapRow(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return orders;
    }

    // 新增：根据店铺ID、关键词和状态查询订单
    public List<Order> searchByShop(Long shopId, String keyword, String status) {
        List<Order> orders = new ArrayList<>();

        StringBuilder sql = new StringBuilder(
                "SELECT DISTINCT o.* FROM `order` o " +
                        "LEFT JOIN order_item oi ON o.id = oi.order_id " +
                        "LEFT JOIN product p ON oi.product_id = p.id " +
                        "WHERE o.shop_id = ?"
        );

        List<Object> params = new ArrayList<>();
        params.add(shopId);

        // 添加关键词查询条件
        if (keyword != null && !keyword.trim().isEmpty()) {
            sql.append(" AND (o.order_no LIKE ? OR o.address LIKE ? OR oi.product_name LIKE ?)");
            String likeKeyword = "%" + keyword + "%";
            params.add(likeKeyword);
            params.add(likeKeyword);
            params.add(likeKeyword);
        }

        // 添加状态查询条件
        if (status != null && !status.trim().isEmpty()) {
            sql.append(" AND o.status = ?");
            params.add(status);
        }

        sql.append(" ORDER BY o.create_time DESC");

        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql.toString())) {

            // 设置参数
            for (int i = 0; i < params.size(); i++) {
                ps.setObject(i + 1, params.get(i));
            }

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                orders.add(mapRow(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return orders;
    }

//    public ResultSet listByCustomer(Long customerId) throws SQLException {
//        String sql = "SELECT * FROM `order` WHERE customer_id = ? ORDER BY create_time DESC";
//        Connection conn = DBUtil.getConnection();
//        PreparedStatement ps = conn.prepareStatement(sql);
//        ps.setLong(1, customerId);
//        return ps.executeQuery();
//    }
//
//    public ResultSet listByShop(Long shopId) throws SQLException {
//        String sql = "SELECT * FROM `order` WHERE shop_id = ? ORDER BY create_time DESC";
//        Connection conn = DBUtil.getConnection();
//        PreparedStatement ps = conn.prepareStatement(sql);
//        ps.setLong(1, shopId);
//        return ps.executeQuery();
//    }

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

    // 新增：获取订单项（用于显示订单中的商品信息）
    public List<Object[]> getOrderItemsInfo(Long orderId) {
        List<Object[]> items = new ArrayList<>();
        String sql = "SELECT oi.product_name, oi.product_price, oi.quantity, oi.subtotal, p.main_image " +
                "FROM order_item oi " +
                "LEFT JOIN product p ON oi.product_id = p.id " +
                "WHERE oi.order_id = ?";

        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setLong(1, orderId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Object[] item = new Object[5];
                item[0] = rs.getString("product_name");      // 商品名称
                item[1] = rs.getBigDecimal("product_price"); // 单价
                item[2] = rs.getInt("quantity");            // 数量
                item[3] = rs.getBigDecimal("subtotal");     // 小计
                item[4] = rs.getString("main_image");       // 商品图片
                items.add(item);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return items;
    }

    private Order mapRow(ResultSet rs) throws SQLException {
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
}

