package com.taobao.service;

import com.taobao.common.DBUtil;
import com.taobao.dao.LogisticsDao;
import com.taobao.dao.OrderDao;
import com.taobao.dao.OrderItemDao;
import com.taobao.dao.ProductDao;
import com.taobao.model.CartItem;
import com.taobao.model.Logistics;
import com.taobao.model.Order;
import com.taobao.model.OrderItem;
import com.taobao.model.Product;

import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.*;

public class OrderService {

    private final OrderDao orderDao = new OrderDao();
    private final OrderItemDao orderItemDao = new OrderItemDao();
    private final ProductDao productDao = new ProductDao();
    private final LogisticsDao logisticsDao = new LogisticsDao();

    public Order getByOrderNo(String orderNo) {
        return orderDao.findByOrderNo(orderNo);
    }

    /**
     * 根据购物车创建订单（简化：默认同一店铺）
     */
    public String createOrderFromCart(Long customerId, List<CartItem> cartItems, String address) {
        if (cartItems == null || cartItems.isEmpty()) {
            return null;
        }
        BigDecimal total = BigDecimal.ZERO;
        Long shopId = null;
        for (CartItem item : cartItems) {
            Product p = productDao.findById(item.getProductId());
            if (p == null) {
                continue;
            }
            if (shopId == null) {
                shopId = p.getShopId();
            }
            BigDecimal subtotal = p.getPrice().multiply(new BigDecimal(item.getQuantity()));
            total = total.add(subtotal);
        }
        if (shopId == null) {
            return null;
        }
        Order order = new Order();
        order.setOrderNo(generateOrderNo());
        order.setCustomerId(customerId);
        order.setShopId(shopId);
        order.setTotalAmount(total);
        order.setStatus("WAIT_PAY");
        order.setAddress(address);
        order.setPayType("ALIPAY");
        order.setCreateTime(new Date());
        int rows = orderDao.save(order);
        if (rows <= 0) {
            return null;
        }
        // 保存订单明细
        for (CartItem item : cartItems) {
            Product p = productDao.findById(item.getProductId());
            if (p == null) {
                continue;
            }
            OrderItem oi = new OrderItem();
            oi.setOrderId(order.getId());
            oi.setProductId(p.getId());
            oi.setProductName(p.getName());
            oi.setProductPrice(p.getPrice());
            oi.setQuantity(item.getQuantity());
            oi.setSubtotal(p.getPrice().multiply(new BigDecimal(item.getQuantity())));
            orderItemDao.save(oi);
        }
        return order.getOrderNo();
    }

    public boolean pay(String orderNo) {
        Order order = orderDao.findByOrderNo(orderNo);
        if (order == null) {
            return false;
        }
        
        // 如果订单已经支付过，避免重复更新库存和销量
        if ("PAID".equals(order.getStatus())) {
            return true;
        }
        
        // 更新订单状态和支付时间
        int r1 = orderDao.updateStatus(orderNo, "PAID");
        int r2 = orderDao.updatePayTime(orderNo);
        
        // 更新商品库存和销量：减少库存，增加销量
        if (r1 > 0 && r2 > 0) {
            List<OrderItem> orderItems = orderItemDao.findByOrderId(order.getId());
            for (OrderItem item : orderItems) {
                // 减少库存
                productDao.decreaseStock(item.getProductId(), item.getQuantity());
                // 增加销量
                productDao.increaseSalesVolume(item.getProductId(), item.getQuantity());
            }
        }
        
        return r1 > 0 && r2 > 0;
    }

    public boolean receive(String orderNo) {
        int r1 = orderDao.updateStatus(orderNo, "RECEIVED");
        int r2 = orderDao.updateReceiveTime(orderNo);
        return r1 > 0 && r2 > 0;
    }

    public boolean ship(String orderNo, String company, String trackingNo) {
        Order order = orderDao.findByOrderNo(orderNo);
        if (order == null) {
            return false;
        }
        // 订单状态机：只有已支付的订单可以发货
        if (!"PAID".equals(order.getStatus())) {
            return false;
        }
        Logistics logistics = logisticsDao.findByOrderId(order.getId());
        if (logistics == null) {
            logistics = new Logistics();
            logistics.setOrderId(order.getId());
            logistics.setCompany(company);
            logistics.setTrackingNo(trackingNo);
            logistics.setStatus("IN_TRANSIT");
            logisticsDao.save(logistics);
        } else {
            logisticsDao.updateStatus(order.getId(), "IN_TRANSIT");
        }
        return orderDao.updateShipInfo(orderNo) > 0;
    }

    public boolean refund(String orderNo) {
        Order order = orderDao.findByOrderNo(orderNo);
        if (order == null) {
            return false;
        }
        // 订单状态机：只有已支付或已发货的订单可以退款
        if ("PAID".equals(order.getStatus()) || "SHIPPED".equals(order.getStatus())) {
            return orderDao.updateStatus(orderNo, "CANCELLED") > 0;
        }
        return false;
    }

