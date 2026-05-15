package com.health.daoimpl;

import com.health.dao.ChatbotDAO;
import com.health.model.ChatbotQuery;
import org.hibernate.SessionFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;
import java.util.List;

@Repository
@Transactional
public class ChatbotDAOImpl implements ChatbotDAO {

    @Autowired
    private SessionFactory sessionFactory;

    @Override
    @SuppressWarnings("unchecked")
    public List<ChatbotQuery> findByKeyword(String keyword) {
        return sessionFactory.getCurrentSession()
            .createQuery("FROM ChatbotQuery WHERE LOWER(keyword) LIKE :kw OR LOWER(:kw) LIKE CONCAT('%', LOWER(keyword), '%')")
            .setParameter("kw", "%" + keyword.toLowerCase() + "%")
            .list();
    }
}
