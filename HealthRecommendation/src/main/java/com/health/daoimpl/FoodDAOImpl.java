package com.health.daoimpl;

import com.health.dao.FoodDAO;
import com.health.model.FoodItem;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;
import java.util.List;

@Repository
@Transactional
public class FoodDAOImpl implements FoodDAO {

    @Autowired
    private SessionFactory sessionFactory;

    private Session getSession() { return sessionFactory.getCurrentSession(); }

    @Override
    public void saveFoodItem(FoodItem f) { getSession().save(f); }

    @Override
    public FoodItem getFoodById(int foodId) { return getSession().get(FoodItem.class, foodId); }

    @Override
    @SuppressWarnings("unchecked")
    public List<FoodItem> getAllFoodItems() {
        return getSession().createQuery("FROM FoodItem ORDER BY mealType").list();
    }

    @Override
    @SuppressWarnings("unchecked")
    public List<FoodItem> getFoodByConditionAndPreference(String healthCondition, String preference) {
        String hql = "FROM FoodItem WHERE (suitableFor = :condition OR suitableFor = 'All') " +
                     "AND (category = :pref OR :pref IS NULL OR :pref = '') ORDER BY mealType";
        List<FoodItem> results = getSession().createQuery(hql)
            .setParameter("condition", healthCondition != null ? healthCondition : "All")
            .setParameter("pref", preference)
            .list();
        if (results.isEmpty()) return getAllFoodItems();
        return results;
    }

    @Override
    @SuppressWarnings("unchecked")
    public List<FoodItem> getFoodByProfessionAndCondition(String profession, String condition, String preference) {
        // Priority 1: exact match — condition + profession + preference
        String hql1 = "FROM FoodItem WHERE " +
                      "(suitableFor = :condition OR suitableFor = 'All') " +
                      "AND (suitableProfession LIKE :profLike OR suitableProfession = 'All') " +
                      "AND (category = :pref OR :pref IS NULL OR :pref = '') " +
                      "ORDER BY mealType";
        List<FoodItem> results = getSession().createQuery(hql1)
            .setParameter("condition", condition != null ? condition : "All")
            .setParameter("profLike", profession != null ? "%" + profession + "%" : "%")
            .setParameter("pref", preference)
            .list();
        if (!results.isEmpty()) return results;
        // Fallback: just condition + preference
        return getFoodByConditionAndPreference(condition, preference);
    }

    @Override
    @SuppressWarnings("unchecked")
    public List<FoodItem> getFoodByMealType(String mealType, String condition, String preference) {
        String hql = "FROM FoodItem WHERE mealType = :mealType " +
                     "AND (suitableFor = :condition OR suitableFor = 'All') " +
                     "AND (category = :pref OR :pref IS NULL OR :pref = '')";
        List<FoodItem> results = getSession().createQuery(hql)
            .setParameter("mealType", mealType)
            .setParameter("condition", condition != null ? condition : "All")
            .setParameter("pref", preference)
            .list();
        if (results.isEmpty()) {
            results = getSession().createQuery("FROM FoodItem WHERE mealType = :mealType")
                .setParameter("mealType", mealType).list();
        }
        return results;
    }

    @Override
    public void updateFoodItem(FoodItem f) { getSession().update(f); }

    @Override
    public void deleteFoodItem(int foodId) {
        FoodItem f = getFoodById(foodId);
        if (f != null) getSession().delete(f);
    }
}
