package com.health.dao;

import com.health.model.CalorieLog;
import java.util.List;

public interface CalorieLogDAO {
    void save(CalorieLog log);
    List<CalorieLog> getTodayLogs(int userId);
    double getTodayTotalCalories(int userId);
    void deleteLog(int logId, int userId);
    List<CalorieLog> getWeekLogs(int userId);
}
