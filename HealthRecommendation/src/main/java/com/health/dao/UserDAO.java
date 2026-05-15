package com.health.dao;

import com.health.model.User;
import java.util.List;

public interface UserDAO {
    void saveUser(User user);
    User getUserById(int userId);
    User getUserByEmail(String email);
    void updateUser(User user);
    void deleteUser(int userId);
    List<User> getAllUsers();
    boolean emailExists(String email);
    void updateOtp(String email, String otp);
    void updatePassword(String email, String newPassword);
}
