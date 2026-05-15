package com.health.controller;

import com.health.dao.*;
import com.health.model.*;
import com.health.util.EmailUtil;
import org.mindrot.jbcrypt.BCrypt;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@Controller
@RequestMapping("/admin")
public class AdminController {

    @Autowired private AdminDAO adminDAO;
    @Autowired private UserDAO userDAO;
    @Autowired private FoodDAO foodDAO;
    @Autowired private DoctorDAO doctorDAO;
    @Autowired private RestaurantDAO restaurantDAO;

    // ===== FORGOT PASSWORD =====
    @GetMapping("/forgot-password")
    public String forgotPasswordPage() { return "admin/admin-forgot-password"; }

    @PostMapping("/forgot-password/send-otp")
    public String sendOtp(@RequestParam String email, HttpSession session, RedirectAttributes ra) {
        Admin admin = adminDAO.getByEmail(email);
        if (admin == null) { ra.addFlashAttribute("error", "No admin account found with that email."); return "redirect:/admin/forgot-password"; }
        String otp = EmailUtil.generateOTP();
        adminDAO.updateOtp(email, otp);
        EmailUtil.sendOTPEmail(email, otp);
        session.setAttribute("adminResetEmail", email);
        ra.addFlashAttribute("success", "OTP sent to your email!");
        return "redirect:/admin/verify-otp";
    }

    @GetMapping("/verify-otp")
    public String verifyOtpPage() { return "admin/admin-verify-otp"; }

    @PostMapping("/verify-otp")
    public String verifyOtp(@RequestParam String otp, HttpSession session, RedirectAttributes ra) {
        String email = (String) session.getAttribute("adminResetEmail");
        Admin admin = adminDAO.getByEmail(email);
        if (admin != null && otp.equals(admin.getOtp())) {
            session.setAttribute("adminOtpVerified", true);
            return "redirect:/admin/reset-password";
        }
        ra.addFlashAttribute("error", "Invalid OTP. Please try again.");
        return "redirect:/admin/verify-otp";
    }

    @GetMapping("/reset-password")
    public String resetPasswordPage(HttpSession session) {
        if (session.getAttribute("adminOtpVerified") == null) return "redirect:/admin/login";
        return "admin/admin-reset-password";
    }

    @PostMapping("/reset-password")
    public String resetPassword(@RequestParam String newPassword, HttpSession session, RedirectAttributes ra) {
        String email = (String) session.getAttribute("adminResetEmail");
        Admin admin = adminDAO.getByEmail(email);
        if (admin != null) adminDAO.updatePassword(admin.getAdminId(), BCrypt.hashpw(newPassword, BCrypt.gensalt()));
        session.removeAttribute("adminResetEmail");
        session.removeAttribute("adminOtpVerified");
        ra.addFlashAttribute("success", "Password reset successful! Please login.");
        return "redirect:/admin/login";
    }

    // ===== LOGIN =====
    @GetMapping("/login")
    public String loginPage() { return "admin/admin-login"; }

