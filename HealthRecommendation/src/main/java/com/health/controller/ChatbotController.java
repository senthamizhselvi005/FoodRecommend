package com.health.controller;

import com.health.dao.ChatbotDAO;
import com.health.model.ChatbotQuery;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;
import org.springframework.http.ResponseEntity;
import jakarta.servlet.http.HttpSession;
import java.util.*;

@Controller
@RequestMapping("/chatbot")
public class ChatbotController {

    @Autowired
    private ChatbotDAO chatbotDAO;

    @GetMapping("")
    public String chatbotPage(HttpSession session) {
        if (session.getAttribute("loggedUser") == null) return "redirect:/login";
        return "chatbot";
    }

    @PostMapping("/ask")
    @ResponseBody
    public ResponseEntity<Map<String, String>> askChatbot(@RequestBody Map<String, String> body) {
        String userMessage = body.get("message").toLowerCase();
        Map<String, String> response = new HashMap<>();

        List<ChatbotQuery> results = chatbotDAO.findByKeyword(userMessage);
        if (!results.isEmpty()) {
            response.put("reply", results.get(0).getResponse());
        } else {
            response.put("reply", getRuleBasedResponse(userMessage));
        }
        return ResponseEntity.ok(response);
    }

    private String getRuleBasedResponse(String message) {
        if (message.contains("diabetes")) return "For diabetes, focus on low-GI foods like oats, vegetables, and lean proteins. Avoid sugary drinks and white rice.";
        if (message.contains("hypertension") || message.contains("blood pressure")) return "For hypertension, reduce salt intake. Eat potassium-rich foods like bananas, spinach, and avocados.";
        if (message.contains("obesity") || message.contains("weight")) return "For weight management, eat high-fiber foods, drink plenty of water, and exercise regularly for at least 30 minutes daily.";
        if (message.contains("thyroid")) return "For thyroid health, eat selenium-rich foods like Brazil nuts, eggs, and fish. Avoid raw cruciferous vegetables in large amounts.";
        if (message.contains("bmi")) return "BMI (Body Mass Index) is calculated as weight(kg) / height(m)². Normal BMI is 18.5–24.9.";
        if (message.contains("exercise") || message.contains("workout")) return "Regular exercise improves health. Aim for 150 minutes of moderate cardio weekly, plus strength training twice a week.";
        if (message.contains("water") || message.contains("hydration")) return "Drink at least 8 glasses (2 litres) of water daily. Increase intake during exercise or hot weather.";
        if (message.contains("protein")) return "Good protein sources include chicken, eggs, legumes, tofu, and dairy products. Aim for 0.8–1g per kg of body weight.";
        if (message.contains("calories")) return "Daily calorie needs vary by age, gender, and activity level. Generally, 1800–2200 kcal/day is recommended for adults.";
        if (message.contains("sleep")) return "Adults need 7–9 hours of quality sleep per night. Poor sleep is linked to weight gain and weakened immunity.";
        if (message.contains("stress")) return "Manage stress through meditation, yoga, deep breathing, and regular physical activity. Chronic stress affects metabolism.";
        return "I'm here to help with health, food, and wellness queries. Could you be more specific? Try asking about diabetes, weight, BMI, exercise, or nutrition.";
    }
}
