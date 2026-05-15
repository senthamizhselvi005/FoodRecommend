package com.health.dao;

import com.health.model.ChatbotQuery;
import java.util.List;

public interface ChatbotDAO {
    List<ChatbotQuery> findByKeyword(String keyword);
}
