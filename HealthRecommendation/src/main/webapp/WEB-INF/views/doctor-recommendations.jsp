<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<link rel="icon" href="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 64 64'><rect width='64' height='64' rx='14' fill='%231a7a4a'/><text y='46' x='8' font-size='42'>🩺</text></svg>"><meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Doctor Recommendations | HealthCare+</title>
<link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@600;700&family=DM+Sans:wght@300;400;500;600&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<style>
*{margin:0;padding:0;box-sizing:border-box;}body{font-family:'DM Sans',sans-serif;background:#f4f9f6;color:#1e3a2a;}
.page-hero{background:linear-gradient(135deg,#1a3a7a,#2155cd);border-radius:20px;padding:28px 32px;margin-bottom:24px;display:flex;align-items:center;justify-content:space-between;}
.page-hero h2{font-family:'Playfair Display',serif;color:#fff;font-size:26px;margin-bottom:6px;}
.page-hero p{color:rgba(255,255,255,0.65);font-size:13px;}
.spec-badge{background:rgba(255,255,255,0.12);border:1px solid rgba(255,255,255,0.25);border-radius:10px;padding:14px 22px;color:#fff;font-size:14px;font-weight:700;text-align:center;}
.spec-badge .icon{font-size:28px;display:block;margin-bottom:6px;}
.doctor-grid{display:grid;grid-template-columns:repeat(auto-fill,minmax(300px,1fr));gap:20px;}
.doctor-card{background:#fff;border-radius:18px;padding:24px;border:1px solid #e5efe8;transition:all 0.25s;}
.doctor-card:hover{transform:translateY(-4px);box-shadow:0 14px 36px rgba(26,74,122,0.12);}
.doc-header{display:flex;align-items:center;gap:16px;margin-bottom:18px;}
.doc-avatar{width:64px;height:64px;border-radius:18px;background:linear-gradient(135deg,#1a3a7a,#2155cd);display:flex;align-items:center;justify-content:center;font-size:26px;color:#fff;font-weight:800;flex-shrink:0;}
.doc-name{font-size:16px;font-weight:700;color:#0d1f17;}
.doc-spec{font-size:12px;color:#2155cd;font-weight:700;margin-top:3px;background:#e8f0f8;padding:3px 10px;border-radius:6px;display:inline-block;}
.rating-row{display:flex;align-items:center;gap:4px;margin-top:8px;}
.stars{color:#f39c12;font-size:12px;}
.rating-num{font-size:12px;color:#6b7c73;}
.doc-info-grid{display:grid;grid-template-columns:1fr 1fr;gap:10px;margin-bottom:16px;}
.doc-info-item{display:flex;align-items:center;gap:8px;font-size:12px;color:#6b7c73;}
.doc-info-item i{color:#2155cd;width:14px;flex-shrink:0;}
.doc-info-item span{color:#1e3a2a;font-weight:600;}
.suitable-tag{font-size:11px;font-weight:700;color:#1a7a4a;background:#e8f8f0;padding:4px 10px;border-radius:6px;display:inline-block;margin-bottom:16px;}
.exp-bar{height:4px;background:#e8f0f8;border-radius:4px;margin-bottom:16px;}
.exp-fill{height:100%;background:linear-gradient(90deg,#1a3a7a,#2155cd);border-radius:4px;}
.contact-btn{width:100%;padding:11px;background:linear-gradient(135deg,#1a3a7a,#2155cd);color:#fff;border:none;border-radius:10px;font-family:'DM Sans',sans-serif;font-size:13px;font-weight:700;cursor:pointer;display:flex;align-items:center;justify-content:center;gap:8px;transition:all 0.2s;text-decoration:none;}
.contact-btn:hover{opacity:0.9;transform:translateY(-1px);}
.empty-state{text-align:center;padding:60px;color:#9ab5a5;}
.empty-state i{font-size:48px;margin-bottom:16px;display:block;}
</style>
</head>
<body>
<c:set var="currentPage" value="doctor"/>
<%@ include file="navbar.jsp" %>
<div class="main-content">
  <div class="topbar">
    <div class="topbar-title">Doctor Recommendations</div>
    <div class="topbar-right"><span style="font-size:14px;color:#6b7c73;">${user.fullName}</span></div>
  </div>
  <div class="page-content">
    <div class="page-hero">
      <div>
        <h2>👨‍⚕️ Recommended Specialists</h2>
        <p>Based on your condition: <strong style="color:#93c5fd;">${user.healthCondition}</strong> — Suggested: <strong style="color:#93c5fd;">${specialization}</strong></p>
      </div>
      <div class="spec-badge"><span class="icon">🏥</span>${specialization}</div>
    </div>
    <div class="doctor-grid">
      <c:choose>
        <c:when test="${not empty doctors}">
          <c:forEach var="doctor" items="${doctors}">
          <div class="doctor-card">
            <div class="doc-header">
              <c:choose>
                <c:when test="${not empty doctor.imageName}">
                  <img src="${pageContext.request.contextPath}/admin/doctor/image/${doctor.doctorId}" alt="${doctor.doctorName}" class="doc-avatar" style="object-fit:cover;">
                </c:when>
                <c:otherwise>
                  <div class="doc-avatar">${doctor.doctorName.substring(3,4)}</div>
                </c:otherwise>
              </c:choose>
              <div>
                <div class="doc-name">${doctor.doctorName}</div>
                <div class="doc-spec">${doctor.specialization}</div>
                <div class="rating-row">
                  <span class="stars">★★★★★</span>
                  <span class="rating-num">${doctor.rating} · ${doctor.experience} yrs exp</span>
                </div>
              </div>
            </div>
            <span class="suitable-tag">✅ Suitable for ${doctor.suitableFor}</span>
            <div class="exp-bar"><div class="exp-fill" style="width:${(doctor.experience/25)*100}%;"></div></div>
            <div class="doc-info-grid">
              <div class="doc-info-item"><i class="fas fa-hospital"></i><span>${doctor.hospital}</span></div>
              <div class="doc-info-item"><i class="fas fa-map-marker-alt"></i><span>${doctor.location}</span></div>
              <div class="doc-info-item"><i class="fas fa-phone"></i><span>${doctor.contact}</span></div>
              <div class="doc-info-item"><i class="fas fa-calendar-check"></i><span>${doctor.availableDays}</span></div>
            </div>
            <c:if test="${not empty doctor.hospitalLink}">
              <a href="${doctor.hospitalLink}" target="_blank" style="display:flex;align-items:center;gap:6px;font-size:12px;color:#2155cd;font-weight:600;text-decoration:none;margin-bottom:10px;padding:8px 12px;background:#e8f0f8;border-radius:8px;">
                <i class="fas fa-globe"></i> Visit Hospital Website
              </a>
            </c:if>
            <a href="tel:${doctor.contact}" class="contact-btn"><i class="fas fa-phone"></i> Contact Doctor</a>
          </div>
          </c:forEach>
        </c:when>
        <c:otherwise><div class="empty-state"><i class="fas fa-user-md"></i><p>No doctors found for your condition.<br>Admin can add doctors from the admin panel.</p></div></c:otherwise>
      </c:choose>
    </div>
  </div>
</div>
</body>
</html>
