package com.taobao.web;

import com.taobao.model.Category;
import com.taobao.model.Product;
import com.taobao.service.CategoryService;
import com.taobao.service.EvaluationService;
import com.taobao.service.ProductService;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.math.BigDecimal;
import java.util.List;

@WebServlet("/product")
public class ProductServlet extends HttpServlet {

    private final ProductService productService = new ProductService();
    private final EvaluationService evaluationService = new EvaluationService();
    private final CategoryService categoryService = new CategoryService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // 设置响应编码，防止乱码
        resp.setCharacterEncoding("UTF-8");
        resp.setContentType("text/html;charset=UTF-8");
        
        // 注意：GET请求的URL参数编码需要在获取参数时手动处理
        // setCharacterEncoding只对POST请求的请求体有效

        String action = req.getParameter("action");
        if ("detail".equals(action)) {
            showDetail(req, resp);
        } else if ("search".equals(action)) {
            search(req, resp);
        } else if ("category".equals(action)) {
            listByCategory(req, resp);
        } else {
            list(req, resp);
        }
    }

    private void fillCategories(HttpServletRequest req) {
        List<Category> categories = categoryService.listAll();
        req.setAttribute("categories", categories);
    }

    private void list(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        List<Product> products = productService.listOnSaleProducts();
        fillCategories(req);
        req.setAttribute("products", products);
        req.getRequestDispatcher("/product_list.jsp").forward(req, resp);
    }

    private void listByCategory(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String categoryIdStr = req.getParameter("categoryId");
        Long categoryId = Long.parseLong(categoryIdStr);
        List<Product> products = productService.listByCategory(categoryId);
        Category currentCategory = categoryService.getById(categoryId);
        fillCategories(req);
        req.setAttribute("products", products);
        req.setAttribute("currentCategory", currentCategory);
        req.getRequestDispatcher("/product_list.jsp").forward(req, resp);
    }

    private void search(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        // 获取搜索参数（编码已在CharacterEncodingFilter中处理）
        String keyword = req.getParameter("keyword");
        String categoryIdStr = req.getParameter("categoryId");
        String minPriceStr = req.getParameter("minPrice");
        String maxPriceStr = req.getParameter("maxPrice");

        // 解析参数
        Long categoryId = null;
        if (categoryIdStr != null && !categoryIdStr.trim().isEmpty()) {
            try {
                categoryId = Long.parseLong(categoryIdStr);
            } catch (NumberFormatException e) {
                // 忽略无效的分类ID
            }
        }

        BigDecimal minPrice = null;
        if (minPriceStr != null && !minPriceStr.trim().isEmpty()) {
            try {
                minPrice = new BigDecimal(minPriceStr);
            } catch (NumberFormatException e) {
                // 忽略无效的价格
            }
        }

        BigDecimal maxPrice = null;
        if (maxPriceStr != null && !maxPriceStr.trim().isEmpty()) {
            try {
                maxPrice = new BigDecimal(maxPriceStr);
            } catch (NumberFormatException e) {
                // 忽略无效的价格
            }
        }

        // 使用高级搜索方法
        List<Product> products = productService.advancedSearch(keyword, categoryId, minPrice, maxPrice);

        // 设置分类信息
        fillCategories(req);
        if (categoryId != null) {
            Category currentCategory = categoryService.getById(categoryId);
            req.setAttribute("currentCategory", currentCategory);
        }

        // 设置搜索条件用于页面回显
        req.setAttribute("products", products);
        req.setAttribute("keyword", keyword != null ? keyword : "");
        req.setAttribute("selectedCategoryId", categoryId);
        req.setAttribute("minPrice", minPriceStr != null ? minPriceStr : "");
        req.setAttribute("maxPrice", maxPriceStr != null ? maxPriceStr : "");

        req.getRequestDispatcher("/product_list.jsp").forward(req, resp);
    }

    private void showDetail(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String idStr = req.getParameter("id");
        Long id = Long.parseLong(idStr);
        Product product = productService.getById(id);
        Category category = null;
        if (product != null && product.getCategoryId() != null && product.getCategoryId() > 0) {
            category = categoryService.getById(product.getCategoryId());
        }
        req.setAttribute("product", product);
        req.setAttribute("category", category);
        req.setAttribute("evaluations", evaluationService.listProductEvaluations(id));
        req.getRequestDispatcher("/product_detail.jsp").forward(req, resp);
    }
}


