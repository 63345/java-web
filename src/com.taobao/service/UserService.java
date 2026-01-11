package com.taobao.service;

import com.taobao.dao.UserDao;
import com.taobao.model.User;

import java.util.List;

public class UserService {
    private final UserDao userDao = new UserDao();

    public User getUserById(Long userId) {
        return userDao.findById(userId);
    }

    public boolean updateUser(User user) {
        return userDao.update(user) > 0;
    }

    public boolean register(User user) {
        return userDao.save(user) > 0;
    }

    public User login(String username, String password) {
        return userDao.findByUsernameAndPassword(username, password);
    }

    public boolean changeUserStatus(Long userId, int status) {
        return userDao.updateStatus(userId, status) > 0;
    }

    // 新增方法：获取所有用户
    public List<User> getAllUsers() {
        return userDao.findAll();
    }

    // 新增方法：搜索用户
    public List<User> searchUsers(String keyword) {
        return userDao.search(keyword);
    }

    // 新增方法：删除用户
    public boolean deleteUser(Long userId) {
        return userDao.delete(userId) > 0;
    }

    // 新增方法：验证用户名是否已存在
    public boolean isUsernameExists(String username) {
        // 简单实现，实际应该查询数据库
        return false;
    }

    // 新增方法：验证邮箱是否已存在
    public boolean isEmailExists(String email) {
        // 简单实现，实际应该查询数据库
        return false;
    }

    // 修复这个方法：通过邮箱查找用户
    public User findUserByEmail(String email) {
        return userDao.findByEmail(email);
    }

    // 新增方法：通过用户名查找用户
    public User findUserByUsername(String username) {
        // 这个方法需要在UserDao中添加
        // 暂时用搜索替代
        List<User> users = userDao.search(username);
        for (User user : users) {
            if (user.getUsername().equalsIgnoreCase(username)) {
                return user;
            }
        }
        return null;
    }

    // 修改用户密码
    public boolean changePassword(Long userId, String currentPassword, String newPassword) {
        try {
            // 获取用户信息
            User user = userDao.findById(userId);
            if (user == null) {
                return false;
            }

            // 验证当前密码
            if (!user.validateCurrentPassword(currentPassword)) {
                return false;
            }

            // 更新密码
            return userDao.updatePassword(userId, newPassword);
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    // 根据ID获取用户
//    public User getUserById(Long userId) {
//        try {
//            return userDao.findById(userId);
//        } catch (Exception e) {
//            e.printStackTrace();
//            return null;
//        }
//    }
}