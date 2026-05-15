package com.health.daoimpl;

import com.health.dao.UserDAO;
import com.health.model.User;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;
import java.util.List;

@Repository
@Transactional
public class UserDAOImpl implements UserDAO {

	@Autowired
	private SessionFactory sessionFactory;

	private Session getSession() {
		return sessionFactory.getCurrentSession();
	}

	@Override
	public void saveUser(User user) {
		getSession().save(user);
	}

	@Override
	public User getUserById(int userId) {
		return getSession().get(User.class, userId);
	}

	@Override
	public User getUserByEmail(String email) {
		return (User) getSession().createQuery("FROM User WHERE email = :email").setParameter("email", email)
				.uniqueResult();
	}

	@Override
	public void updateUser(User user) {
		getSession().update(user);
	}

	@Override
	public void deleteUser(int userId) {
		User user = getUserById(userId);
		if (user != null)
			getSession().delete(user);
	}

	@Override
	@SuppressWarnings("unchecked")
	public List<User> getAllUsers() {
		return getSession().createQuery("FROM User").list();
	}

	@Override
	public boolean emailExists(String email) {
		Long count = (Long) getSession().createQuery("SELECT COUNT(u) FROM User u WHERE u.email = :email")
				.setParameter("email", email).uniqueResult();
		return count != null && count > 0;
	}

	@Override
	public void updateOtp(String email, String otp) {
		getSession().createQuery("UPDATE User SET otp = :otp WHERE email = :email").setParameter("otp", otp)
				.setParameter("email", email).executeUpdate();
	}

	@Override
	public void updatePassword(String email, String newPassword) {
		getSession().createQuery("UPDATE User SET password = :password WHERE email = :email")
				.setParameter("password", newPassword).setParameter("email", email).executeUpdate();
	}
}
