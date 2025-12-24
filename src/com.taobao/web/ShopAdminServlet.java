package com.taobao.web;

import com.taobao.model.Order;
import com.taobao.model.Product;
import com.taobao.model.Shop;
import com.taobao.model.User;
import com.taobao.service.OrderService;
import com.taobao.service.ProductService;
import com.taobao.service.ShopService;

import java.util.Map;

import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.servlet.http.Part;
import java.io.IOException;
import java.io.BufferedReader;
import java.io.InputStream;
import java.math.BigDecimal;
import java.util.List;
import java.util.Scanner;

@WebServlet("/shop-admin")
@MultipartConfig
public class ShopAdminServlet extends HttpServlet {

    private final ShopService shopService = new ShopService();
    private final ProductService productService = new ProductService();
    private final OrderService orderService = new OrderService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        User currentUser = (User) session.getAttribute("currentUser");
        // 检查登录状态
        if (currentUser == null) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }
        // 只允许SHOP角色访问店铺管理
        String role = currentUser.getRole();
        if (!"SHOP".equals(role)) {
            // 如果不是SHOP角色，根据角色跳转到对应页面
            if ("ADMIN".equals(role)) {
                resp.sendRedirect(req.getContextPath() + "/admin");
            } else {
                // CUSTOMER或其他角色：跳转到首页
                resp.sendRedirect(req.getContextPath() + "/index.jsp");
            }
            return;
        }
        Shop shop = shopService.getShopByOwner(currentUser.getId());
        // 如果没有店铺，跳转到创建店铺页面
        if (shop == null) {
            resp.sendRedirect(req.getContextPath() + "/shop?action=create");
            return;
        }
        
        // 分页参数
        int page = 1;
        int pageSize = 10;
        String pageStr = req.getParameter("page");
        if (pageStr != null && !pageStr.isEmpty()) {
            try {
                page = Integer.parseInt(pageStr);
                if (page < 1) page = 1;
            } catch (NumberFormatException e) {
                page = 1;
            }
        }
        
        List<Product> products = productService.listByShopWithPage(shop.getId(), page, pageSize);
        int totalProducts = productService.countByShop(shop.getId());
        int totalPages = (int) Math.ceil((double) totalProducts / pageSize);
        
        List<Order> orders = orderService.listShopOrders(shop.getId());
        Map<String, Object> statistics = shopService.getStatistics(shop.getId());
        req.setAttribute("shop", shop);
        req.setAttribute("products", products);
        req.setAttribute("orders", orders);
        req.setAttribute("statistics", statistics);
        req.setAttribute("currentPage", page);
        req.setAttribute("totalPages", totalPages);
        req.setAttribute("totalProducts", totalProducts);
        req.getRequestDispatcher("/shop_admin.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        if ("createProduct".equals(action)) {
            createProduct(req, resp);
        } else if ("updateProduct".equals(action)) {
            updateProduct(req, resp);
        } else if ("changeProductStatus".equals(action)) {
            changeProductStatus(req, resp);
        } else if ("updateStock".equals(action)) {
            updateStock(req, resp);
        } else if ("ship".equals(action)) {
            shipOrder(req, resp);
        } else if ("refund".equals(action)) {
            refundOrder(req, resp);
        } else if ("updateShop".equals(action)) {
            updateShop(req, resp);
        }
    }

    private void createProduct(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        HttpSession session = req.getSession();
        User currentUser = (User) session.getAttribute("currentUser");
        if (currentUser == null || !"SHOP".equals(currentUser.getRole())) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }
        Shop shop = shopService.getShopByOwner(currentUser.getId());
        Product product = new Product();
        product.setShopId(shop.getId());
        String categoryIdStr = req.getParameter("categoryId");
        Long categoryId = (categoryIdStr != null && !categoryIdStr.isEmpty()) ? Long.parseLong(categoryIdStr) : 0L;
        product.setCategoryId(categoryId);
        product.setName(req.getParameter("name"));
        product.setPrice(new BigDecimal(req.getParameter("price")));
        product.setStock(Integer.parseInt(req.getParameter("stock")));
        // 获取CKEditor内容
        String description = req.getParameter("description");
        product.setDescription(description);
        product.setMainImage(req.getParameter("mainImage"));
        product.setStatus("ON_SALE");
        boolean success = productService.create(product);
        if (success) {
            resp.sendRedirect(req.getContextPath() + "/shop-admin?tab=products&page=1");
        } else {
            resp.sendRedirect(req.getContextPath() + "/shop-admin?error=create_failed");
        }
    }

    private void updateProduct(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        HttpSession session = req.getSession();
        User currentUser = (User) session.getAttribute("currentUser");
        if (currentUser == null || !"SHOP".equals(currentUser.getRole())) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }
        Shop shop = shopService.getShopByOwner(currentUser.getId());
        Product product = new Product();
        product.setId(Long.parseLong(req.getParameter("productId")));
        product.setShopId(shop.getId());
        String categoryIdStr = req.getParameter("categoryId");
        Long categoryId = (categoryIdStr != null && !categoryIdStr.isEmpty()) ? Long.parseLong(categoryIdStr) : 0L;
        product.setCategoryId(categoryId);
        product.setName(req.getParameter("name"));
        product.setPrice(new BigDecimal(req.getParameter("price")));
        product.setStock(Integer.parseInt(req.getParameter("stock")));
        // 获取CKEditor内容
        String description = req.getParameter("description");
        product.setDescription(description);
        product.setMainImage(req.getParameter("mainImage"));
        product.setStatus(req.getParameter("status"));
        boolean success = productService.update(product);
        if (success) {
            resp.sendRedirect(req.getContextPath() + "/shop-admin?tab=products");
        } else {
            resp.sendRedirect(req.getContextPath() + "/shop-admin?error=update_failed");
        }
    }

    private void shipOrder(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        String orderNo = req.getParameter("orderNo");
        String company = req.getParameter("company");
        String trackingNo = req.getParameter("trackingNo");
        orderService.ship(orderNo, company, trackingNo);
        resp.sendRedirect(req.getContextPath() + "/shop-admin");
    }

    private void updateShop(HttpServletRequest req, HttpServletResponse resp) throws IOException, ServletException {
        HttpSession session = req.getSession();
        User currentUser = (User) session.getAttribute("currentUser");
        if (currentUser == null || !"SHOP".equals(currentUser.getRole())) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }
        Shop shop = shopService.getShopByOwner(currentUser.getId());
        if (shop == null) {
            resp.sendRedirect(req.getContextPath() + "/shop-admin");
            return;
        }
        
        // 检查是否是multipart请求
        String contentType = req.getContentType();
        boolean isMultipart = contentType != null && contentType.toLowerCase().startsWith("multipart/form-data");
        
        String name;
        String description;
        String logo;
        
        if (isMultipart) {
            // 处理multipart请求
            try {
                name = getPartValue(req, "name");
                description = getPartValue(req, "description");
                logo = getPartValue(req, "logo");
            } catch (Exception e) {
                e.printStackTrace();
                resp.sendRedirect(req.getContextPath() + "/shop-admin?tab=shop&error=update_failed");
                return;
            }
        } else {
            // 处理普通请求
            name = req.getParameter("name");
            description = req.getParameter("description");
            logo = req.getParameter("logo");
        }
        
        shop.setName(name);
        shop.setDescription(description);
        shop.setLogo(logo);
        boolean success = shopService.updateShopProfile(shop);
        if (success) {
            resp.sendRedirect(req.getContextPath() + "/shop-admin?tab=shop&msg=shop_updated");
        } else {
            resp.sendRedirect(req.getContextPath() + "/shop-admin?tab=shop&error=update_failed");
        }
    }
    
    /**
     * 从multipart请求中获取参数值
     */
    private String getPartValue(HttpServletRequest req, String paramName) throws IOException, ServletException {
        try {
            Part part = req.getPart(paramName);
            if (part == null) {
                return null;
            }
            try (InputStream is = part.getInputStream();
                 Scanner scanner = new Scanner(is, "UTF-8").useDelimiter("\\A")) {
                return scanner.hasNext() ? scanner.next() : "";
            }
        } catch (Exception e) {
            // 如果获取Part失败，尝试使用getParameter
            return req.getParameter(paramName);
        }
    }

    private void changeProductStatus(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        HttpSession session = req.getSession();
        User currentUser = (User) session.getAttribute("currentUser");
        if (currentUser == null || !"SHOP".equals(currentUser.getRole())) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }
        Shop shop = shopService.getShopByOwner(currentUser.getId());
        if (shop == null) {
            resp.sendRedirect(req.getContextPath() + "/shop-admin");
            return;
        }
        try {
            Long productId = Long.parseLong(req.getParameter("productId"));
            String status = req.getParameter("status");
            // 验证商品属于该店铺
            Product product = productService.getById(productId);
            if (product != null && product.getShopId().equals(shop.getId())) {
                boolean success = productService.changeStatus(productId, status);
                if (success) {
                    resp.sendRedirect(req.getContextPath() + "/shop-admin?tab=products&msg=status_updated");
                } else {
                    resp.sendRedirect(req.getContextPath() + "/shop-admin?tab=products&error=status_update_failed");
                }
            } else {
                resp.sendRedirect(req.getContextPath() + "/shop-admin?tab=products&error=product_not_found");
            }
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect(req.getContextPath() + "/shop-admin?tab=products&error=status_update_failed");
        }
    }

    private void updateStock(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        HttpSession session = req.getSession();
        User currentUser = (User) session.getAttribute("currentUser");
        if (currentUser == null || !"SHOP".equals(currentUser.getRole())) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }
        Shop shop = shopService.getShopByOwner(currentUser.getId());
        if (shop == null) {
            resp.sendRedirect(req.getContextPath() + "/shop-admin");
            return;
        }
        try {
            Long productId = Long.parseLong(req.getParameter("productId"));
            Integer stock = Integer.parseInt(req.getParameter("stock"));
            if (stock < 0) {
                resp.sendRedirect(req.getContextPath() + "/shop-admin?tab=products&error=invalid_stock");
                return;
            }
            // 验证商品属于该店铺
            Product product = productService.getById(productId);
            if (product != null && product.getShopId().equals(shop.getId())) {
                product.setStock(stock);
                boolean success = productService.update(product);
                if (success) {
                    resp.sendRedirect(req.getContextPath() + "/shop-admin?tab=products&msg=stock_updated");
                } else {
                    resp.sendRedirect(req.getContextPath() + "/shop-admin?tab=products&error=stock_update_failed");
                }
            } else {
                resp.sendRedirect(req.getContextPath() + "/shop-admin?tab=products&error=product_not_found");
            }
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect(req.getContextPath() + "/shop-admin?tab=products&error=stock_update_failed");
        }
    }

    private void refundOrder(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        HttpSession session = req.getSession();
        User currentUser = (User) session.getAttribute("currentUser");
        if (currentUser == null || !"SHOP".equals(currentUser.getRole())) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }
        Shop shop = shopService.getShopByOwner(currentUser.getId());
        if (shop == null) {
            resp.sendRedirect(req.getContextPath() + "/shop-admin");
            return;
        }
        String orderNo = req.getParameter("orderNo");
        Order order = orderService.getByOrderNo(orderNo);
        // 验证订单属于该店铺
        if (order != null && order.getShopId().equals(shop.getId())) {
            // 只有已支付或已发货的订单可以退款
            if ("PAID".equals(order.getStatus()) || "SHIPPED".equals(order.getStatus())) {
                orderService.refund(orderNo);
            }
        }
        resp.sendRedirect(req.getContextPath() + "/shop-admin");
    }
}



