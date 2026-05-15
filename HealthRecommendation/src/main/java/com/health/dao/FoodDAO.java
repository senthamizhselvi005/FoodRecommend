package com.health.dao;

import com.health.model.FoodItem;
import java.util.List;

public interface FoodDAO {
    void saveFoodItem(FoodItem foodItem);
    FoodItem getFoodById(int foodId);
    List<FoodItem> getAllFoodItems();
    List<FoodItem> getFoodByConditionAndPreference(String healthCondition, String preference);
    List<FoodItem> getFoodByProfessionAndCondition(String profession, String condition, String preference);
    List<FoodItem> getFoodByMealType(String mealType, String condition, String preference);
    void updateFoodItem(FoodItem foodItem);
    void deleteFoodItem(int foodId);
}
