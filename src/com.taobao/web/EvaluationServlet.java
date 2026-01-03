package com.taobao.web;

import com.taobao.model.Order;
import com.taobao.model.OrderItem;
import com.taobao.model.User;
import com.taobao.service.EvaluationService;
import com.taobao.service.OrderService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet("/evaluation")
public class EvaluationServlet extends HttpServlet {

    private final EvaluationService evaluationService = new EvaluationService();
    private final OrderService orderService = new OrderService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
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

        // 验证订单是否属于当前用户
        Order order = orderService.getByOrderNo(orderNo);
        if (order == null || !order.getCustomerId().equals(currentUser.getId())) {
            resp.sendRedirect(req.getContextPath() + "/user-center");
            return;
        }

        // 获取订单中的所有商品
        List<OrderItem> orderItems = orderService.getOrderItems(order.getId());

        req.setAttribute("order", order);
        req.setAttribute("orderItems", orderItems);
        req.getRequestDispatcher("/evaluation.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        User currentUser = (User) session.getAttribute("currentUser");
        if (currentUser == null) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }
        String orderNo = req.getParameter("orderNo");
        Long productId = Long.parseLong(req.getParameter("productId"));
        int stars = Integer.parseInt(req.getParameter("stars"));
        String content = req.getParameter("content");
        boolean ok = evaluationService.addEvaluation(orderNo, productId, currentUser.getId(), stars, content);
        if (ok) {
            // 评价成功后跳转到被评价商品的详情页
            resp.sendRedirect(req.getContextPath() + "/product?action=detail&id=" + productId);
        } else {
            // 评价失败时跳转到个人中心（通过servlet加载数据）
            resp.sendRedirect(req.getContextPath() + "/user-center");
        }
    }
}