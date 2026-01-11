package com.taobao.web;

import com.taobao.model.User;
import com.taobao.service.UserService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/user")
public class UserServlet extends HttpServlet {

    private UserService userService = new UserService();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");

        if ("changePassword".equals(action)) {
            changePassword(req, resp);
        } else {
            resp.sendError(HttpServletResponse.SC_BAD_REQUEST, "无效的操作");
        }
    }

    private void changePassword(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        User currentUser = (User) session.getAttribute("currentUser");

        if (currentUser == null) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        String currentPassword = req.getParameter("currentPassword");
        String newPassword = req.getParameter("newPassword");
        String confirmPassword = req.getParameter("confirmPassword");

        // 基本验证
        if (currentPassword == null || currentPassword.trim().isEmpty()) {
            session.setAttribute("errorMessage", "当前密码不能为空");
            resp.sendRedirect(req.getContextPath() + "/user-center?tab=account");
            return;
        }

        if (newPassword == null || newPassword.trim().isEmpty()) {
            session.setAttribute("errorMessage", "新密码不能为空");
            resp.sendRedirect(req.getContextPath() + "/user-center?tab=account");
            return;
        }

        if (newPassword.length() < 6) {
            session.setAttribute("errorMessage", "新密码长度不能少于6位");
            resp.sendRedirect(req.getContextPath() + "/user-center?tab=account");
            return;
        }

        if (!newPassword.equals(confirmPassword)) {
            session.setAttribute("errorMessage", "两次输入的新密码不一致");
            resp.sendRedirect(req.getContextPath() + "/user-center?tab=account");
            return;
        }

        // 调用服务修改密码
        boolean success = userService.changePassword(currentUser.getId(), currentPassword, newPassword);

        if (success) {
            session.setAttribute("successMessage", "密码修改成功");

            // 更新session中的用户信息（如果需要的话，可以重新从数据库加载）
            User updatedUser = userService.getUserById(currentUser.getId());
            if (updatedUser != null) {
                // 保持其他字段不变，只更新密码
                currentUser.setPassword(updatedUser.getPassword());
                session.setAttribute("currentUser", currentUser);
            }
        } else {
            session.setAttribute("errorMessage", "密码修改失败，请检查当前密码是否正确");
        }

        resp.sendRedirect(req.getContextPath() + "/user-center?tab=account");
    }
}