package com.health.daoimpl;

import com.health.dao.DoctorDAO;
import com.health.model.Doctor;
import org.hibernate.Session;
import org.hibernate.SessionFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;
import java.util.List;

@Repository
@Transactional
public class DoctorDAOImpl implements DoctorDAO {

    @Autowired
    private SessionFactory sessionFactory;

    private Session getSession() { return sessionFactory.getCurrentSession(); }

    @Override
    public void saveDoctor(Doctor doctor) { getSession().save(doctor); }

    @Override
    public Doctor getDoctorById(int doctorId) { return getSession().get(Doctor.class, doctorId); }

    @Override
    @SuppressWarnings("unchecked")
    public List<Doctor> getAllDoctors() {
        return getSession().createQuery("FROM Doctor").list();
    }

    @Override
    @SuppressWarnings("unchecked")
    public List<Doctor> getDoctorsByCondition(String healthCondition) {
        if (healthCondition == null || healthCondition.trim().isEmpty()) {
            return getAllDoctors();
        }
        List<Doctor> results = getSession()
            .createQuery("FROM Doctor WHERE suitableFor LIKE :condition OR suitableFor = 'All' ORDER BY rating DESC")
            .setParameter("condition", "%" + healthCondition.trim() + "%")
            .list();
        return results.isEmpty() ? getAllDoctors() : results;
    }

    @Override
    @SuppressWarnings("unchecked")
    public List<Doctor> getDoctorsBySpecialization(String specialization) {
        return getSession().createQuery("FROM Doctor WHERE specialization LIKE :spec")
                .setParameter("spec", "%" + specialization + "%").list();
    }

    @Override
    public void updateDoctor(Doctor doctor) { getSession().update(doctor); }

    @Override
    public void deleteDoctor(int doctorId) {
        Doctor d = getDoctorById(doctorId);
        if (d != null) getSession().delete(d);
    }
}
