package com.health.controller;

import com.health.dao.RestaurantDAO;
import com.health.model.Restaurant;
import com.health.model.User;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/restaurant")
public class RestaurantController {

    @Autowired
    private RestaurantDAO restaurantDAO;

    @GetMapping("/recommendations")
    public String restaurantRecommendations(HttpSession session, Model model) {
        User user = (User) session.getAttribute("loggedUser");
        if (user == null) return "redirect:/login";

        model.addAttribute("user", user);
        model.addAttribute("restaurants", restaurantDAO.getRestaurantsByConditionAndType(
                user.getHealthCondition(), user.getFoodPreference()));
        return "restaurant-recommendations";
    }

    @GetMapping("/all")
    public String allRestaurants(Model model, HttpSession session) {
        if (session.getAttribute("loggedUser") == null) return "redirect:/login";
        model.addAttribute("restaurants", restaurantDAO.getAllRestaurants());
        return "restaurant-list";
    }

    @GetMapping("/admin/add")
    public String addRestaurantPage(Model model) { model.addAttribute("restaurant", new Restaurant()); return "admin/add-restaurant"; }

    @PostMapping("/admin/add")
    public String addRestaurant(@ModelAttribute Restaurant restaurant) { restaurantDAO.saveRestaurant(restaurant); return "redirect:/restaurant/all"; }

    @GetMapping("/admin/delete/{id}")
    public String deleteRestaurant(@PathVariable int id) { restaurantDAO.deleteRestaurant(id); return "redirect:/restaurant/all"; }
}
