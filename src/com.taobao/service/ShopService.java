package com.taobao.service;

import com.taobao.dao.ProductDao;
import com.taobao.dao.ShopDao;
import com.taobao.dao.ShopStatisticsDao;
import com.taobao.model.Product;
import com.taobao.model.Shop;

import java.util.List;
import java.util.Map;

public class ShopService {

    private final ShopDao shopDao = new ShopDao();
    private final ProductDao productDao = new ProductDao();
    private final ShopStatisticsDao statisticsDao = new ShopStatisticsDao();

    public Shop getShopByOwner(Long ownerId) {
        return shopDao.findByOwnerId(ownerId);
    }

    public boolean updateShopProfile(Shop shop) {
        return shopDao.updateProfile(shop) > 0;
    }

    public List<Product> listShopProducts(Long shopId) {
        return productDao.findByShop(shopId);
    }

    public long createShop(Shop shop) {
        return shopDao.save(shop);
    }

    public Map<String, Object> getStatistics(Long shopId) {
        return statisticsDao.getStatistics(shopId);
    }
}



