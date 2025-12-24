package com.taobao.web;

import com.taobao.common.DBUtil;
import com.taobao.model.*;
import com.taobao.service.AdminService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@WebServlet("/admin")
public class AdminServlet extends HttpServlet {

    private final AdminService adminService = new AdminService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        User currentUser = (User) session.getAttribute("currentUser");
        if (currentUser == null || !"ADMIN".equals(currentUser.getRole())) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        String action = req.getParameter("action");
        if ("getUser".equals(action)) {
            // 获取用户信息的API
            getUserInfo(req, resp);
            return;
        } else if ("getProduct".equals(action)) {
            // 获取商品信息的API
            getProductInfo(req, resp);
            return;
        } else if ("getShop".equals(action)) {
            // 获取店铺信息的API
            getShopInfo(req, resp);
            return;
        }

        // 加载所有数据
        List<Shop> shops = adminService.listAllShops();
        List<User> customers = adminService.listCustomers();
        Map<String, Object> stats = adminService.loadStatistics();

        // 加载所有用户
        List<User> allUsers = getAllUsers();
        req.setAttribute("allUsers", allUsers);

        // 加载所有商品
        List<Product> allProducts = getAllProducts();
        req.setAttribute("allProducts", allProducts);

        // 加载所有分类
        List<Category> allCategories = getAllCategories();
        req.setAttribute("allCategories", allCategories);

        // 加载所有订单
        List<Order> allOrders = getAllOrders();
        req.setAttribute("allOrders", allOrders);

        // 加载最近订单
        List<Order> recentOrders = getRecentOrders();
        req.setAttribute("recentOrders", recentOrders);

        req.setAttribute("shops", shops);
        req.setAttribute("customers", customers);
        req.setAttribute("stats", stats);
        req.getRequestDispatcher("/admin_dashboard.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        HttpSession session = req.getSession();
        User currentUser = (User) session.getAttribute("currentUser");

        if (currentUser == null || !"ADMIN".equals(currentUser.getRole())) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        switch (action) {
            case "shopStatus":
                handleShopStatus(req, resp);
                break;
            case "userStatus":
                handleUserStatus(req, resp);
                break;
            case "addShop":
                handleAddShop(req, resp);
                break;
            case "editShop":
                handleEditShop(req, resp);
                break;
            case "deleteShop":
                handleDeleteShop(req, resp);
                break;
            case "addUser":
                handleAddUser(req, resp);
                break;
            case "editUser":
                handleEditUser(req, resp);
                break;
            case "deleteUser":
                handleDeleteUser(req, resp);
                break;
            case "addProduct":
                handleAddProduct(req, resp);
                break;
            case "editProduct":
                handleEditProduct(req, resp);
                break;
            case "deleteProduct":
                handleDeleteProduct(req, resp);
                break;
            case "addCategory":
                handleAddCategory(req, resp);
                break;
            case "editCategory":
                handleEditCategory(req, resp);
                break;
            case "deleteCategory":
                handleDeleteCategory(req, resp);
                break;
            case "productStatus":
                handleProductStatus(req, resp);
                break;
            case "confirmOrder":
                handleConfirmOrder(req, resp);
                break;
            default:
                resp.sendRedirect(req.getContextPath() + "/admin");
        }
    }

    private void getUserInfo(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        resp.setContentType("application/json;charset=UTF-8");
        PrintWriter out = resp.getWriter();
        out.write("{\"error\":\"Not implemented\"}");
    }

    private void getProductInfo(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        resp.setContentType("application/json;charset=UTF-8");
        PrintWriter out = resp.getWriter();
        out.write("{\"error\":\"Not implemented\"}");
    }

    private void getShopInfo(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        resp.setContentType("application/json;charset=UTF-8");
        PrintWriter out = resp.getWriter();
        out.write("{\"error\":\"Not implemented\"}");
    }

