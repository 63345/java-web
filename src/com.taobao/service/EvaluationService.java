package com.taobao.service;

import com.taobao.dao.EvaluationDao;
import com.taobao.dao.OrderDao;
import com.taobao.dao.OrderItemDao;
import com.taobao.model.Evaluation;
import com.taobao.model.Order;
import com.taobao.model.OrderItem;

import java.util.List;

public class EvaluationService {

    private final EvaluationDao evaluationDao = new EvaluationDao();
    private final OrderDao orderDao = new OrderDao();
    private final OrderItemDao orderItemDao = new OrderItemDao();

    public boolean addEvaluation(String orderNo, Long productId, Long customerId, int stars, String content) {
        Order order = orderDao.findByOrderNo(orderNo);
        if (order == null || !order.getCustomerId().equals(customerId)) {
            return false;
        }

        // 检查订单中是否包含该商品
        List<OrderItem> orderItems = orderItemDao.findByOrderId(order.getId());
        boolean productInOrder = false;
        for (OrderItem item : orderItems) {
            if (item.getProductId().equals(productId)) {
                productInOrder = true;
                break;
            }
        }

        if (!productInOrder) {
            return false;
        }

        // 检查是否已评价过该商品（可选）
        List<Evaluation> existingEvals = evaluationDao.listByProduct(productId);
        for (Evaluation eval : existingEvals) {
            if (eval.getOrderId().equals(order.getId()) && eval.getCustomerId().equals(customerId)) {
                return false; // 已经评价过
            }
        }

        Evaluation evaluation = new Evaluation();
        evaluation.setOrderId(order.getId());
        evaluation.setProductId(productId);
        evaluation.setCustomerId(customerId);
        evaluation.setStars(stars);
        evaluation.setContent(content);
        boolean ok = evaluationDao.save(evaluation) > 0;
        if (ok) {
            // 检查是否所有商品都已评价
            boolean allCommented = true;
            for (OrderItem item : orderItems) {
                boolean itemCommented = false;
                for (Evaluation eval : evaluationDao.listByProduct(item.getProductId())) {
                    if (eval.getOrderId().equals(order.getId())) {
                        itemCommented = true;
                        break;
                    }
                }
                if (!itemCommented) {
                    allCommented = false;
                    break;
                }
            }

            if (allCommented) {
                orderDao.updateStatus(orderNo, "COMMENTED");
            }
        }
        return ok;
    }

    public List<Evaluation> listProductEvaluations(Long productId) {
        return evaluationDao.listByProduct(productId);
    }

    public boolean hasEvaluated(Long orderId, Long productId, Long customerId) {
        List<Evaluation> evaluations = evaluationDao.listByProduct(productId);
        for (Evaluation eval : evaluations) {
            if (eval.getOrderId().equals(orderId) && eval.getCustomerId().equals(customerId)) {
                return true;
            }
        }
        return false;
    }
}