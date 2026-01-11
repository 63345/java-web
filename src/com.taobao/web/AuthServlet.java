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

@WebServlet("/auth")
public class AuthServlet extends HttpServlet {

    private final UserService userService = new UserService();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        if ("login".equals(action)) {
            login(req, resp);
        } else if ("register".equals(action)) {
            register(req, resp);
        } else if ("logout".equals(action)) {
            logout(req, resp);
        }
    }

    private void login(HttpServletRequest req, HttpServletResponse resp) throws IOException, ServletException {
        String username = req.getParameter("username");
        String password = req.getParameter("password");
        User user = userService.login(username, password);
        if (user != null) {
            HttpSession session = req.getSession();
            session.setAttribute("currentUser", user);
            // 根据用户角色跳转到不同页面
            String role = user.getRole();
            if ("ADMIN".equals(role)) {
                // 运营商角色：跳转到运营商后台
                resp.sendRedirect(req.getContextPath() + "/admin");
            } else if ("SHOP".equals(role)) {
                // 店铺角色：跳转到店铺管理
                resp.sendRedirect(req.getContextPath() + "/shop-admin");
            } else if ("CUSTOMER".equals(role) || role == null) {
                // CUSTOMER 角色：跳转到首页（顾客页面）
                resp.sendRedirect(req.getContextPath() + "/index.jsp");
            } else {
                // 其他未知角色：默认跳转到首页
                resp.sendRedirect(req.getContextPath() + "/index.jsp");
            }
        } else {
            req.setAttribute("msg", "用户名或密码错误");
            req.getRequestDispatcher("/login.jsp").forward(req, resp);
        }
    }

    private void register(HttpServletRequest req, HttpServletResponse resp) throws IOException, ServletException {
        String username = req.getParameter("username");
        String password = req.getParameter("password");
        String email = req.getParameter("email");
        String role = req.getParameter("role");
        // 如果没有指定角色，默认为CUSTOMER
        if (role == null || role.isEmpty()) {
            role = "CUSTOMER";
        }
        User user = new User();
        user.setUsername(username);
        user.setPassword(password);
        user.setEmail(email);
        user.setRole(role);
        user.setStatus(1);
        boolean ok = userService.register(user);
        if (ok) {
            req.setAttribute("msg", "注册成功，请登录");
            req.getRequestDispatcher("/login.jsp").forward(req, resp);
        } else {
            req.setAttribute("msg", "注册失败");
            req.getRequestDispatcher("/register.jsp").forward(req, resp);
        }
    }

    private void logout(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        req.getSession().invalidate();
        resp.sendRedirect(req.getContextPath() + "/index.jsp");
    }
}


