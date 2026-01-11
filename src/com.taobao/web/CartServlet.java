package com.taobao.web;

import com.taobao.model.CartItem;
import com.taobao.model.Product;
import com.taobao.service.ProductService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

@WebServlet("/cart")
public class CartServlet extends HttpServlet {

    private final ProductService productService = new ProductService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        if ("add".equals(action)) {
            add(req, resp);
        } else if ("remove".equals(action)) {
            remove(req, resp);
        } else if ("update".equals(action)) {
            update(req, resp);
        } else {
            showCart(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        if ("update".equals(action)) {
            update(req, resp);
        } else {
            doGet(req, resp);
        }
    }

    private void add(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        Object user = req.getSession().getAttribute("currentUser");
        if (user == null) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }
        String idStr = req.getParameter("productId");
        Long productId = Long.parseLong(idStr);
        int quantity = 1;
        String qtyStr = req.getParameter("quantity");
        if (qtyStr != null && !qtyStr.isEmpty()) {
            quantity = Integer.parseInt(qtyStr);
        }
        Product p = productService.getById(productId);
        if (p == null) {
            resp.sendRedirect(req.getContextPath() + "/index.jsp");
            return;
        }
        HttpSession session = req.getSession();
        Map<Long, CartItem> cart = getCart(session);
        CartItem item = cart.get(productId);
        if (item == null) {
            item = new CartItem();
            item.setProductId(p.getId());
            item.setProductName(p.getName());
            item.setProductImage(p.getMainImage());
            item.setProductPrice(p.getPrice());
            item.setQuantity(quantity);
            cart.put(productId, item);
        } else {
            item.setQuantity(item.getQuantity() + quantity);
        }
        session.setAttribute("cart", cart);
        resp.sendRedirect(req.getContextPath() + "/cart");
    }

    private void remove(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        String idStr = req.getParameter("productId");
        Long productId = Long.parseLong(idStr);
        HttpSession session = req.getSession();
        Map<Long, CartItem> cart = getCart(session);
        cart.remove(productId);
        session.setAttribute("cart", cart);
        resp.sendRedirect(req.getContextPath() + "/cart");
    }

    private void update(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        Object user = req.getSession().getAttribute("currentUser");
        if (user == null) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }
        String idStr = req.getParameter("productId");
        String qtyStr = req.getParameter("quantity");
        if (idStr == null || qtyStr == null) {
            resp.sendRedirect(req.getContextPath() + "/cart");
            return;
        }
        Long productId = Long.parseLong(idStr);
        int quantity = Integer.parseInt(qtyStr);
        if (quantity <= 0) {
            // 如果数量为0或负数，则删除该商品
            remove(req, resp);
            return;
        }
        HttpSession session = req.getSession();
        Map<Long, CartItem> cart = getCart(session);
        CartItem item = cart.get(productId);
        if (item != null) {
            item.setQuantity(quantity);
            session.setAttribute("cart", cart);
        }
        resp.sendRedirect(req.getContextPath() + "/cart");
    }

    private void showCart(HttpServletRequest req, HttpServletResponse resp) throws IOException, ServletException {
        HttpSession session = req.getSession();
        Map<Long, CartItem> cart = getCart(session);
        List<CartItem> items = new ArrayList<>(cart.values());
        req.setAttribute("cartItems", items);
        req.getRequestDispatcher("/cart.jsp").forward(req, resp);
    }

    @SuppressWarnings("unchecked")
    private Map<Long, CartItem> getCart(HttpSession session) {
        Object obj = session.getAttribute("cart");
        if (obj == null) {
            Map<Long, CartItem> map = new LinkedHashMap<>();
            session.setAttribute("cart", map);
            return map;
        }
        return (Map<Long, CartItem>) obj;
    }
}


