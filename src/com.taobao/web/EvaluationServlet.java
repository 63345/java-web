package com.taobao.web;

import com.taobao.model.User;
import com.taobao.service.EvaluationService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/evaluation")
public class EvaluationServlet extends HttpServlet {

    private final EvaluationService evaluationService = new EvaluationService();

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



