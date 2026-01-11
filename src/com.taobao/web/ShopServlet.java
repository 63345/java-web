package com.taobao.web;

import com.taobao.model.Shop;
import com.taobao.model.User;
import com.taobao.service.ShopService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/shop")
public class ShopServlet extends HttpServlet {

    private final ShopService shopService = new ShopService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        HttpSession session = req.getSession();
        User currentUser = (User) session.getAttribute("currentUser");

        if (currentUser == null) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        if ("create".equals(action)) {
            // 检查是否已有店铺
            Shop existingShop = shopService.getShopByOwner(currentUser.getId());
            if (existingShop != null) {
                resp.sendRedirect(req.getContextPath() + "/shop-admin");
                return;
            }
            req.getRequestDispatcher("/shop_create.jsp").forward(req, resp);
        } else {
            resp.sendRedirect(req.getContextPath() + "/shop-admin");
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        HttpSession session = req.getSession();
        User currentUser = (User) session.getAttribute("currentUser");

        if (currentUser == null || !"SHOP".equals(currentUser.getRole())) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        if ("create".equals(action)) {
            createShop(req, resp, currentUser);
        }
    }

    // 在doPost方法中，修改createShop方法以更好地处理图片
    private void createShop(HttpServletRequest req, HttpServletResponse resp, User currentUser) throws IOException {
        // 检查是否已有店铺
        Shop existingShop = shopService.getShopByOwner(currentUser.getId());
        if (existingShop != null) {
            resp.sendRedirect(req.getContextPath() + "/shop-admin");
            return;
        }

        Shop shop = new Shop();
        shop.setOwnerId(currentUser.getId());
        shop.setName(req.getParameter("name"));
        shop.setDescription(req.getParameter("description"));

        // 处理Logo
        String logoUrl = req.getParameter("logo");
        if (logoUrl == null || logoUrl.trim().isEmpty()) {
            // 使用默认Logo
            logoUrl = req.getContextPath() + "/uploads/default-shop-logo.png";
        }
        shop.setLogo(logoUrl);
        shop.setStatus("PENDING"); // 待审核状态

        long shopId = shopService.createShop(shop);
        if (shopId > 0) {
            resp.sendRedirect(req.getContextPath() + "/shop-admin");
        } else {
            resp.sendRedirect(req.getContextPath() + "/shop?action=create&error=1");
        }
    }
}

