package com.taobao.service;

import com.taobao.dao.UserDao;
import com.taobao.model.User;

public class UserService {

    private final UserDao userDao = new UserDao();

    public User login(String username, String password) {
        // 真实项目应做密码加密，这里简化
        return userDao.findByUsernameAndPassword(username, password);
    }

    public boolean register(User user) {
        // 简单示例：直接插入
        return userDao.save(user) > 0;
    }
}



