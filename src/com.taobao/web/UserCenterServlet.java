package com.taobao.web;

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
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@WebServlet("/user-center")
public class UserCenterServlet extends HttpServlet {

    private final OrderService orderService = new OrderService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        User currentUser = (User) session.getAttribute("currentUser");
        if (currentUser == null) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }
        List<Order> orders = orderService.listCustomerOrders(currentUser.getId());
        Map<Long, Logistics> logisticsMap = new HashMap<>();
        Map<Long, List<OrderItem>> orderItemsMap = new HashMap<>();
        for (Order order : orders) {
            Logistics logistics = orderService.getLogistics(order.getId());
            logisticsMap.put(order.getId(), logistics);
            List<OrderItem> orderItems = orderService.getOrderItems(order.getId());
            orderItemsMap.put(order.getId(), orderItems);
        }
        req.setAttribute("orders", orders);
        req.setAttribute("logisticsMap", logisticsMap);
        req.setAttribute("orderItemsMap", orderItemsMap);
        req.getRequestDispatcher("/user_center.jsp").forward(req, resp);
    }
}


