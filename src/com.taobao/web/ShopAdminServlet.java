package com.taobao.web;

import com.taobao.model.Order;
import com.taobao.model.Product;
import com.taobao.model.Shop;
import com.taobao.model.User;
import com.taobao.service.OrderService;
import com.taobao.service.ProductService;
import com.taobao.service.ShopService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.math.BigDecimal;
import java.util.List;

@WebServlet("/shop-admin")
public class ShopAdminServlet extends HttpServlet {

    private final ShopService shopService = new ShopService();
    private final ProductService productService = new ProductService();
    private final OrderService orderService = new OrderService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        User currentUser = (User) session.getAttribute("currentUser");
        if (currentUser == null || !"SHOP".equals(currentUser.getRole())) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }
        Shop shop = shopService.getShopByOwner(currentUser.getId());
        List<Product> products = productService.listByShop(shop.getId());
        List<Order> orders = orderService.listShopOrders(shop.getId());
        req.setAttribute("shop", shop);
        req.setAttribute("products", products);
        req.setAttribute("orders", orders);
        req.getRequestDispatcher("/shop_admin.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        if ("createProduct".equals(action)) {
            createProduct(req, resp);
        } else if ("updateProduct".equals(action)) {
            updateProduct(req, resp);
        } else if ("ship".equals(action)) {
            shipOrder(req, resp);
        }
    }

    private void createProduct(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        HttpSession session = req.getSession();
        User currentUser = (User) session.getAttribute("currentUser");
        Shop shop = shopService.getShopByOwner(currentUser.getId());
        Product product = new Product();
        product.setShopId(shop.getId());
        product.setCategoryId(0L);
        product.setName(req.getParameter("name"));
        product.setPrice(new BigDecimal(req.getParameter("price")));
        product.setStock(Integer.parseInt(req.getParameter("stock")));
        product.setDescription(req.getParameter("description"));
        product.setMainImage(req.getParameter("mainImage"));
        product.setStatus("ON_SALE");
        productService.create(product);
        resp.sendRedirect(req.getContextPath() + "/shop-admin");
    }

    private void updateProduct(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        HttpSession session = req.getSession();
        User currentUser = (User) session.getAttribute("currentUser");
        Shop shop = shopService.getShopByOwner(currentUser.getId());
        Product product = new Product();
        product.setId(Long.parseLong(req.getParameter("productId")));
        product.setShopId(shop.getId());
        product.setCategoryId(0L);
        product.setName(req.getParameter("name"));
        product.setPrice(new BigDecimal(req.getParameter("price")));
        product.setStock(Integer.parseInt(req.getParameter("stock")));
        product.setDescription(req.getParameter("description"));
        product.setMainImage(req.getParameter("mainImage"));
        product.setStatus(req.getParameter("status"));
        productService.update(product);
        resp.sendRedirect(req.getContextPath() + "/shop-admin");
    }

    private void shipOrder(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        String orderNo = req.getParameter("orderNo");
        String company = req.getParameter("company");
        String trackingNo = req.getParameter("trackingNo");
        orderService.ship(orderNo, company, trackingNo);
        resp.sendRedirect(req.getContextPath() + "/shop-admin");
    }
}



