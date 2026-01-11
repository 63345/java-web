package com.taobao.web;

import com.taobao.model.CartItem;
import com.taobao.model.Logistics;
import com.taobao.model.Order;
import com.taobao.model.OrderItem;
import com.taobao.model.User;
import com.taobao.service.OrderService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

@WebServlet("/order")
public class OrderServlet extends HttpServlet {

    private final OrderService orderService = new OrderService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        if ("detail".equals(action)) {
            detail(req, resp);
        } else {
            resp.sendRedirect(req.getContextPath() + "/user-center");
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        if ("create".equals(action)) {
            create(req, resp);
        } else if ("pay".equals(action)) {
            pay(req, resp);
        } else if ("receive".equals(action)) {
            receive(req, resp);
        }
    }

    private void detail(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        User currentUser = (User) session.getAttribute("currentUser");
        if (currentUser == null) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        String orderNo = req.getParameter("orderNo");
        if (orderNo == null || orderNo.trim().isEmpty()) {
            resp.sendRedirect(req.getContextPath() + "/user-center");
            return;
        }

        Order order = orderService.getByOrderNo(orderNo);
        if (order == null || !order.getCustomerId().equals(currentUser.getId())) {
            resp.sendRedirect(req.getContextPath() + "/user-center");
            return;
        }

        // 获取订单明细
        List<OrderItem> orderItems = orderService.getOrderItems(order.getId());
        
        // 获取物流信息
        Logistics logistics = orderService.getLogistics(order.getId());
        
        // 获取每个商品的详细信息（用于显示图片）
        com.taobao.service.ProductService productService = new com.taobao.service.ProductService();
        java.util.Map<Long, com.taobao.model.Product> productMap = new java.util.HashMap<>();
        for (OrderItem item : orderItems) {
            com.taobao.model.Product product = productService.getById(item.getProductId());
            if (product != null) {
                productMap.put(item.getProductId(), product);
            }
        }

        req.setAttribute("order", order);
        req.setAttribute("orderItems", orderItems);
        req.setAttribute("logistics", logistics);
        req.setAttribute("productMap", productMap);
        req.getRequestDispatcher("/order_detail.jsp").forward(req, resp);
    }

    private void create(HttpServletRequest req, HttpServletResponse resp) throws IOException, ServletException {
        HttpSession session = req.getSession();
        User currentUser = (User) session.getAttribute("currentUser");
        if (currentUser == null) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }
        String address = req.getParameter("address");
        @SuppressWarnings("unchecked")
        Map<Long, CartItem> cart = (Map<Long, CartItem>) session.getAttribute("cart");
        if (cart == null || cart.isEmpty()) {
            req.setAttribute("msg", "购物车为空");
            req.getRequestDispatcher("/cart.jsp").forward(req, resp);
            return;
        }
        List<CartItem> items = new ArrayList<>(cart.values());
        String orderNo = orderService.createOrderFromCart(currentUser.getId(), items, address);
        if (orderNo != null) {
            session.removeAttribute("cart");
            req.setAttribute("orderNo", orderNo);
            req.getRequestDispatcher("/order_success.jsp").forward(req, resp);
        } else {
            req.setAttribute("msg", "下单失败");
            req.getRequestDispatcher("/cart.jsp").forward(req, resp);
        }
    }

    private void pay(HttpServletRequest req, HttpServletResponse resp) throws IOException, ServletException {
        String orderNo = req.getParameter("orderNo");
        boolean ok = orderService.pay(orderNo);
        Order order = orderService.getByOrderNo(orderNo);
        if (order == null) {
            req.setAttribute("payResult", "fail");
            req.getRequestDispatcher("/pay_result.jsp").forward(req, resp);
            return;
        }
        req.setAttribute("order", order);
        req.setAttribute("payResult", ok ? "success" : "fail");
        req.getRequestDispatcher("/pay_result.jsp").forward(req, resp);
    }

    private void receive(HttpServletRequest req, HttpServletResponse resp) throws IOException, ServletException {
        String orderNo = req.getParameter("orderNo");
        boolean ok = orderService.receive(orderNo);
        Order order = orderService.getByOrderNo(orderNo);
        req.setAttribute("order", order);
        req.setAttribute("receiveResult", ok ? "success" : "fail");
        req.getRequestDispatcher("/receive_result.jsp").forward(req, resp);
    }
}


