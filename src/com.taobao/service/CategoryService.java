package com.taobao.service;

import com.taobao.dao.CategoryDao;
import com.taobao.model.Category;

import java.util.List;

public class CategoryService {

    private final CategoryDao categoryDao = new CategoryDao();

    public List<Category> listAll() {
        return categoryDao.findAll();
    }

    public Category getById(Long id) {
        return categoryDao.findById(id);
    }
}