    @PostMapping("/login")
    public String login(@RequestParam String username, @RequestParam String password,
                        HttpSession session, RedirectAttributes ra) {
        Admin admin = adminDAO.getByUsername(username);
        if (admin != null && BCrypt.checkpw(password, admin.getPassword())) {
            session.setAttribute("loggedAdmin", admin);
            return "redirect:/admin/dashboard";
        }
        ra.addFlashAttribute("error", "Invalid credentials!");
        return "redirect:/admin/login";
    }

    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.removeAttribute("loggedAdmin");
        return "redirect:/admin/login";
    }

    // ===== DASHBOARD =====
    @GetMapping("/dashboard")
    public String dashboard(HttpSession session, Model model) {
        if (session.getAttribute("loggedAdmin") == null) return "redirect:/admin/login";
        model.addAttribute("totalUsers", userDAO.getAllUsers().size());
        model.addAttribute("totalFoods", foodDAO.getAllFoodItems().size());
        model.addAttribute("totalDoctors", doctorDAO.getAllDoctors().size());
        model.addAttribute("totalRestaurants", restaurantDAO.getAllRestaurants().size());
        model.addAttribute("recentUsers", userDAO.getAllUsers());
        return "admin/admin-dashboard";
    }

    // ===== USERS =====
    @GetMapping("/users")
    public String manageUsers(HttpSession session, Model model) {
        if (session.getAttribute("loggedAdmin") == null) return "redirect:/admin/login";
        model.addAttribute("users", userDAO.getAllUsers());
        return "admin/manage-users";
    }

    @GetMapping("/users/delete/{id}")
    public String deleteUser(@PathVariable int id, HttpSession session, RedirectAttributes ra) {
        if (session.getAttribute("loggedAdmin") == null) return "redirect:/admin/login";
        userDAO.deleteUser(id);
        ra.addFlashAttribute("success", "User deleted successfully!");
        return "redirect:/admin/users";
    }

    @GetMapping("/users/toggle/{id}")
    public String toggleUser(@PathVariable int id, HttpSession session, RedirectAttributes ra) {
        if (session.getAttribute("loggedAdmin") == null) return "redirect:/admin/login";
        User u = userDAO.getUserById(id);
        if (u != null) { u.setActive(!u.isActive()); userDAO.updateUser(u); }
        ra.addFlashAttribute("success", "User status updated!");
        return "redirect:/admin/users";
    }

    // ===== FOOD =====
    @GetMapping("/food")
    public String manageFood(HttpSession session, Model model) {
        if (session.getAttribute("loggedAdmin") == null) return "redirect:/admin/login";
        model.addAttribute("foods", foodDAO.getAllFoodItems());
        model.addAttribute("food", new FoodItem());
        return "admin/manage-food";
    }

    @PostMapping("/food/save")
    public String saveFood(@RequestParam("foodId") int foodId,
                           @RequestParam("foodName") String foodName,
                           @RequestParam("category") String category,
                           @RequestParam("mealType") String mealType,
                           @RequestParam("suitableFor") String suitableFor,
                           @RequestParam("calories") double calories,
                           @RequestParam("protein") double protein,
                           @RequestParam("carbohydrates") double carbohydrates,
                           @RequestParam("fat") double fat,
                           @RequestParam("suitableProfession") String suitableProfession,
                           @RequestParam("description") String description,
                           @RequestParam("imageFile") MultipartFile imageFile,
                           HttpSession session, RedirectAttributes ra) throws IOException {
        if (session.getAttribute("loggedAdmin") == null) return "redirect:/admin/login";
        FoodItem food;
        if (foodId != 0) {
            food = foodDAO.getFoodById(foodId);
        } else {
            food = new FoodItem();
        }
        food.setFoodName(foodName);
        food.setCategory(category);
        food.setMealType(mealType);
        food.setSuitableFor(suitableFor);
        food.setCalories(calories);
        food.setProtein(protein);
        food.setCarbohydrates(carbohydrates);
        food.setFat(fat);
        food.setSuitableProfession(suitableProfession);
        food.setDescription(description);
        if (imageFile != null && !imageFile.isEmpty()) {
            food.setImageName(imageFile.getOriginalFilename());
            food.setImageType(imageFile.getContentType());
            food.setImageData(imageFile.getBytes());
        }
        if (foodId == 0) foodDAO.saveFoodItem(food);
        else foodDAO.updateFoodItem(food);
        ra.addFlashAttribute("success", "Food item saved!");
        return "redirect:/admin/food";
    }

    @GetMapping("/food/image/{id}")
    @ResponseBody
    public ResponseEntity<byte[]> getFoodImage(@PathVariable int id) {
        FoodItem f = foodDAO.getFoodById(id);
        if (f == null || f.getImageData() == null) return ResponseEntity.notFound().build();
        return ResponseEntity.ok()
            .header(HttpHeaders.CONTENT_TYPE, f.getImageType() != null ? f.getImageType() : "image/jpeg")
            .body(f.getImageData());
    }

    @GetMapping("/food/edit/{id}")
    public String editFood(@PathVariable int id, HttpSession session, Model model) {
        if (session.getAttribute("loggedAdmin") == null) return "redirect:/admin/login";
        model.addAttribute("food", foodDAO.getFoodById(id));
        model.addAttribute("foods", foodDAO.getAllFoodItems());
        return "admin/manage-food";
    }

    @GetMapping("/food/delete/{id}")
    public String deleteFood(@PathVariable int id, HttpSession session, RedirectAttributes ra) {
        if (session.getAttribute("loggedAdmin") == null) return "redirect:/admin/login";
        foodDAO.deleteFoodItem(id);
        ra.addFlashAttribute("success", "Food item deleted!");
        return "redirect:/admin/food";
    }

    // ===== DOCTORS =====
    @GetMapping("/doctors")
    public String manageDoctors(HttpSession session, Model model) {
        if (session.getAttribute("loggedAdmin") == null) return "redirect:/admin/login";
        model.addAttribute("doctors", doctorDAO.getAllDoctors());
        model.addAttribute("doctor", new Doctor());
        return "admin/manage-doctors";
    }

    @PostMapping("/doctors/save")
    public String saveDoctor(@RequestParam("doctorId") int doctorId,
                             @RequestParam("doctorName") String doctorName,
                             @RequestParam("specialization") String specialization,
                             @RequestParam("hospital") String hospital,
                             @RequestParam("location") String location,
                             @RequestParam("contact") String contact,
                             @RequestParam("email") String email,
                             @RequestParam("suitableFor") String suitableFor,
                             @RequestParam("experience") int experience,
                             @RequestParam("rating") double rating,
                             @RequestParam("availableDays") String availableDays,
                             @RequestParam(value="hospitalLink", required=false) String hospitalLink,
                             @RequestParam("imageFile") MultipartFile imageFile,
                             HttpSession session, RedirectAttributes ra) throws IOException {
        if (session.getAttribute("loggedAdmin") == null) return "redirect:/admin/login";
        Doctor doctor;
        if (doctorId != 0) {
            doctor = doctorDAO.getDoctorById(doctorId);
        } else {
            doctor = new Doctor();
        }
        doctor.setDoctorName(doctorName);
        doctor.setSpecialization(specialization);
        doctor.setHospital(hospital);
        doctor.setLocation(location);
        doctor.setContact(contact);
        doctor.setEmail(email);
        doctor.setSuitableFor(suitableFor);
        doctor.setExperience(experience);
        doctor.setRating(rating);
        doctor.setAvailableDays(availableDays);
        doctor.setHospitalLink(hospitalLink);
        if (imageFile != null && !imageFile.isEmpty()) {
            doctor.setImageName(imageFile.getOriginalFilename());
            doctor.setImageType(imageFile.getContentType());
            doctor.setImageData(imageFile.getBytes());
        }
        if (doctorId == 0) doctorDAO.saveDoctor(doctor);
        else doctorDAO.updateDoctor(doctor);
        ra.addFlashAttribute("success", "Doctor saved!");
        return "redirect:/admin/doctors";
    }

    @GetMapping("/doctor/image/{id}")
    @ResponseBody
    public ResponseEntity<byte[]> getDoctorImage(@PathVariable int id) {
        Doctor d = doctorDAO.getDoctorById(id);
        if (d == null || d.getImageData() == null) return ResponseEntity.notFound().build();
        return ResponseEntity.ok()
            .header(HttpHeaders.CONTENT_TYPE, d.getImageType() != null ? d.getImageType() : "image/jpeg")
            .body(d.getImageData());
    }

    @GetMapping("/doctors/edit/{id}")
    public String editDoctor(@PathVariable int id, HttpSession session, Model model) {
        if (session.getAttribute("loggedAdmin") == null) return "redirect:/admin/login";
        model.addAttribute("doctor", doctorDAO.getDoctorById(id));
        model.addAttribute("doctors", doctorDAO.getAllDoctors());
        return "admin/manage-doctors";
    }

    @GetMapping("/doctors/delete/{id}")
    public String deleteDoctor(@PathVariable int id, HttpSession session, RedirectAttributes ra) {
        if (session.getAttribute("loggedAdmin") == null) return "redirect:/admin/login";
        doctorDAO.deleteDoctor(id);
        ra.addFlashAttribute("success", "Doctor deleted!");
        return "redirect:/admin/doctors";
    }

    // ===== RESTAURANTS =====
    @GetMapping("/restaurants")
    public String manageRestaurants(HttpSession session, Model model) {
        if (session.getAttribute("loggedAdmin") == null) return "redirect:/admin/login";
        model.addAttribute("restaurants", restaurantDAO.getAllRestaurants());
        model.addAttribute("restaurant", new Restaurant());
        return "admin/manage-restaurants";
    }

    @PostMapping("/restaurants/save")
    public String saveRestaurant(@RequestParam("restaurantId") int restaurantId,
                                 @RequestParam("restaurantName") String restaurantName,
                                 @RequestParam("location") String location,
                                 @RequestParam("foodType") String foodType,
                                 @RequestParam("healthCategory") String healthCategory,
                                 @RequestParam("suitableFor") String suitableFor,
                                 @RequestParam("contact") String contact,
                                 @RequestParam("email") String email,
                                 @RequestParam("rating") double rating,
                                 @RequestParam("openingHours") String openingHours,
                                 @RequestParam(value="websiteLink", required=false) String websiteLink,
                                 @RequestParam("description") String description,
                                 @RequestParam("imageFile") MultipartFile imageFile,
                                 HttpSession session, RedirectAttributes ra) throws IOException {
        if (session.getAttribute("loggedAdmin") == null) return "redirect:/admin/login";
        Restaurant restaurant;
        if (restaurantId != 0) {
            restaurant = restaurantDAO.getRestaurantById(restaurantId);
        } else {
            restaurant = new Restaurant();
        }
        restaurant.setRestaurantName(restaurantName);
        restaurant.setLocation(location);
        restaurant.setFoodType(foodType);
        restaurant.setHealthCategory(healthCategory);
        restaurant.setSuitableFor(suitableFor);
        restaurant.setContact(contact);
        restaurant.setEmail(email);
        restaurant.setRating(rating);
        restaurant.setOpeningHours(openingHours);
        restaurant.setWebsiteLink(websiteLink);
        restaurant.setDescription(description);
        if (imageFile != null && !imageFile.isEmpty()) {
            restaurant.setImageName(imageFile.getOriginalFilename());
            restaurant.setImageType(imageFile.getContentType());
            restaurant.setImageData(imageFile.getBytes());
        }
        if (restaurantId == 0) restaurantDAO.saveRestaurant(restaurant);
        else restaurantDAO.updateRestaurant(restaurant);
        ra.addFlashAttribute("success", "Restaurant saved!");
        return "redirect:/admin/restaurants";
    }

    @GetMapping("/restaurant/image/{id}")
    @ResponseBody
    public ResponseEntity<byte[]> getRestaurantImage(@PathVariable int id) {
        Restaurant r = restaurantDAO.getRestaurantById(id);
        if (r == null || r.getImageData() == null) return ResponseEntity.notFound().build();
        return ResponseEntity.ok()
            .header(HttpHeaders.CONTENT_TYPE, r.getImageType() != null ? r.getImageType() : "image/jpeg")
            .body(r.getImageData());
    }

    @GetMapping("/restaurants/edit/{id}")
    public String editRestaurant(@PathVariable int id, HttpSession session, Model model) {
        if (session.getAttribute("loggedAdmin") == null) return "redirect:/admin/login";
        model.addAttribute("restaurant", restaurantDAO.getRestaurantById(id));
        model.addAttribute("restaurants", restaurantDAO.getAllRestaurants());
        return "admin/manage-restaurants";
    }

    @GetMapping("/restaurants/delete/{id}")
    public String deleteRestaurant(@PathVariable int id, HttpSession session, RedirectAttributes ra) {
        if (session.getAttribute("loggedAdmin") == null) return "redirect:/admin/login";
        restaurantDAO.deleteRestaurant(id);
        ra.addFlashAttribute("success", "Restaurant deleted!");
        return "redirect:/admin/restaurants";
    }
}
