package com.health.daoimpl;

import com.health.dao.BmiHistoryDAO;
import com.health.model.BmiHistory;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;
import java.util.List;

@Repository
@Transactional
public class BmiHistoryDAOImpl implements BmiHistoryDAO {

    @Autowired
    private SessionFactory sessionFactory;

    private Session getSession() { return sessionFactory.getCurrentSession(); }

    @Override
    public void save(BmiHistory bmiHistory) {
        getSession().save(bmiHistory);
    }

    @Override
    @SuppressWarnings("unchecked")
    public List<BmiHistory> getByUserId(int userId) {
        return getSession()
            .createQuery("FROM BmiHistory WHERE userId = :uid ORDER BY recordedDate DESC")
            .setParameter("uid", userId)
            .setMaxResults(10)
            .list();
    }

    @Override
    public BmiHistory getLatest(int userId) {
        return (BmiHistory) getSession()
            .createQuery("FROM BmiHistory WHERE userId = :uid ORDER BY recordedDate DESC")
            .setParameter("uid", userId)
            .setMaxResults(1)
            .uniqueResult();
    }
}
