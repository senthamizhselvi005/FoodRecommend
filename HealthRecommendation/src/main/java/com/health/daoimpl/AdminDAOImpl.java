package com.health.daoimpl;

import com.health.dao.AdminDAO;
import com.health.model.Admin;
import org.hibernate.SessionFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

@Repository
@Transactional
public class AdminDAOImpl implements AdminDAO {

    @Autowired
    private SessionFactory sessionFactory;

    @Override
    public Admin getByUsername(String username) {
        return (Admin) sessionFactory.getCurrentSession()
                .createQuery("FROM Admin WHERE username = :u")
                .setParameter("u", username).uniqueResult();
    }

    @Override
    public Admin getByEmail(String email) {
        return (Admin) sessionFactory.getCurrentSession()
                .createQuery("FROM Admin WHERE email = :e")
                .setParameter("e", email).uniqueResult();
    }

    @Override
    public void updatePassword(int adminId, String newPassword) {
        Admin a = sessionFactory.getCurrentSession().get(Admin.class, adminId);
        if (a != null) { a.setPassword(newPassword); sessionFactory.getCurrentSession().update(a); }
    }

    @Override
    public void updateOtp(String email, String otp) {
        Admin a = (Admin) sessionFactory.getCurrentSession()
                .createQuery("FROM Admin WHERE email = :e")
                .setParameter("e", email).uniqueResult();
        if (a != null) { a.setOtp(otp); sessionFactory.getCurrentSession().update(a); }
    }
}
