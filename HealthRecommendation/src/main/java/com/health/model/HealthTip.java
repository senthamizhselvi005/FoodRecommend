package com.health.model;

import jakarta.persistence.*;

@Entity
@Table(name = "health_tips")
public class HealthTip {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private int tipId;

    @Column(name = "condition_tag", length = 50)
    private String conditionTag; // Diabetes, Hypertension, Obesity, Thyroid, All

    @Column(name = "tip_text", columnDefinition = "TEXT")
    private String tipText;

    @Column(name = "icon", length = 10)
    private String icon;

    @Column(name = "category", length = 50)
    private String category; // diet, exercise, lifestyle, medication

    public HealthTip() {}
    public int getTipId() { return tipId; }
    public void setTipId(int tipId) { this.tipId = tipId; }
    public String getConditionTag() { return conditionTag; }
    public void setConditionTag(String conditionTag) { this.conditionTag = conditionTag; }
    public String getTipText() { return tipText; }
    public void setTipText(String tipText) { this.tipText = tipText; }
    public String getIcon() { return icon; }
    public void setIcon(String icon) { this.icon = icon; }
    public String getCategory() { return category; }
    public void setCategory(String category) { this.category = category; }
}
