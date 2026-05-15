package com.health.model;

import jakarta.persistence.*;

@Entity
@Table(name = "chatbot_queries")
public class ChatbotQuery {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "query_id")
    private int queryId;

    @Column(name = "keyword", nullable = false, length = 100)
    private String keyword;

    @Column(name = "response", columnDefinition = "TEXT", nullable = false)
    private String response;

    @Column(name = "category", length = 50)
    private String category; // food, exercise, health, general

    public ChatbotQuery() {}

    public int getQueryId() { return queryId; }
    public void setQueryId(int queryId) { this.queryId = queryId; }

    public String getKeyword() { return keyword; }
    public void setKeyword(String keyword) { this.keyword = keyword; }

    public String getResponse() { return response; }
    public void setResponse(String response) { this.response = response; }

    public String getCategory() { return category; }
    public void setCategory(String category) { this.category = category; }
}
