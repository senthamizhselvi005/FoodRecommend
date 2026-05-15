package com.health.controller;

import com.health.dao.FoodDAO;
import com.health.model.FoodItem;
import com.health.model.User;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import jakarta.servlet.http.HttpSession;

import java.time.LocalDate;
import java.util.*;
import java.util.stream.Collectors;

@Controller
@RequestMapping("/food")
public class FoodController {

    @Autowired
    private FoodDAO foodDAO;

    @GetMapping("/recommendations")
    public String foodRecommendations(
            @RequestParam(defaultValue = "0") int seed,
            HttpSession session, Model model) {

        User user = (User) session.getAttribute("loggedUser");
        if (user == null) return "redirect:/login";

        // Daily rotation seed: changes every day AND on each refresh via seed param
        // dayOfYear * userId * (seed+1) gives unique shuffle per day per user per refresh
        int daySeed = LocalDate.now().getDayOfYear() * (user.getUserId() + 1) * (seed + 1);

        // Get ALL eligible foods for this user (profession + condition + preference)
        List<FoodItem> allFoods = foodDAO.getFoodByProfessionAndCondition(
                user.getProfession(), user.getHealthCondition(), user.getFoodPreference());

        // Shuffle with daily seed for rotation
        List<FoodItem> shuffled = new ArrayList<>(allFoods);
        Collections.shuffle(shuffled, new Random(daySeed));

        // Split by meal type — pick TOP items per meal (rotates daily)
        List<FoodItem> breakfast = pickMeal(shuffled, "Breakfast", 3);
        List<FoodItem> lunch     = pickMeal(shuffled, "Lunch",     3);
        List<FoodItem> dinner    = pickMeal(shuffled, "Dinner",    3);
        List<FoodItem> snack     = pickMeal(shuffled, "Snack",     2);

        // Today's full plan = 1 from each meal type
        List<FoodItem> todayPlan = new ArrayList<>();
        if (!breakfast.isEmpty()) todayPlan.add(breakfast.get(0));
        if (!lunch.isEmpty())     todayPlan.add(lunch.get(0));
        if (!dinner.isEmpty())    todayPlan.add(dinner.get(0));
        if (!snack.isEmpty())     todayPlan.add(snack.get(0));

        // Total nutrition for today's plan
        int planCalories = todayPlan.stream().mapToInt(f -> (int) f.getCalories()).sum();
        int planProtein  = todayPlan.stream().mapToInt(f -> (int) f.getProtein()).sum();
        int planCarbs    = todayPlan.stream().mapToInt(f -> (int) f.getCarbohydrates()).sum();
        int planFat      = todayPlan.stream().mapToInt(f -> (int) f.getFat()).sum();

        // Priority tag: profession-specific vs condition-specific vs general
        model.addAttribute("user", user);
        model.addAttribute("todayPlan", todayPlan);
        model.addAttribute("breakfast", breakfast);
        model.addAttribute("lunch", lunch);
        model.addAttribute("dinner", dinner);
        model.addAttribute("snack", snack);
        model.addAttribute("allFoods", shuffled);
        model.addAttribute("planCalories", planCalories);
        model.addAttribute("planProtein", planProtein);
        model.addAttribute("planCarbs", planCarbs);
        model.addAttribute("planFat", planFat);
        model.addAttribute("currentSeed", seed + 1);  // for "refresh plan" button
        model.addAttribute("dayLabel", LocalDate.now().toString());
        return "food-recommendations";
    }

    private List<FoodItem> pickMeal(List<FoodItem> shuffled, String mealType, int count) {
        return shuffled.stream()
                .filter(f -> mealType.equalsIgnoreCase(f.getMealType()))
                .limit(count)
                .collect(Collectors.toList());
    }

    @GetMapping("/all")
    public String allFoods(Model model, HttpSession session) {
        if (session.getAttribute("loggedUser") == null) return "redirect:/login";
        model.addAttribute("foods", foodDAO.getAllFoodItems());
        return "food-list";
    }

    // Admin
    @GetMapping("/admin/add")
    public String addFoodPage(Model model) { model.addAttribute("food", new FoodItem()); return "admin/add-food"; }

    @PostMapping("/admin/add")
    public String addFood(@ModelAttribute FoodItem food) { foodDAO.saveFoodItem(food); return "redirect:/food/all"; }

    @GetMapping("/admin/delete/{id}")
    public String deleteFood(@PathVariable int id) { foodDAO.deleteFoodItem(id); return "redirect:/food/all"; }
}
