package com.taobao.dao;

import com.taobao.common.DBUtil;
import com.taobao.model.Product;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class ProductDao {

    public List<Product> findAllOnSale() {
        String sql = "SELECT * FROM product WHERE status = 'ON_SALE' ORDER BY create_time DESC";
        List<Product> list = new ArrayList<>();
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

    public Product findById(Long id) {
        String sql = "SELECT * FROM product WHERE id = ?";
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

    public List<Product> search(String keyword) {
        String sql = "SELECT * FROM product WHERE status='ON_SALE' AND name LIKE ? ORDER BY create_time DESC";
        List<Product> list = new ArrayList<>();
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, "%" + keyword + "%");
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                list.add(mapRow(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<Product> findByShop(Long shopId) {
        String sql = "SELECT * FROM product WHERE shop_id = ? ORDER BY create_time DESC";
        List<Product> list = new ArrayList<>();
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setLong(1, shopId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                list.add(mapRow(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    /**
     * 分页查询店铺商品
     */
    public List<Product> findByShopWithPage(Long shopId, int page, int pageSize) {
        String sql = "SELECT * FROM product WHERE shop_id = ? ORDER BY create_time DESC LIMIT ? OFFSET ?";
        List<Product> list = new ArrayList<>();
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setLong(1, shopId);
            ps.setInt(2, pageSize);
            ps.setInt(3, (page - 1) * pageSize);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                list.add(mapRow(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    /**
     * 获取店铺商品总数
     */
    public int countByShop(Long shopId) {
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
     * 按分类查询在售商品
     */
    public List<Product> findByCategory(Long categoryId) {
        String sql = "SELECT * FROM product WHERE status='ON_SALE' AND category_id = ? ORDER BY create_time DESC";
        List<Product> list = new ArrayList<>();
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setLong(1, categoryId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                list.add(mapRow(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    /**
     * 高级搜索：支持关键词、分类、价格区间
     * @param keyword 关键词（可为空）
     * @param categoryId 分类ID（可为空）
     * @param minPrice 最低价格（可为空）
     * @param maxPrice 最高价格（可为空）
     * @return 商品列表
     */
    public List<Product> advancedSearch(String keyword, Long categoryId, java.math.BigDecimal minPrice, java.math.BigDecimal maxPrice) {
        StringBuilder sql = new StringBuilder("SELECT * FROM product WHERE status='ON_SALE'");
        List<Object> params = new ArrayList<>();

        // 关键词搜索（在商品名称和描述中搜索）
        if (keyword != null && !keyword.trim().isEmpty()) {
            sql.append(" AND (name LIKE ? OR description LIKE ?)");
            String keywordPattern = "%" + keyword.trim() + "%";
            params.add(keywordPattern);
            params.add(keywordPattern);
        }

        // 分类筛选
        if (categoryId != null && categoryId > 0) {
            sql.append(" AND category_id = ?");
            params.add(categoryId);
        }

        // 价格区间筛选
        if (minPrice != null && minPrice.compareTo(java.math.BigDecimal.ZERO) > 0) {
            sql.append(" AND price >= ?");
            params.add(minPrice);
        }

        if (maxPrice != null && maxPrice.compareTo(java.math.BigDecimal.ZERO) > 0) {
            sql.append(" AND price <= ?");
            params.add(maxPrice);
        }

        sql.append(" ORDER BY create_time DESC");

        List<Product> list = new ArrayList<>();
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql.toString())) {
            for (int i = 0; i < params.size(); i++) {
                ps.setObject(i + 1, params.get(i));
            }
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                list.add(mapRow(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public int save(Product product) {
        String sql = "INSERT INTO product(shop_id,category_id,name,price,stock,description,main_image,status) VALUES(?,?,?,?,?,?,?,?)";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setLong(1, product.getShopId());
            ps.setLong(2, product.getCategoryId());
            ps.setString(3, product.getName());
            ps.setBigDecimal(4, product.getPrice());
            ps.setInt(5, product.getStock());
            ps.setString(6, product.getDescription());
            ps.setString(7, product.getMainImage());
            ps.setString(8, product.getStatus());
            return ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    public int update(Product product) {
        String sql = "UPDATE product SET category_id=?,name=?,price=?,stock=?,description=?,main_image=?,status=? WHERE id=? AND shop_id=?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setLong(1, product.getCategoryId());
            ps.setString(2, product.getName());
            ps.setBigDecimal(3, product.getPrice());
            ps.setInt(4, product.getStock());
            ps.setString(5, product.getDescription());
            ps.setString(6, product.getMainImage());
            ps.setString(7, product.getStatus());
            ps.setLong(8, product.getId());
            ps.setLong(9, product.getShopId());
            return ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    public int updateStatus(Long productId, String status) {
        String sql = "UPDATE product SET status=? WHERE id=?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, status);
            ps.setLong(2, productId);
            return ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    /**
     * 减少商品库存
     * @param productId 商品ID
     * @param quantity 减少的数量
     * @return 更新行数
     */
    public int decreaseStock(Long productId, int quantity) {
        String sql = "UPDATE product SET stock = stock - ? WHERE id = ? AND stock >= ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, quantity);
            ps.setLong(2, productId);
            ps.setInt(3, quantity);
            return ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    /**
     * 增加商品销量
     * @param productId 商品ID
     * @param quantity 增加的数量
     * @return 更新行数
     */
    public int increaseSalesVolume(Long productId, int quantity) {
        String sql = "UPDATE product SET sales_volume = sales_volume + ? WHERE id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, quantity);
            ps.setLong(2, productId);
            return ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    private Product mapRow(ResultSet rs) throws SQLException {
        Product p = new Product();
        p.setId(rs.getLong("id"));
        p.setShopId(rs.getLong("shop_id"));
        p.setCategoryId(rs.getLong("category_id"));
        p.setName(rs.getString("name"));
        p.setPrice(rs.getBigDecimal("price"));
        p.setStock(rs.getInt("stock"));
        p.setDescription(rs.getString("description"));
        p.setMainImage(rs.getString("main_image"));
        p.setStatus(rs.getString("status"));
        p.setSalesVolume(rs.getInt("sales_volume"));
        p.setCreateTime(rs.getTimestamp("create_time"));
        return p;
    }
}


