package com.health.dao;

import com.health.model.Admin;

public interface AdminDAO {
    Admin getByUsername(String username);
    Admin getByEmail(String email);
    void updatePassword(int adminId, String newPassword);
    void updateOtp(String email, String otp);
}
