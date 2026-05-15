package com.health.controller;

import com.health.dao.BmiHistoryDAO;
import com.health.dao.CalorieLogDAO;
import com.health.dao.UserDAO;
import com.health.model.BmiHistory;
import com.health.model.CalorieLog;
import com.health.model.User;
import com.health.util.BMIUtil;
import com.health.util.EmailUtil;
import org.mindrot.jbcrypt.BCrypt;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import jakarta.servlet.http.HttpSession;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Controller
public class UserController {

    @Autowired private UserDAO userDAO;
    @Autowired private BmiHistoryDAO bmiHistoryDAO;
    @Autowired private CalorieLogDAO calorieLogDAO;

    @GetMapping("/")
    public String index() { return "redirect:/welcome"; }

    @GetMapping("/welcome")
    public String welcomePage() { return "welcome"; }

    @GetMapping("/login")
    public String loginPage() { return "login"; }

    @GetMapping("/register")
    public String registerPage(Model model) {
        model.addAttribute("user", new User());
        return "register";
    }

    @PostMapping("/register")
    public String registerUser(@ModelAttribute User user, RedirectAttributes ra) {
        if (userDAO.emailExists(user.getEmail())) {
            ra.addFlashAttribute("error", "Email already registered!");
            return "redirect:/register";
        }
        user.setPassword(BCrypt.hashpw(user.getPassword(), BCrypt.gensalt()));
        double bmi = BMIUtil.calculateBMI(user.getWeight(), user.getHeight());
        user.setBmi(Math.round(bmi * 100.0) / 100.0);
        user.setBmiCategory(BMIUtil.getBMICategory(bmi));
        user.setActive(true);
        userDAO.saveUser(user);
        // Save first BMI history record
        bmiHistoryDAO.save(new BmiHistory(user.getUserId(), user.getBmi(),
                user.getWeight(), user.getHeight(), user.getBmiCategory()));
        ra.addFlashAttribute("success", "Registration successful! Please login.");
        return "redirect:/login";
    }

    @PostMapping("/login")
    public String loginUser(@RequestParam String email, @RequestParam String password,
                            HttpSession session, RedirectAttributes ra) {
        User user = userDAO.getUserByEmail(email);
        if (user != null && user.isActive() && BCrypt.checkpw(password, user.getPassword())) {
            session.setAttribute("loggedUser", user);
            return "redirect:/dashboard";
        }
        ra.addFlashAttribute("error", "Invalid email or password!");
        return "redirect:/login";
    }

    @GetMapping("/dashboard")
    public String dashboard(HttpSession session, Model model) {
        User user = (User) session.getAttribute("loggedUser");
        if (user == null) return "redirect:/login";

        double todayCalRaw = calorieLogDAO.getTodayTotalCalories(user.getUserId());
        double targetCalRaw = BMIUtil.getRecommendedCalories(
                user.getProfession(), user.getBmi(), user.getGender(), user.getAge());
        List<CalorieLog> todayLogs = calorieLogDAO.getTodayLogs(user.getUserId());

        long todayCal = Math.round(todayCalRaw);
        long targetCal = Math.round(targetCalRaw);
        // percentage 0-100
        int pct = (int) Math.min(100, targetCal > 0 ? (todayCal * 100 / targetCal) : 0);

        model.addAttribute("user", user);
        model.addAttribute("todayCalories", todayCal);
        model.addAttribute("targetCalories", targetCal);
        model.addAttribute("todayLogs", todayLogs);
        model.addAttribute("caloriePct", pct);
        model.addAttribute("calorieOver", todayCal > targetCal);
        return "dashboard";
    }

    @GetMapping("/profile")
    public String profile(HttpSession session, Model model) {
        User user = (User) session.getAttribute("loggedUser");
        if (user == null) return "redirect:/login";
        model.addAttribute("user", user);
        return "profile";
    }

    @PostMapping("/profile/update")
    public String updateProfile(@ModelAttribute User updatedUser,
                                HttpSession session, RedirectAttributes ra) {
        User existing = (User) session.getAttribute("loggedUser");
        if (existing == null) return "redirect:/login";

        // Preserve fields that are NOT on the profile form
        updatedUser.setUserId(existing.getUserId());
        updatedUser.setEmail(existing.getEmail());           // preserve email
        updatedUser.setPassword(existing.getPassword());    // preserve hashed password
        updatedUser.setOtp(existing.getOtp());              // preserve OTP
        updatedUser.setActive(existing.isActive());         // preserve active status
        updatedUser.setProfileImage(existing.getProfileImage()); // preserve image

        // Recalculate BMI
        double bmi = BMIUtil.calculateBMI(updatedUser.getWeight(), updatedUser.getHeight());
        updatedUser.setBmi(Math.round(bmi * 100.0) / 100.0);
        updatedUser.setBmiCategory(BMIUtil.getBMICategory(bmi));

        userDAO.updateUser(updatedUser);

        // Save BMI history record on every profile update
        bmiHistoryDAO.save(new BmiHistory(existing.getUserId(), updatedUser.getBmi(),
                updatedUser.getWeight(), updatedUser.getHeight(), updatedUser.getBmiCategory()));

        session.setAttribute("loggedUser", updatedUser);
        ra.addFlashAttribute("success", "Profile updated successfully! BMI history saved.");
        return "redirect:/profile";
    }

