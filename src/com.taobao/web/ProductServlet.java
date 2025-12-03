package com.taobao.web;

import com.taobao.model.Product;
import com.taobao.service.EvaluationService;
import com.taobao.service.ProductService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/product")
public class ProductServlet extends HttpServlet {

    private final ProductService productService = new ProductService();
    private final EvaluationService evaluationService = new EvaluationService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String action = req.getParameter("action");
        if ("detail".equals(action)) {
            showDetail(req, resp);
        } else if ("search".equals(action)) {
            search(req, resp);
        } else {
            list(req, resp);
        }
    }

    private void list(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        List<Product> products = productService.listOnSaleProducts();
        req.setAttribute("products", products);
        req.getRequestDispatcher("/product_list.jsp").forward(req, resp);
    }

    private void search(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String keyword = req.getParameter("keyword");
        List<Product> products = productService.search(keyword);
        req.setAttribute("products", products);
        req.setAttribute("keyword", keyword);
        req.getRequestDispatcher("/product_list.jsp").forward(req, resp);
    }

    private void showDetail(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String idStr = req.getParameter("id");
        Long id = Long.parseLong(idStr);
        Product product = productService.getById(id);
        req.setAttribute("product", product);
        req.setAttribute("evaluations", evaluationService.listProductEvaluations(id));
        req.getRequestDispatcher("/product_detail.jsp").forward(req, resp);
    }
}


