package com.health.controller;

import com.health.dao.DoctorDAO;
import com.health.model.Doctor;
import com.health.model.User;
import com.health.util.BMIUtil;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/doctor")
public class DoctorController {

    @Autowired
    private DoctorDAO doctorDAO;

    @GetMapping("/recommendations")
    public String doctorRecommendations(HttpSession session, Model model) {
        User user = (User) session.getAttribute("loggedUser");
        if (user == null) return "redirect:/login";

        String specialization = BMIUtil.getDoctorSpecialization(user.getHealthCondition());
        model.addAttribute("user", user);
        model.addAttribute("doctors", doctorDAO.getDoctorsByCondition(user.getHealthCondition()));
        model.addAttribute("specialization", specialization);
        return "doctor-recommendations";
    }

    @GetMapping("/all")
    public String allDoctors(Model model, HttpSession session) {
        if (session.getAttribute("loggedUser") == null) return "redirect:/login";
        model.addAttribute("doctors", doctorDAO.getAllDoctors());
        return "doctor-list";
    }

    @GetMapping("/admin/add")
    public String addDoctorPage(Model model) { model.addAttribute("doctor", new Doctor()); return "admin/add-doctor"; }

    @PostMapping("/admin/add")
    public String addDoctor(@ModelAttribute Doctor doctor) { doctorDAO.saveDoctor(doctor); return "redirect:/doctor/all"; }

    @GetMapping("/admin/delete/{id}")
    public String deleteDoctor(@PathVariable int id) { doctorDAO.deleteDoctor(id); return "redirect:/doctor/all"; }
}