    // ===== BMI CALCULATOR =====
    @GetMapping("/bmi-calculator")
    public String bmiCalculatorPage(HttpSession session, Model model) {
        User user = (User) session.getAttribute("loggedUser");
        if (user == null) return "redirect:/login";
        List<BmiHistory> history = bmiHistoryDAO.getByUserId(user.getUserId());
        model.addAttribute("user", user);
        model.addAttribute("bmiHistory", history);
        return "bmi-calculator";
    }

    @PostMapping("/bmi-calculator/calculate")
    public String calculateBMI(@RequestParam double weight, @RequestParam double height,
                               @RequestParam(required = false) String gender,
                               @RequestParam(required = false) Integer age,
                               HttpSession session, Model model) {
        User user = (User) session.getAttribute("loggedUser");
        if (user == null) return "redirect:/login";

        double bmi = BMIUtil.calculateBMI(weight, height);
        bmi = Math.round(bmi * 100.0) / 100.0;
        String category = BMIUtil.getBMICategory(bmi);
        String g = gender != null ? gender : user.getGender();
        int a = age != null ? age : user.getAge();
        long calories = Math.round(BMIUtil.getRecommendedCalories(user.getProfession(), bmi, g, a));

        // BMI scale position 0-100
        int scalePos = (int) Math.min(98, (bmi / 40.0) * 100);

        List<BmiHistory> history = bmiHistoryDAO.getByUserId(user.getUserId());
        model.addAttribute("user", user);
        model.addAttribute("calcBmi", bmi);
        model.addAttribute("calcCategory", category);
        model.addAttribute("calcWeight", weight);
        model.addAttribute("calcHeight", height);
        model.addAttribute("calcGender", g);
        model.addAttribute("calcAge", a);
        model.addAttribute("calcCalories", calories);
        model.addAttribute("calcScalePos", scalePos);
        model.addAttribute("bmiHistory", history);
        return "bmi-calculator";
    }

    // ===== CALORIE TRACKER =====
    @GetMapping("/calorie-tracker")
    public String calorieTrackerPage(HttpSession session, Model model) {
        User user = (User) session.getAttribute("loggedUser");
        if (user == null) return "redirect:/login";

        double todayCalRaw = calorieLogDAO.getTodayTotalCalories(user.getUserId());
        double targetCalRaw = BMIUtil.getRecommendedCalories(
                user.getProfession(), user.getBmi(), user.getGender(), user.getAge());

        long todayCal  = Math.round(todayCalRaw);
        long targetCal = Math.round(targetCalRaw);
        int pct = (int) Math.min(100, targetCal > 0 ? (todayCal * 100 / targetCal) : 0);

        List<CalorieLog> todayLogs = calorieLogDAO.getTodayLogs(user.getUserId());
        List<CalorieLog> weekLogs  = calorieLogDAO.getWeekLogs(user.getUserId());

        // Compute macro totals in controller — avoid Math in JSP
        double totalP = 0, totalC = 0, totalF = 0;
        for (CalorieLog l : todayLogs) {
            totalP += l.getProtein();
            totalC += l.getCarbohydrates();
            totalF += l.getFat();
        }
        int macroP = (int) Math.round(totalP);
        int macroC = (int) Math.round(totalC);
        int macroF = (int) Math.round(totalF);

        // Bar widths 0-100
        int barP = (int) Math.min(100, macroP > 0 ? macroP * 100 / 80  : 0);
        int barC = (int) Math.min(100, macroC > 0 ? macroC * 100 / 250 : 0);
        int barF = (int) Math.min(100, macroF > 0 ? macroF * 100 / 70  : 0);
        int barM = (int) Math.min(100, todayLogs.size() * 100 / 4);

        // SVG ring: circumference = 2*pi*60 ≈ 377
        int ringOffset = (int) (377 - (377.0 * pct / 100));

        model.addAttribute("user", user);
        model.addAttribute("todayCalories", todayCal);
        model.addAttribute("targetCalories", targetCal);
        model.addAttribute("remaining", targetCal - todayCal);
        model.addAttribute("caloriePct", pct);
        model.addAttribute("calorieOver", todayCal > targetCal);
        model.addAttribute("ringOffset", ringOffset);
        model.addAttribute("todayLogs", todayLogs);
        model.addAttribute("weekLogs",  weekLogs);
        model.addAttribute("macroP", macroP);
        model.addAttribute("macroC", macroC);
        model.addAttribute("macroF", macroF);
        model.addAttribute("barP", barP);
        model.addAttribute("barC", barC);
        model.addAttribute("barF", barF);
        model.addAttribute("barM", barM);
        return "calorie-tracker";
    }

