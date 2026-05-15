package com.health.model;

import jakarta.persistence.*;

@Entity
@Table(name = "restaurants")
public class Restaurant {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "restaurant_id")
    private int restaurantId;

    @Column(name = "restaurant_name", nullable = false, length = 150)
    private String restaurantName;

    @Column(name = "location", length = 200)
    private String location;

    @Column(name = "food_type", length = 50)
    private String foodType;

    @Column(name = "health_category", length = 100)
    private String healthCategory;

    @Column(name = "contact", length = 20)
    private String contact;

    @Column(name = "email", length = 150)
    private String email;

    @Column(name = "rating")
    private double rating;

    @Column(name = "opening_hours", length = 100)
    private String openingHours;

    @Column(name = "suitable_for", length = 100)
    private String suitableFor;

    @Column(name = "website_link", length = 255)
    private String websiteLink;

    @Column(name = "description", columnDefinition = "TEXT")
    private String description;

    // Image stored as binary in DB
    @Column(name = "image_name", length = 255)
    private String imageName;

    @Column(name = "image_type", length = 100)
    private String imageType;

    @Lob
    @Column(name = "image_data", columnDefinition = "MEDIUMBLOB")
    private byte[] imageData;

    public Restaurant() {}

    public int getRestaurantId() { return restaurantId; }
    public void setRestaurantId(int restaurantId) { this.restaurantId = restaurantId; }

    public String getRestaurantName() { return restaurantName; }
    public void setRestaurantName(String restaurantName) { this.restaurantName = restaurantName; }

    public String getLocation() { return location; }
    public void setLocation(String location) { this.location = location; }

    public String getFoodType() { return foodType; }
    public void setFoodType(String foodType) { this.foodType = foodType; }

    public String getHealthCategory() { return healthCategory; }
    public void setHealthCategory(String healthCategory) { this.healthCategory = healthCategory; }

    public String getContact() { return contact; }
    public void setContact(String contact) { this.contact = contact; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public double getRating() { return rating; }
    public void setRating(double rating) { this.rating = rating; }

    public String getOpeningHours() { return openingHours; }
    public void setOpeningHours(String openingHours) { this.openingHours = openingHours; }

    public String getSuitableFor() { return suitableFor; }
    public void setSuitableFor(String suitableFor) { this.suitableFor = suitableFor; }

    public String getWebsiteLink() { return websiteLink; }
    public void setWebsiteLink(String websiteLink) { this.websiteLink = websiteLink; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public String getImageName() { return imageName; }
    public void setImageName(String imageName) { this.imageName = imageName; }

    public String getImageType() { return imageType; }
    public void setImageType(String imageType) { this.imageType = imageType; }

    public byte[] getImageData() { return imageData; }
    public void setImageData(byte[] imageData) { this.imageData = imageData; }
}
