package com.taobao.service;

import com.taobao.dao.ProductDao;
import com.taobao.model.Product;

import java.math.BigDecimal;
import java.util.List;

public class ProductService {

    private final ProductDao productDao = new ProductDao();

    public List<Product> listOnSaleProducts() {
        return productDao.findAllOnSale();
    }

    public Product getById(Long id) {
        return productDao.findById(id);
    }

    public List<Product> search(String keyword) {
        return productDao.search(keyword);
    }

    public List<Product> listByShop(Long shopId) {
        return productDao.findByShop(shopId);
    }

    public List<Product> listByShopWithPage(Long shopId, int page, int pageSize) {
        return productDao.findByShopWithPage(shopId, page, pageSize);
    }

    public int countByShop(Long shopId) {
        return productDao.countByShop(shopId);
    }

    public List<Product> listByCategory(Long categoryId) {
        return productDao.findByCategory(categoryId);
    }

    /**
     * 高级搜索：支持关键词、分类、价格区间
     * @param keyword 关键词（可为空）
     * @param categoryId 分类ID（可为空）
     * @param minPrice 最低价格（可为空）
     * @param maxPrice 最高价格（可为空）
     * @return 商品列表
     */
    public List<Product> advancedSearch(String keyword, Long categoryId, BigDecimal minPrice, BigDecimal maxPrice) {
        return productDao.advancedSearch(keyword, categoryId, minPrice, maxPrice);
    }

    public boolean create(Product product) {
        return productDao.save(product) > 0;
    }

    public boolean update(Product product) {
        return productDao.update(product) > 0;
    }

    public boolean changeStatus(Long productId, String status) {
        return productDao.updateStatus(productId, status) > 0;
    }

    /**
     * 减少商品库存
     * @param productId 商品ID
     * @param quantity 减少的数量
     * @return 是否成功
     */
    public boolean decreaseStock(Long productId, int quantity) {
        return productDao.decreaseStock(productId, quantity) > 0;
    }

    /**
     * 增加商品销量
     * @param productId 商品ID
     * @param quantity 增加的数量
     * @return 是否成功
     */
    public boolean increaseSalesVolume(Long productId, int quantity) {
        return productDao.increaseSalesVolume(productId, quantity) > 0;
    }
}


