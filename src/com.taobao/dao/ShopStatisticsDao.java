package com.taobao.dao;

import com.taobao.common.DBUtil;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.math.BigDecimal;
import java.util.HashMap;
import java.util.Map;

public class ShopStatisticsDao {

    /**
     * 获取店铺总销售额
     */
    public BigDecimal getTotalSales(Long shopId) {
        String sql = "SELECT COALESCE(SUM(total_amount), 0) as total FROM `order` WHERE shop_id = ? AND status IN ('PAID', 'SHIPPED', 'RECEIVED', 'COMMENTED')";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setLong(1, shopId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getBigDecimal("total");
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return BigDecimal.ZERO;
    }

    /**
     * 获取店铺订单总数
     */
    public int getTotalOrders(Long shopId) {
        String sql = "SELECT COUNT(*) as total FROM `order` WHERE shop_id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setLong(1, shopId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getInt("total");
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    /**
     * 获取店铺商品总数
     */
    public int getTotalProducts(Long shopId) {
        String sql = "SELECT COUNT(*) as total FROM product WHERE shop_id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setLong(1, shopId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getInt("total");
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    /**
     * 获取在售商品数量
     */
    public int getOnSaleProducts(Long shopId) {
        String sql = "SELECT COUNT(*) as total FROM product WHERE shop_id = ? AND status = 'ON_SALE'";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setLong(1, shopId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getInt("total");
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    /**
     * 获取待处理订单数（已支付但未发货）
     */
    public int getPendingOrders(Long shopId) {
        String sql = "SELECT COUNT(*) as total FROM `order` WHERE shop_id = ? AND status = 'PAID'";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setLong(1, shopId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getInt("total");
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    /**
     * 获取最近30天的销售额
     */
    public BigDecimal getRecentSales(Long shopId, int days) {
        String sql = "SELECT COALESCE(SUM(total_amount), 0) as total FROM `order` WHERE shop_id = ? AND status IN ('PAID', 'SHIPPED', 'RECEIVED', 'COMMENTED') AND create_time >= DATE_SUB(NOW(), INTERVAL ? DAY)";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setLong(1, shopId);
            ps.setInt(2, days);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getBigDecimal("total");
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return BigDecimal.ZERO;
    }

    /**
     * 获取统计信息Map
     */
    public Map<String, Object> getStatistics(Long shopId) {
        Map<String, Object> stats = new HashMap<>();
        stats.put("totalSales", getTotalSales(shopId));
        stats.put("totalOrders", getTotalOrders(shopId));
        stats.put("totalProducts", getTotalProducts(shopId));
        stats.put("onSaleProducts", getOnSaleProducts(shopId));
        stats.put("pendingOrders", getPendingOrders(shopId));
        stats.put("recent30DaysSales", getRecentSales(shopId, 30));
        return stats;
    }
}

