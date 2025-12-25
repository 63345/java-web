package com.taobao.service;

import com.taobao.dao.UserDao;
import com.taobao.model.User;

public class UserService {
    private final UserDao userDao = new UserDao();

    public User getUserById(Long userId) {
        // 需要在 UserDao 中添加 findById 方法
        // 这里先使用一个简单实现
        return new User(); // 实际应该从数据库查询
    }

    public boolean updateUser(User user) {
        // 需要在 UserDao 中添加 update 方法
        // 这里先返回 true
        return true;
    }

    public boolean register(User user) {
        return userDao.save(user) > 0;
    }

    public User login(String username, String password) {
        return userDao.findByUsernameAndPassword(username, password);
    }

    public boolean changeUserStatus(Long userId, int status) {
        // 需要在 UserDao 中添加 updateStatus 方法
        // 这里先返回 true
        return true;
    }
}