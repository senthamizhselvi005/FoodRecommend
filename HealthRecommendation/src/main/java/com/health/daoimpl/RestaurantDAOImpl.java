package com.health.daoimpl;

import com.health.dao.RestaurantDAO;
import com.health.model.Restaurant;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;
import java.util.List;

@Repository
@Transactional
public class RestaurantDAOImpl implements RestaurantDAO {

    @Autowired
    private SessionFactory sessionFactory;

    private Session getSession() { return sessionFactory.getCurrentSession(); }

    @Override
    public void saveRestaurant(Restaurant r) { getSession().save(r); }

    @Override
    public Restaurant getRestaurantById(int id) { return getSession().get(Restaurant.class, id); }

    @Override
    @SuppressWarnings("unchecked")
    public List<Restaurant> getAllRestaurants() {
        return getSession().createQuery("FROM Restaurant ORDER BY rating DESC").list();
    }

    @Override
    @SuppressWarnings("unchecked")
    public List<Restaurant> getRestaurantsByConditionAndType(String condition, String foodType) {
        // Relaxed query: show restaurants suitable for this condition OR 'All', matching food type OR 'Both'
        String hql = "FROM Restaurant WHERE " +
            "(suitableFor LIKE :cond OR suitableFor = 'All' OR suitableFor IS NULL) " +
            "AND (foodType = :ft OR foodType = 'Both' OR foodType IS NULL) " +
            "ORDER BY rating DESC";
        List<Restaurant> results = getSession().createQuery(hql)
            .setParameter("cond", "%" + (condition != null ? condition : "") + "%")
            .setParameter("ft", foodType != null ? foodType : "Veg")
            .list();
        // If still empty, return all
        if (results.isEmpty()) {
            return getAllRestaurants();
        }
        return results;
    }

    @Override
    public void updateRestaurant(Restaurant r) { getSession().update(r); }

    @Override
    public void deleteRestaurant(int id) {
        Restaurant r = getRestaurantById(id);
        if (r != null) getSession().delete(r);
    }
}
