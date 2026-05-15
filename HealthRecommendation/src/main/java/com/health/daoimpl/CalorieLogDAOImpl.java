package com.health.daoimpl;

import com.health.dao.CalorieLogDAO;
import com.health.model.CalorieLog;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;
import java.time.LocalDate;
import java.util.List;

@Repository
@Transactional
public class CalorieLogDAOImpl implements CalorieLogDAO {

    @Autowired
    private SessionFactory sessionFactory;

    private Session getSession() { return sessionFactory.getCurrentSession(); }

    @Override
    public void save(CalorieLog log) {
        getSession().save(log);
    }

    @Override
    @SuppressWarnings("unchecked")
    public List<CalorieLog> getTodayLogs(int userId) {
        return getSession()
            .createQuery("FROM CalorieLog WHERE userId = :uid AND logDate = :today ORDER BY loggedAt DESC")
            .setParameter("uid", userId)
            .setParameter("today", LocalDate.now())
            .list();
    }

    @Override
    public double getTodayTotalCalories(int userId) {
        Double total = (Double) getSession()
            .createQuery("SELECT SUM(calories) FROM CalorieLog WHERE userId = :uid AND logDate = :today")
            .setParameter("uid", userId)
            .setParameter("today", LocalDate.now())
            .uniqueResult();
        return total != null ? total : 0.0;
    }

    @Override
    public void deleteLog(int logId, int userId) {
        getSession()
            .createQuery("DELETE FROM CalorieLog WHERE logId = :lid AND userId = :uid")
            .setParameter("lid", logId)
            .setParameter("uid", userId)
            .executeUpdate();
    }

    @Override
    @SuppressWarnings("unchecked")
    public List<CalorieLog> getWeekLogs(int userId) {
        return getSession()
            .createQuery("FROM CalorieLog WHERE userId = :uid AND logDate >= :weekAgo ORDER BY logDate, loggedAt")
            .setParameter("uid", userId)
            .setParameter("weekAgo", LocalDate.now().minusDays(6))
            .list();
    }
}
