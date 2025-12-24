package com.taobao.web;

import com.taobao.model.Shop;
import com.taobao.model.User;
import com.taobao.service.AdminService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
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
        List<Shop> shops = adminService.listAllShops();
        List<User> customers = adminService.listCustomers();
        Map<String, Object> stats = adminService.loadStatistics();
        req.setAttribute("shops", shops);
        req.setAttribute("customers", customers);
        req.setAttribute("stats", stats);
        req.getRequestDispatcher("/admin_dashboard.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        if ("shopStatus".equals(action)) {
            Long shopId = Long.parseLong(req.getParameter("shopId"));
            String status = req.getParameter("status");
            adminService.changeShopStatus(shopId, status);
        } else if ("userStatus".equals(action)) {
            Long userId = Long.parseLong(req.getParameter("userId"));
            int status = Integer.parseInt(req.getParameter("status"));
            adminService.changeUserStatus(userId, status);
        }
        resp.sendRedirect(req.getContextPath() + "/admin");
    }
}



