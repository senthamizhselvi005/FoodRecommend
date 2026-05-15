package com.health.dao;

import com.health.model.Restaurant;
import java.util.List;

public interface RestaurantDAO {
    void saveRestaurant(Restaurant restaurant);
    Restaurant getRestaurantById(int id);
    List<Restaurant> getAllRestaurants();
    List<Restaurant> getRestaurantsByConditionAndType(String condition, String foodType);
    void updateRestaurant(Restaurant restaurant);
    void deleteRestaurant(int id);
}
