package com.taobao.service;

import com.taobao.dao.ProductDao;
import com.taobao.model.Product;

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

    public List<Product> listByCategory(Long categoryId) {
        return productDao.findByCategory(categoryId);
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
}