    private void handleShopStatus(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        Long shopId = Long.parseLong(req.getParameter("shopId"));
        String status = req.getParameter("status");
        adminService.changeShopStatus(shopId, status);
        resp.sendRedirect(req.getContextPath() + "/admin?msg=店铺状态已更新");
    }

    private void handleUserStatus(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        Long userId = Long.parseLong(req.getParameter("userId"));
        int status = Integer.parseInt(req.getParameter("status"));

        String sql = "UPDATE user SET status=? WHERE id=?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, status);
            ps.setLong(2, userId);
            ps.executeUpdate();
            resp.sendRedirect(req.getContextPath() + "/admin?msg=用户状态已更新");
        } catch (SQLException e) {
            e.printStackTrace();
            resp.sendRedirect(req.getContextPath() + "/admin?msg=操作失败");
        }
    }

    private void handleAddShop(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        String name = req.getParameter("name");
        String description = req.getParameter("description");
        String logo = req.getParameter("logo");
        String ownerUsername = req.getParameter("ownerUsername");

        try {
            // 查找用户作为店主
            Long ownerId = findUserIdByUsername(ownerUsername);
            if (ownerId == null) {
                resp.sendRedirect(req.getContextPath() + "/admin?msg=用户不存在");
                return;
            }

            // 检查该用户是否已经有店铺
            String checkSql = "SELECT id FROM shop WHERE owner_id = ?";
            try (Connection conn = DBUtil.getConnection();
                 PreparedStatement ps = conn.prepareStatement(checkSql)) {
                ps.setLong(1, ownerId);
                ResultSet rs = ps.executeQuery();
                if (rs.next()) {
                    resp.sendRedirect(req.getContextPath() + "/admin?msg=该用户已有店铺");
                    return;
                }
            }

            Shop shop = new Shop();
            shop.setName(name);
            shop.setDescription(description);
            shop.setLogo(logo);
            shop.setOwnerId(ownerId);
            shop.setStatus("PENDING");

            // 使用ShopDao保存
            com.taobao.dao.ShopDao shopDao = new com.taobao.dao.ShopDao();
            long shopId = shopDao.save(shop);

            if (shopId > 0) {
                resp.sendRedirect(req.getContextPath() + "/admin?msg=店铺添加成功");
            } else {
                resp.sendRedirect(req.getContextPath() + "/admin?msg=店铺添加失败");
            }
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect(req.getContextPath() + "/admin?msg=操作失败");
        }
    }

    private void handleEditShop(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        try {
            Long shopId = Long.parseLong(req.getParameter("shopId"));
            String name = req.getParameter("name");
            String description = req.getParameter("description");
            String logo = req.getParameter("logo");
            String status = req.getParameter("status");

            String sql = "UPDATE shop SET name=?, description=?, logo=?, status=? WHERE id=?";
            try (Connection conn = DBUtil.getConnection();
                 PreparedStatement ps = conn.prepareStatement(sql)) {
                ps.setString(1, name);
                ps.setString(2, description);
                ps.setString(3, logo);
                ps.setString(4, status);
                ps.setLong(5, shopId);

                int rows = ps.executeUpdate();
                if (rows > 0) {
                    resp.sendRedirect(req.getContextPath() + "/admin?msg=店铺更新成功");
                } else {
                    resp.sendRedirect(req.getContextPath() + "/admin?msg=店铺更新失败");
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect(req.getContextPath() + "/admin?msg=操作失败");
        }
    }

    private void handleDeleteShop(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        try {
            Long shopId = Long.parseLong(req.getParameter("shopId"));

            String sql = "DELETE FROM shop WHERE id=?";
            try (Connection conn = DBUtil.getConnection();
                 PreparedStatement ps = conn.prepareStatement(sql)) {
                ps.setLong(1, shopId);
                ps.executeUpdate();
                resp.sendRedirect(req.getContextPath() + "/admin?msg=店铺已删除");
            }
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect(req.getContextPath() + "/admin?msg=操作失败");
        }
    }

    private void handleAddUser(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        String username = req.getParameter("username");
        String password = req.getParameter("password");
        String email = req.getParameter("email");
        String phone = req.getParameter("phone");
        String role = req.getParameter("role");

        try {
            // 检查用户名是否已存在
            String checkSql = "SELECT id FROM user WHERE username = ?";
            try (Connection conn = DBUtil.getConnection();
                 PreparedStatement ps = conn.prepareStatement(checkSql)) {
                ps.setString(1, username);
                ResultSet rs = ps.executeQuery();
                if (rs.next()) {
                    resp.sendRedirect(req.getContextPath() + "/admin?msg=用户名已存在");
                    return;
                }
            }

            String sql = "INSERT INTO user(username, password, email, phone, role, status) VALUES(?, ?, ?, ?, ?, 1)";
            try (Connection conn = DBUtil.getConnection();
                 PreparedStatement ps = conn.prepareStatement(sql)) {
                ps.setString(1, username);
                ps.setString(2, password);
                ps.setString(3, email);
                ps.setString(4, phone);
                ps.setString(5, role);

                int rows = ps.executeUpdate();
                if (rows > 0) {
                    resp.sendRedirect(req.getContextPath() + "/admin?msg=用户添加成功");
                } else {
                    resp.sendRedirect(req.getContextPath() + "/admin?msg=用户添加失败");
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect(req.getContextPath() + "/admin?msg=操作失败");
        }
    }

    private void handleEditUser(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        // 实现编辑用户逻辑
        resp.sendRedirect(req.getContextPath() + "/admin?msg=功能开发中");
    }

    private void handleDeleteUser(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        try {
            Long userId = Long.parseLong(req.getParameter("userId"));

            String sql = "DELETE FROM user WHERE id=?";
            try (Connection conn = DBUtil.getConnection();
                 PreparedStatement ps = conn.prepareStatement(sql)) {
                ps.setLong(1, userId);
                ps.executeUpdate();
                resp.sendRedirect(req.getContextPath() + "/admin?msg=用户已删除");
            }
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect(req.getContextPath() + "/admin?msg=操作失败");
        }
    }

    private void handleAddProduct(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        String name = req.getParameter("name");
        String priceStr = req.getParameter("price");
        String stockStr = req.getParameter("stock");
        String shopIdStr = req.getParameter("shopId");
        String categoryIdStr = req.getParameter("categoryId");
        String mainImage = req.getParameter("mainImage");
        String description = req.getParameter("description");
        String status = req.getParameter("status");

        try {
            java.math.BigDecimal price = new java.math.BigDecimal(priceStr);
            int stock = Integer.parseInt(stockStr);
            long shopId = Long.parseLong(shopIdStr);
            long categoryId = Long.parseLong(categoryIdStr);

            String sql = "INSERT INTO product(name, price, stock, shop_id, category_id, main_image, description, status) " +
                    "VALUES(?, ?, ?, ?, ?, ?, ?, ?)";
            try (Connection conn = DBUtil.getConnection();
                 PreparedStatement ps = conn.prepareStatement(sql)) {
                ps.setString(1, name);
                ps.setBigDecimal(2, price);
                ps.setInt(3, stock);
                ps.setLong(4, shopId);
                ps.setLong(5, categoryId);
                ps.setString(6, mainImage);
                ps.setString(7, description);
                ps.setString(8, status);

                int rows = ps.executeUpdate();
                if (rows > 0) {
                    resp.sendRedirect(req.getContextPath() + "/admin?msg=商品添加成功");
                } else {
                    resp.sendRedirect(req.getContextPath() + "/admin?msg=商品添加失败");
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect(req.getContextPath() + "/admin?msg=操作失败");
        }
    }

    private void handleEditProduct(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        // 实现编辑商品逻辑
        resp.sendRedirect(req.getContextPath() + "/admin?msg=功能开发中");
    }

    private void handleDeleteProduct(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        try {
            Long productId = Long.parseLong(req.getParameter("productId"));

            String sql = "DELETE FROM product WHERE id=?";
            try (Connection conn = DBUtil.getConnection();
                 PreparedStatement ps = conn.prepareStatement(sql)) {
                ps.setLong(1, productId);
                ps.executeUpdate();
                resp.sendRedirect(req.getContextPath() + "/admin?msg=商品已删除");
            }
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect(req.getContextPath() + "/admin?msg=操作失败");
        }
    }

    private void handleAddCategory(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        String name = req.getParameter("name");
        String parentIdStr = req.getParameter("parentId");

        try {
            Long parentId = null;
            if (parentIdStr != null && !parentIdStr.trim().isEmpty()) {
                parentId = Long.parseLong(parentIdStr);
            }

            String sql = "INSERT INTO category(name, parent_id) VALUES(?, ?)";
            try (Connection conn = DBUtil.getConnection();
                 PreparedStatement ps = conn.prepareStatement(sql)) {
                ps.setString(1, name);
                if (parentId != null) {
                    ps.setLong(2, parentId);
                } else {
                    ps.setNull(2, java.sql.Types.BIGINT);
                }

                int rows = ps.executeUpdate();
                if (rows > 0) {
                    resp.sendRedirect(req.getContextPath() + "/admin?msg=分类添加成功");
                } else {
                    resp.sendRedirect(req.getContextPath() + "/admin?msg=分类添加失败");
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect(req.getContextPath() + "/admin?msg=操作失败");
        }
    }

    private void handleEditCategory(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        // 实现编辑分类逻辑
        resp.sendRedirect(req.getContextPath() + "/admin?msg=功能开发中");
    }

    private void handleDeleteCategory(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        try {
            Long categoryId = Long.parseLong(req.getParameter("categoryId"));

            // 检查是否有子分类
            String checkSql = "SELECT COUNT(*) FROM category WHERE parent_id = ?";
            try (Connection conn = DBUtil.getConnection();
                 PreparedStatement ps = conn.prepareStatement(checkSql)) {
                ps.setLong(1, categoryId);
                ResultSet rs = ps.executeQuery();
                if (rs.next() && rs.getInt(1) > 0) {
                    resp.sendRedirect(req.getContextPath() + "/admin?msg=请先删除子分类");
                    return;
                }
            }

            // 检查是否有商品使用该分类
            checkSql = "SELECT COUNT(*) FROM product WHERE category_id = ?";
            try (Connection conn = DBUtil.getConnection();
                 PreparedStatement ps = conn.prepareStatement(checkSql)) {
                ps.setLong(1, categoryId);
                ResultSet rs = ps.executeQuery();
                if (rs.next() && rs.getInt(1) > 0) {
                    resp.sendRedirect(req.getContextPath() + "/admin?msg=有商品使用该分类，无法删除");
                    return;
                }
            }

            String sql = "DELETE FROM category WHERE id=?";
            try (Connection conn = DBUtil.getConnection();
                 PreparedStatement ps = conn.prepareStatement(sql)) {
                ps.setLong(1, categoryId);
                ps.executeUpdate();
                resp.sendRedirect(req.getContextPath() + "/admin?msg=分类已删除");
            }
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect(req.getContextPath() + "/admin?msg=操作失败");
        }
    }

    private void handleProductStatus(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        try {
            Long productId = Long.parseLong(req.getParameter("productId"));
            String status = req.getParameter("status");

            String sql = "UPDATE product SET status=? WHERE id=?";
            try (Connection conn = DBUtil.getConnection();
                 PreparedStatement ps = conn.prepareStatement(sql)) {
                ps.setString(1, status);
                ps.setLong(2, productId);
                ps.executeUpdate();
                resp.sendRedirect(req.getContextPath() + "/admin?msg=商品状态已更新");
            }
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect(req.getContextPath() + "/admin?msg=操作失败");
        }
    }

    private void handleConfirmOrder(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        String orderNo = req.getParameter("orderNo");

        try {
            String sql = "UPDATE `order` SET status='PAID', pay_time=NOW() WHERE order_no=?";
            try (Connection conn = DBUtil.getConnection();
                 PreparedStatement ps = conn.prepareStatement(sql)) {
                ps.setString(1, orderNo);
                ps.executeUpdate();
                resp.sendRedirect(req.getContextPath() + "/admin?msg=订单已确认支付");
            }
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect(req.getContextPath() + "/admin?msg=操作失败");
        }
    }

    private Long findUserIdByUsername(String username) {
        String sql = "SELECT id FROM user WHERE username = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, username);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getLong("id");
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    private List<User> getAllUsers() {
        List<User> users = new ArrayList<>();
        String sql = "SELECT * FROM user ORDER BY create_time DESC";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                User u = new User();
                u.setId(rs.getLong("id"));
                u.setUsername(rs.getString("username"));
                u.setEmail(rs.getString("email"));
                u.setPhone(rs.getString("phone"));
                u.setStatus(rs.getInt("status"));
                u.setRole(rs.getString("role"));
                u.setCreateTime(rs.getTimestamp("create_time"));
                users.add(u);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return users;
    }

    private List<Product> getAllProducts() {
        List<Product> products = new ArrayList<>();
        String sql = "SELECT * FROM product ORDER BY create_time DESC";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Product p = new Product();
                p.setId(rs.getLong("id"));
                p.setName(rs.getString("name"));
                p.setPrice(rs.getBigDecimal("price"));
                p.setStock(rs.getInt("stock"));
                p.setMainImage(rs.getString("main_image"));
                p.setDescription(rs.getString("description"));
                p.setStatus(rs.getString("status"));
                p.setSalesVolume(rs.getInt("sales_volume"));
                p.setCreateTime(rs.getTimestamp("create_time"));
                products.add(p);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return products;
    }

    private List<Category> getAllCategories() {
        List<Category> categories = new ArrayList<>();
        String sql = "SELECT c.*, COUNT(p.id) as product_count FROM category c " +
                "LEFT JOIN product p ON c.id = p.category_id " +
                "GROUP BY c.id ORDER BY c.id";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Category c = new Category();
                c.setId(rs.getLong("id"));
                c.setName(rs.getString("name"));
                c.setParentId(rs.getLong("parent_id"));
                if (rs.wasNull()) {
                    c.setParentId(null);
                }
                // 设置商品数量
                c.setProductCount(rs.getInt("product_count"));
                categories.add(c);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return categories;
    }

    private List<Order> getAllOrders() {
        List<Order> orders = new ArrayList<>();
        String sql = "SELECT * FROM `order` ORDER BY create_time DESC";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Order o = new Order();
                o.setId(rs.getLong("id"));
                o.setOrderNo(rs.getString("order_no"));
                o.setCustomerId(rs.getLong("customer_id"));
                o.setShopId(rs.getLong("shop_id"));
                o.setTotalAmount(rs.getBigDecimal("total_amount"));
                o.setStatus(rs.getString("status"));
                o.setCreateTime(rs.getTimestamp("create_time"));
                orders.add(o);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return orders;
    }

    private List<Order> getRecentOrders() {
        List<Order> orders = new ArrayList<>();
        String sql = "SELECT * FROM `order` ORDER BY create_time DESC LIMIT 10";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Order o = new Order();
                o.setId(rs.getLong("id"));
                o.setOrderNo(rs.getString("order_no"));
                o.setCustomerId(rs.getLong("customer_id"));
                o.setShopId(rs.getLong("shop_id"));
                o.setTotalAmount(rs.getBigDecimal("total_amount"));
                o.setStatus(rs.getString("status"));
                o.setCreateTime(rs.getTimestamp("create_time"));
                orders.add(o);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return orders;
    }
}