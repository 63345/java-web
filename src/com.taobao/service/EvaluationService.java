package com.taobao.service;

import com.taobao.dao.EvaluationDao;
import com.taobao.dao.OrderDao;
import com.taobao.model.Evaluation;
import com.taobao.model.Order;

import java.util.List;

public class EvaluationService {

    private final EvaluationDao evaluationDao = new EvaluationDao();
    private final OrderDao orderDao = new OrderDao();

    public boolean addEvaluation(String orderNo, Long productId, Long customerId, int stars, String content) {
        Order order = orderDao.findByOrderNo(orderNo);
        if (order == null || !order.getCustomerId().equals(customerId)) {
            return false;
        }
        Evaluation evaluation = new Evaluation();
        evaluation.setOrderId(order.getId());
        evaluation.setProductId(productId);
        evaluation.setCustomerId(customerId);
        evaluation.setStars(stars);
        evaluation.setContent(content);
        boolean ok = evaluationDao.save(evaluation) > 0;
        if (ok) {
            orderDao.updateStatus(orderNo, "COMMENTED");
        }
        return ok;
    }

    public List<Evaluation> listProductEvaluations(Long productId) {
        return evaluationDao.listByProduct(productId);
    }
}


