package com.taobao.service;

import com.taobao.dao.ShopDao;
import com.taobao.dao.ShopStatisticsDao;
import com.taobao.dao.UserDao;
import com.taobao.model.Shop;
import com.taobao.model.User;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class ShopService {
    private final ShopDao shopDao = new ShopDao();
    private final UserDao userDao = new UserDao();
    private final ShopStatisticsDao shopStatisticsDao = new ShopStatisticsDao();

    // 获取店铺统计信息 - ShopAdminServlet第82行调用
    public Map<String, Object> getStatistics(Long shopId) {
        if (shopStatisticsDao != null) {
            return shopStatisticsDao.getStatistics(shopId);
        }
        // 如果没有ShopStatisticsDao，返回一个空的Map
        Map<String, Object> stats = new HashMap<>();
        stats.put("totalSales", 0);
        stats.put("totalOrders", 0);
        stats.put("totalProducts", 0);
        stats.put("onSaleProducts", 0);
        stats.put("pendingOrders", 0);
        stats.put("recent30DaysSales", 0);
        return stats;
    }

    // 更新店铺信息
    public boolean updateShopProfile(Shop shop) {
        return shopDao.updateProfile(shop) > 0;
    }

    // 更新店铺信息（包括状态和拒绝原因）
    public boolean updateShop(Shop shop) {
        try {
            // 首先更新基本资料
            boolean profileUpdated = shopDao.updateProfile(shop) > 0;

            // 如果有状态变更，更新状态
            if (shop.getStatus() != null) {
                boolean statusUpdated = shopDao.updateStatus(shop.getId(), shop.getStatus()) > 0;

                // 如果是拒绝状态且有拒绝原因，更新拒绝原因
                if ("REJECTED".equals(shop.getStatus()) && shop.getRejectReason() != null) {
                    boolean reasonUpdated = shopDao.updateRejectReason(shop.getId(), shop.getRejectReason()) > 0;
                    return profileUpdated && statusUpdated && reasonUpdated;
                }

                return profileUpdated && statusUpdated;
            }

            return profileUpdated;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    // 获取店主对应的店铺
    public Shop getShopByOwner(Long ownerId) {
        return shopDao.findByOwnerId(ownerId);
    }

    // 创建店铺 - 修复这个方法
    public long createShop(Shop shop) {
        try {
            return shopDao.save(shop);
        } catch (Exception e) {
            e.printStackTrace();
            return 0;
        }
    }

    // 修改店铺状态
    public boolean changeShopStatus(Long shopId, String status) {
        return shopDao.updateStatus(shopId, status) > 0;
    }

    // 根据ID获取店铺
    public Shop getShopById(Long shopId) {
        return shopDao.findById(shopId);
    }

    // 获取所有店铺
    public List<Shop> getAllShops() {
        return shopDao.findAll();
    }

    // 搜索店铺
    public List<Shop> searchShops(String keyword) {
        return shopDao.search(keyword);
    }

    // 删除店铺
    public boolean deleteShop(Long shopId) {
        return shopDao.delete(shopId) > 0;
    }

    // 更新拒绝原因
    public boolean updateRejectReason(Long shopId, String reason) {
        return shopDao.updateRejectReason(shopId, reason) > 0;
    }

    // 获取待审核店铺
    public List<Shop> getPendingShops() {
        List<Shop> allShops = shopDao.findAll();
        List<Shop> pendingShops = new java.util.ArrayList<>();
        for (Shop shop : allShops) {
            if ("PENDING".equals(shop.getStatus())) {
                pendingShops.add(shop);
            }
        }
        return pendingShops;
    }

    // 根据状态筛选店铺
    public List<Shop> getShopsByStatus(String status) {
        List<Shop> allShops = shopDao.findAll();
        List<Shop> filteredShops = new java.util.ArrayList<>();
        for (Shop shop : allShops) {
            if (status.equals(shop.getStatus())) {
                filteredShops.add(shop);
            }
        }
        return filteredShops;
    }

    // 更新店铺logo
    public boolean updateShopLogo(Long shopId, String logoUrl) {
        Shop shop = shopDao.findById(shopId);
        if (shop != null) {
            shop.setLogo(logoUrl);
            return shopDao.updateProfile(shop) > 0;
        }
        return false;
    }

    // 新增方法：获取带店主详细信息的店铺
    public Shop getShopWithOwner(Long shopId) {
        Shop shop = shopDao.findById(shopId);
        if (shop != null && shop.getOwnerId() != null) {
            User owner = userDao.findById(shop.getOwnerId());
            if (owner != null) {
                shop.setOwnerName(owner.getUsername());
                shop.setOwnerEmail(owner.getEmail());
                shop.setOwnerPhone(owner.getPhone());
            }
        }
        return shop;
    }

    // 新增方法：验证店铺名称是否已存在
    public boolean isShopNameExists(String shopName) {
        List<Shop> shops = shopDao.findAll();
        for (Shop shop : shops) {
            if (shop.getName().equalsIgnoreCase(shopName)) {
                return true;
            }
        }
        return false;
    }

    // 新增方法：根据状态和关键词搜索店铺
    public List<Shop> searchShops(String keyword, String status) {
        List<Shop> allShops = shopDao.search(keyword);
        if (status == null || status.isEmpty()) {
            return allShops;
        }

        List<Shop> filteredShops = new java.util.ArrayList<>();
        for (Shop shop : allShops) {
            if (status.equals(shop.getStatus())) {
                filteredShops.add(shop);
            }
        }
        return filteredShops;
    }
}