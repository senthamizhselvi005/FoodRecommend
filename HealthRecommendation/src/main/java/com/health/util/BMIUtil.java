package com.health.util;

public class BMIUtil {

    public static double calculateBMI(double weightKg, double heightCm) {
        double heightM = heightCm / 100.0;
        return Math.round((weightKg / (heightM * heightM)) * 100.0) / 100.0;
    }

    public static String getBMICategory(double bmi) {
        if (bmi < 18.5) return "Underweight";
        else if (bmi < 25.0) return "Normal";
        else if (bmi < 30.0) return "Overweight";
        else return "Obese";
    }

    public static double getRecommendedCalories(String profession, double bmi, String gender, int age) {
        double base = gender != null && gender.equalsIgnoreCase("Male") ? 2000 : 1800;
        if (profession != null) {
            switch (profession.toLowerCase()) {
                case "construction worker": case "athlete": case "farmer": base += 400; break;
                case "software engineer": case "accountant": case "officer": base -= 200; break;
                case "teacher": case "nurse": case "doctor": base += 100; break;
            }
        }
        if (bmi > 30) base -= 300;
        else if (bmi < 18.5) base += 300;
        if (age > 50) base -= 100;
        return base;
    }

    public static String getDoctorSpecialization(String healthCondition) {
        if (healthCondition == null) return "General Physician";
        switch (healthCondition.toLowerCase()) {
            case "diabetes": return "Endocrinologist";
            case "hypertension": return "Cardiologist";
            case "obesity": return "Nutritionist";
            case "thyroid": return "Endocrinologist";
            default: return "General Physician";
        }
    }
}
