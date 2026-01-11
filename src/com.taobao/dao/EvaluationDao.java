package com.taobao.dao;

import com.taobao.common.DBUtil;
import com.taobao.model.Evaluation;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class EvaluationDao {

    public int save(Evaluation evaluation) {
        String sql = "INSERT INTO evaluation(order_id,product_id,customer_id,stars,content) VALUES(?,?,?,?,?)";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setLong(1, evaluation.getOrderId());
            ps.setLong(2, evaluation.getProductId());
            ps.setLong(3, evaluation.getCustomerId());
            ps.setInt(4, evaluation.getStars());
            ps.setString(5, evaluation.getContent());
            return ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    public List<Evaluation> listByProduct(Long productId) {
        String sql = "SELECT * FROM evaluation WHERE product_id = ? ORDER BY create_time DESC";
        List<Evaluation> list = new ArrayList<>();
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setLong(1, productId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Evaluation ev = new Evaluation();
                ev.setId(rs.getLong("id"));
                ev.setOrderId(rs.getLong("order_id"));
                ev.setProductId(rs.getLong("product_id"));
                ev.setCustomerId(rs.getLong("customer_id"));
                ev.setStars(rs.getInt("stars"));
                ev.setContent(rs.getString("content"));
                ev.setCreateTime(rs.getTimestamp("create_time"));
                list.add(ev);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }
}