    public Logistics getLogistics(Long orderId) {
        return logisticsDao.findByOrderId(orderId);
    }

    public List<OrderItem> getOrderItems(Long orderId) {
        return orderItemDao.findByOrderId(orderId);
    }

//    public List<Order> listCustomerOrders(Long customerId) {
//        try {
//            ResultSet rs = orderDao.listByCustomer(customerId);
//            List<Order> list = new ArrayList<>();
//            while (rs.next()) {
//                list.add(mapRow(rs));
//            }
//            rs.getStatement().getConnection().close();
//            return list;
//        } catch (SQLException e) {
//            e.printStackTrace();
//        }
//        return new ArrayList<>();
//    }
//
//    public List<Order> listShopOrders(Long shopId) {
//        try {
//            ResultSet rs = orderDao.listByShop(shopId);
//            List<Order> list = new ArrayList<>();
//            while (rs.next()) {
//                list.add(mapRow(rs));
//            }
//            rs.getStatement().getConnection().close();
//            return list;
//        } catch (SQLException e) {
//            e.printStackTrace();
//        }
//        return new ArrayList<>();
//    }

    private String generateOrderNo() {
        return System.currentTimeMillis() + UUID.randomUUID().toString().substring(0, 6);
    }

    private Order mapRow(ResultSet rs) throws SQLException {
        Order o = new Order();
        o.setId(rs.getLong("id"));
        o.setOrderNo(rs.getString("order_no"));
        o.setCustomerId(rs.getLong("customer_id"));
        o.setShopId(rs.getLong("shop_id"));
        o.setTotalAmount(rs.getBigDecimal("total_amount"));
        o.setStatus(rs.getString("status"));
        o.setAddress(rs.getString("address"));
        o.setPayType(rs.getString("pay_type"));
        o.setCreateTime(rs.getTimestamp("create_time"));
        o.setPayTime(rs.getTimestamp("pay_time"));
        o.setShipTime(rs.getTimestamp("ship_time"));
        o.setReceiveTime(rs.getTimestamp("receive_time"));
        return o;
    }

    // 新增：根据店铺ID、关键词和状态查询订单
    public List<Order> searchOrdersByShop(Long shopId, String keyword, String status) {
        if (shopId == null) {
            return new ArrayList<>();
        }
        return orderDao.searchByShop(shopId, keyword, status);
    }

    // 修改：适配新的DAO方法
    public List<Order> listCustomerOrders(Long customerId) {
        return orderDao.listByCustomer(customerId);
    }

    // 修改：适配新的DAO方法
    public List<Order> listShopOrders(Long shopId) {
        return orderDao.listByShop(shopId);
    }


    // 新增：批量获取订单的商品项信息
    public Map<Long, List<Object[]>> getBatchOrderItemsInfo(List<Order> orders) {
        Map<Long, List<Object[]>> orderItemsMap = new HashMap<>();
        if (orders == null || orders.isEmpty()) {
            return orderItemsMap;
        }

        // 构建IN查询
        StringBuilder orderIds = new StringBuilder();
        for (int i = 0; i < orders.size(); i++) {
            if (i > 0) orderIds.append(",");
            orderIds.append(orders.get(i).getId());
        }

        String sql = "SELECT oi.order_id, oi.product_name, oi.product_price, oi.quantity, oi.subtotal, p.main_image " +
                "FROM order_item oi " +
                "LEFT JOIN product p ON oi.product_id = p.id " +
                "WHERE oi.order_id IN (" + orderIds + ") " +
                "ORDER BY oi.order_id";

        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Long orderId = rs.getLong("order_id");

                Object[] item = new Object[5];
                item[0] = rs.getString("product_name");      // 商品名称
                item[1] = rs.getBigDecimal("product_price"); // 单价
                item[2] = rs.getInt("quantity");            // 数量
                item[3] = rs.getBigDecimal("subtotal");     // 小计
                item[4] = rs.getString("main_image");       // 商品图片

                // 添加到对应订单的商品列表中
                if (!orderItemsMap.containsKey(orderId)) {
                    orderItemsMap.put(orderId, new ArrayList<>());
                }
                orderItemsMap.get(orderId).add(item);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return orderItemsMap;
    }

    // 修改原来的getOrderItemsInfo方法，使用批量查询
    public List<Object[]> getOrderItemsInfo(Long orderId) {
        Order order = new Order();
        order.setId(orderId);
        List<Order> orderList = new ArrayList<>();
        orderList.add(order);

        Map<Long, List<Object[]>> map = getBatchOrderItemsInfo(orderList);
        return map.getOrDefault(orderId, new ArrayList<>());
    }
}


