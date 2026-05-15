package com.health.dao;

import com.health.model.Doctor;
import java.util.List;

public interface DoctorDAO {
    void saveDoctor(Doctor doctor);
    Doctor getDoctorById(int doctorId);
    List<Doctor> getAllDoctors();
    List<Doctor> getDoctorsByCondition(String healthCondition);
    List<Doctor> getDoctorsBySpecialization(String specialization);
    void updateDoctor(Doctor doctor);
    void deleteDoctor(int doctorId);
}
