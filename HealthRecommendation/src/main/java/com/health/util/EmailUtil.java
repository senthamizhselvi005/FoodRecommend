package com.health.util;

import javax.mail.*;
import javax.mail.internet.*;
import java.util.Properties;
import java.util.Random;

public class EmailUtil {

    private static final String FROM_EMAIL = "jeeva8work@gmail.com";
    private static final String APP_PASSWORD = "rzky pigk dhii pxmj";

    public static String generateOTP() {
        return String.valueOf(100000 + new Random().nextInt(900000));
    }

    public static boolean sendOTPEmail(String toEmail, String otp) {
        try {
            Properties props = new Properties();
            props.put("mail.smtp.host", "smtp.gmail.com");
            props.put("mail.smtp.port", "587");
            props.put("mail.smtp.auth", "true");
            props.put("mail.smtp.starttls.enable", "true");

            Session session = Session.getInstance(props, new Authenticator() {
                protected PasswordAuthentication getPasswordAuthentication() {
                    return new PasswordAuthentication(FROM_EMAIL, APP_PASSWORD);
                }
            });

            Message message = new MimeMessage(session);
            message.setFrom(new InternetAddress(FROM_EMAIL));
            message.setRecipients(Message.RecipientType.TO, InternetAddress.parse(toEmail));
            message.setSubject("Health Recommendation - OTP Verification");

            String htmlContent = "<div style='font-family:Arial;max-width:500px;margin:auto;padding:30px;background:#f8f9fa;border-radius:10px;'>"
                    + "<h2 style='color:#2ecc71;'>🏥 Health Recommendation System</h2>"
                    + "<p>Your OTP for password reset is:</p>"
                    + "<h1 style='background:#2ecc71;color:white;padding:15px;border-radius:8px;text-align:center;letter-spacing:8px;'>" + otp + "</h1>"
                    + "<p style='color:#666;font-size:12px;'>This OTP is valid for 10 minutes. Do not share it with anyone.</p>"
                    + "</div>";

            message.setContent(htmlContent, "text/html");
            Transport.send(message);
            return true;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
}
