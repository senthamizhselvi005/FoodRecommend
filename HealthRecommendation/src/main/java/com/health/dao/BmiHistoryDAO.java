package com.health.dao;

import com.health.model.BmiHistory;
import java.util.List;

public interface BmiHistoryDAO {
    void save(BmiHistory bmiHistory);
    List<BmiHistory> getByUserId(int userId);
    BmiHistory getLatest(int userId);
}
