package com.health.model;

import jakarta.persistence.*;

@Entity
@Table(name = "health_profiles")
public class HealthProfile {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "profile_id")
    private int profileId;

    @Column(name = "user_id")
    private int userId;

    @Column(name = "bmi")
    private double bmi;

    @Column(name = "bmi_category", length = 30)
    private String bmiCategory;

    @Column(name = "health_condition", length = 100)
    private String healthCondition;

    @Column(name = "recommended_calories")
    private double recommendedCalories;

    @Column(name = "activity_level", length = 50)
    private String activityLevel;

    @Column(name = "notes", columnDefinition = "TEXT")
    private String notes;

    public HealthProfile() {}

    public int getProfileId() { return profileId; }
    public void setProfileId(int profileId) { this.profileId = profileId; }

    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }

    public double getBmi() { return bmi; }
    public void setBmi(double bmi) { this.bmi = bmi; }

    public String getBmiCategory() { return bmiCategory; }
    public void setBmiCategory(String bmiCategory) { this.bmiCategory = bmiCategory; }

    public String getHealthCondition() { return healthCondition; }
    public void setHealthCondition(String healthCondition) { this.healthCondition = healthCondition; }

    public double getRecommendedCalories() { return recommendedCalories; }
    public void setRecommendedCalories(double recommendedCalories) { this.recommendedCalories = recommendedCalories; }

    public String getActivityLevel() { return activityLevel; }
    public void setActivityLevel(String activityLevel) { this.activityLevel = activityLevel; }

    public String getNotes() { return notes; }
    public void setNotes(String notes) { this.notes = notes; }
}