    @PostMapping("/calorie-tracker/add")
    @ResponseBody
    public ResponseEntity<Map<String, Object>> addCalorieLog(
            @RequestParam String foodName,
            @RequestParam double calories,
            @RequestParam double protein,
            @RequestParam double carbohydrates,
            @RequestParam double fat,
            @RequestParam String mealType,
            HttpSession session) {
        Map<String, Object> resp = new HashMap<>();
        User user = (User) session.getAttribute("loggedUser");
        if (user == null) { resp.put("error", "Not logged in"); return ResponseEntity.status(401).body(resp); }

        CalorieLog log = new CalorieLog(user.getUserId(), foodName, calories, protein, carbohydrates, fat, mealType);
        calorieLogDAO.save(log);

        double total = calorieLogDAO.getTodayTotalCalories(user.getUserId());
        double target = BMIUtil.getRecommendedCalories(user.getProfession(), user.getBmi(), user.getGender(), user.getAge());
        long totalRnd  = Math.round(total);
        long targetRnd = Math.round(target);
        int pct = (int) Math.min(100, targetRnd > 0 ? totalRnd * 100 / targetRnd : 0);

        resp.put("success", true);
        resp.put("totalCalories", totalRnd);
        resp.put("remaining", targetRnd - totalRnd);
        resp.put("pct", pct);
        resp.put("logId", log.getLogId());
        return ResponseEntity.ok(resp);
    }

    @PostMapping("/calorie-tracker/delete")
    @ResponseBody
    public ResponseEntity<Map<String, Object>> deleteCalorieLog(
            @RequestParam int logId, HttpSession session) {
        Map<String, Object> resp = new HashMap<>();
        User user = (User) session.getAttribute("loggedUser");
        if (user == null) { resp.put("error", "Not logged in"); return ResponseEntity.status(401).body(resp); }

        calorieLogDAO.deleteLog(logId, user.getUserId());

        double total = calorieLogDAO.getTodayTotalCalories(user.getUserId());
        double target = BMIUtil.getRecommendedCalories(user.getProfession(), user.getBmi(), user.getGender(), user.getAge());
        long totalRnd  = Math.round(total);
        long targetRnd = Math.round(target);
        int pct = (int) Math.min(100, targetRnd > 0 ? totalRnd * 100 / targetRnd : 0);

        resp.put("success", true);
        resp.put("totalCalories", totalRnd);
        resp.put("remaining", targetRnd - totalRnd);
        resp.put("pct", pct);
        return ResponseEntity.ok(resp);
    }

    // ===== FORGOT / RESET PASSWORD =====
    @GetMapping("/forgot-password")
    public String forgotPasswordPage() { return "forgot-password"; }

    @PostMapping("/forgot-password/send-otp")
    public String sendOtp(@RequestParam String email, HttpSession session, RedirectAttributes ra) {
        User user = userDAO.getUserByEmail(email);
        if (user == null) { ra.addFlashAttribute("error", "Email not found!"); return "redirect:/forgot-password"; }
        String otp = EmailUtil.generateOTP();
        userDAO.updateOtp(email, otp);
        EmailUtil.sendOTPEmail(email, otp);
        session.setAttribute("resetEmail", email);
        ra.addFlashAttribute("success", "OTP sent to your email!");
        return "redirect:/verify-otp";
    }

    @GetMapping("/verify-otp")
    public String verifyOtpPage() { return "verify-otp"; }

    @PostMapping("/verify-otp")
    public String verifyOtp(@RequestParam String otp, HttpSession session, RedirectAttributes ra) {
        String email = (String) session.getAttribute("resetEmail");
        User user = userDAO.getUserByEmail(email);
        if (user != null && otp.equals(user.getOtp())) {
            session.setAttribute("otpVerified", true);
            return "redirect:/reset-password";
        }
        ra.addFlashAttribute("error", "Invalid OTP!");
        return "redirect:/verify-otp";
    }

    @GetMapping("/reset-password")
    public String resetPasswordPage(HttpSession session) {
        if (session.getAttribute("otpVerified") == null) return "redirect:/login";
        return "reset-password";
    }

    @PostMapping("/reset-password")
    public String resetPassword(@RequestParam String newPassword, HttpSession session, RedirectAttributes ra) {
        String email = (String) session.getAttribute("resetEmail");
        userDAO.updatePassword(email, BCrypt.hashpw(newPassword, BCrypt.gensalt()));
        session.removeAttribute("resetEmail");
        session.removeAttribute("otpVerified");
        ra.addFlashAttribute("success", "Password reset successful! Please login.");
        return "redirect:/login";
    }

    @GetMapping("/logout")
    public String logout(HttpSession session) { session.invalidate(); return "redirect:/login"; }
}
