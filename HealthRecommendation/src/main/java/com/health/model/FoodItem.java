package com.health.model;

import jakarta.persistence.*;

@Entity
@Table(name = "food_items")
public class FoodItem {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "food_id")
    private int foodId;

    @Column(name = "food_name", nullable = false, length = 100)
    private String foodName;

    @Column(name = "category", length = 20)
    private String category;

    @Column(name = "calories")
    private double calories;

    @Column(name = "protein")
    private double protein;

    @Column(name = "carbohydrates")
    private double carbohydrates;

    @Column(name = "fat")
    private double fat;

    @Column(name = "suitable_for", length = 100)
    private String suitableFor;

    @Column(name = "suitable_profession", length = 150)
    private String suitableProfession;

    @Column(name = "meal_type", length = 30)
    private String mealType;

    @Column(name = "description", columnDefinition = "TEXT")
    private String description;

    // ✅ Use Double (wrapper) NOT double (primitive) — allows NULL from DB
    @Column(name = "serving_size", length = 50)
    private String servingSize;

    @Column(name = "serving_unit", length = 30)
    private String servingUnit;

    @Column(name = "serving_quantity")
    private Double servingQuantity;   // ← Double not double (nullable!)

    @Column(name = "image_name", length = 255)
    private String imageName;

    @Column(name = "image_type", length = 100)
    private String imageType;

    @Lob
    @Column(name = "image_data", columnDefinition = "MEDIUMBLOB")
    private byte[] imageData;

    public FoodItem() {}

    // Getters & Setters
    public int getFoodId() { return foodId; }
    public void setFoodId(int foodId) { this.foodId = foodId; }
    public String getFoodName() { return foodName; }
    public void setFoodName(String foodName) { this.foodName = foodName; }
    public String getCategory() { return category; }
    public void setCategory(String category) { this.category = category; }
    public double getCalories() { return calories; }
    public void setCalories(double calories) { this.calories = calories; }
    public double getProtein() { return protein; }
    public void setProtein(double protein) { this.protein = protein; }
    public double getCarbohydrates() { return carbohydrates; }
    public void setCarbohydrates(double carbohydrates) { this.carbohydrates = carbohydrates; }
    public double getFat() { return fat; }
    public void setFat(double fat) { this.fat = fat; }
    public String getSuitableFor() { return suitableFor; }
    public void setSuitableFor(String suitableFor) { this.suitableFor = suitableFor; }
    public String getSuitableProfession() { return suitableProfession; }
    public void setSuitableProfession(String suitableProfession) { this.suitableProfession = suitableProfession; }
    public String getMealType() { return mealType; }
    public void setMealType(String mealType) { this.mealType = mealType; }
    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }
    public String getServingSize() { return servingSize; }
    public void setServingSize(String servingSize) { this.servingSize = servingSize; }
    public String getServingUnit() { return servingUnit; }
    public void setServingUnit(String servingUnit) { this.servingUnit = servingUnit; }

    // ✅ Returns double (safe default 1.0 if null)
    public double getServingQuantity() {
        return servingQuantity != null ? servingQuantity : 1.0;
    }
    public void setServingQuantity(Double servingQuantity) {
        this.servingQuantity = servingQuantity;
    }

    public String getImageName() { return imageName; }
    public void setImageName(String imageName) { this.imageName = imageName; }
    public String getImageType() { return imageType; }
    public void setImageType(String imageType) { this.imageType = imageType; }
    public byte[] getImageData() { return imageData; }
    public void setImageData(byte[] imageData) { this.imageData = imageData; }
}
