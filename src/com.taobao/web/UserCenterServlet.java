package com.taobao.web;

import com.taobao.model.Evaluation;
import com.taobao.model.Logistics;
import com.taobao.model.Order;
import com.taobao.model.OrderItem;
import com.taobao.model.Product;
import com.taobao.model.User;
import com.taobao.service.EvaluationService;
import com.taobao.service.OrderService;
import com.taobao.service.ProductService;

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
import java.util.stream.Collectors;

@WebServlet("/user-center")
public class UserCenterServlet extends HttpServlet {

    private final OrderService orderService = new OrderService();
    private final EvaluationService evaluationService = new EvaluationService();
    private final ProductService productService = new ProductService();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        User currentUser = (User) session.getAttribute("currentUser");
        if (currentUser == null) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }
        List<Order> allOrders = orderService.listCustomerOrders(currentUser.getId());
        
        // 获取状态筛选参数
        String statusFilter = req.getParameter("status");
        List<Order> orders = allOrders;
        if (statusFilter != null && !statusFilter.isEmpty()) {
            final String filter = statusFilter;
            orders = allOrders.stream()
                    .filter(order -> {
                        if ("WAIT_PAY".equals(filter)) return "WAIT_PAY".equals(order.getStatus());
                        if ("PAID".equals(filter)) return "PAID".equals(order.getStatus());
                        if ("SHIPPED".equals(filter)) return "SHIPPED".equals(order.getStatus());
                        if ("RECEIVED".equals(filter)) return "RECEIVED".equals(order.getStatus());
                        if ("COMMENTED".equals(filter)) return "COMMENTED".equals(order.getStatus());
                        return true;
                    })
                    .collect(Collectors.toList());
        }
        
        // 传递所有订单用于计算数量
        req.setAttribute("allOrders", allOrders);
        
        Map<Long, Logistics> logisticsMap = new HashMap<>();
        Map<Long, List<OrderItem>> orderItemsMap = new HashMap<>();
        Map<String, Map<Long, Evaluation>> evaluationMap = new HashMap<>(); // orderNo -> productId -> Evaluation
        Map<Long, Product> productMap = new HashMap<>(); // productId -> Product
        
        for (Order order : orders) {
            Logistics logistics = orderService.getLogistics(order.getId());
            logisticsMap.put(order.getId(), logistics);
            List<OrderItem> orderItems = orderService.getOrderItems(order.getId());
            orderItemsMap.put(order.getId(), orderItems);
            
            // 获取每个商品的评价信息和商品信息
            Map<Long, Evaluation> productEvalMap = new HashMap<>();
            for (OrderItem item : orderItems) {
                                // 获取商品信息
                Product product = productService.getById(item.getProductId());
                if (product != null) {
                    productMap.put(item.getProductId(), product);
                }
                
                // 获取评价信息
                List<Evaluation> evals = evaluationService.listProductEvaluations(item.getProductId());
                for (Evaluation eval : evals) {
                    if (eval.getOrderId().equals(order.getId()) && eval.getCustomerId().equals(currentUser.getId())) {
                        productEvalMap.put(item.getProductId(), eval);
                        break;
                    }
                }
            }
            evaluationMap.put(order.getOrderNo(), productEvalMap);
        }
        
        req.setAttribute("orders", orders);
        req.setAttribute("logisticsMap", logisticsMap);
        req.setAttribute("orderItemsMap", orderItemsMap);
        req.setAttribute("evaluationMap", evaluationMap);
        req.setAttribute("productMap", productMap);
        req.setAttribute("statusFilter", statusFilter);
        req.getRequestDispatcher("/user_center.jsp").forward(req, resp);
    }
}


