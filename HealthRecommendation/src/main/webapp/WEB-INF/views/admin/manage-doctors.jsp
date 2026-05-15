<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<%@ taglib prefix="fn" uri="jakarta.tags.functions"%>
<!DOCTYPE html><html lang="en"><head><meta charset="UTF-8">
<link rel="icon" href="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 64 64'><rect width='64' height='64' rx='14' fill='%231a3a7a'/><text y='46' x='8' font-size='42'>🛡️</text></svg>"><meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Manage Doctors | Admin</title><link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@600;700&family=DM+Sans:wght@300;400;500;600&display=swap" rel="stylesheet"><link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css"><style>*{margin:0;padding:0;box-sizing:border-box;}body{font-family:"DM Sans",sans-serif;background:#f0f4f8;}.toolbar{display:flex;align-items:center;justify-content:space-between;margin-bottom:20px;}.toolbar h3{font-family:"Playfair Display",serif;font-size:18px;color:#0d1f17;}.data-table{width:100%;border-collapse:collapse;background:#fff;border-radius:16px;overflow:hidden;border:1px solid #e2e8f0;}.data-table th{font-size:11px;font-weight:700;color:#9ab5a5;text-transform:uppercase;letter-spacing:1px;padding:14px 16px;text-align:left;background:#fafffe;border-bottom:2px solid #e5efe8;}.data-table td{padding:12px 16px;font-size:13px;color:#2e4a3a;border-bottom:1px solid #f4f8f5;}.data-table tr:hover td{background:#f8fdf9;}.btn-edit{padding:6px 12px;background:#e8f0f8;color:#1a4a7a;border:none;border-radius:8px;font-size:12px;font-weight:600;cursor:pointer;text-decoration:none;margin-right:6px;}.btn-del{padding:6px 12px;background:#fef2f2;color:#b91c1c;border:none;border-radius:8px;font-size:12px;font-weight:600;cursor:pointer;text-decoration:none;}.form-card{background:#fff;border-radius:16px;padding:28px;border:1px solid #e2e8f0;margin-bottom:24px;}.form-card h4{font-family:"Playfair Display",serif;font-size:16px;color:#0d1f17;margin-bottom:20px;padding-bottom:12px;border-bottom:2px solid #e5efe8;}.form-grid{display:grid;grid-template-columns:1fr 1fr;gap:16px;}.form-group label{display:block;font-size:11px;font-weight:700;color:#6b7c73;text-transform:uppercase;letter-spacing:1.2px;margin-bottom:7px;}input,select,textarea{width:100%;padding:11px 14px;border:1.5px solid #d1e8dc;border-radius:10px;font-family:"DM Sans",sans-serif;font-size:13px;color:#1e3a2a;background:#fafffe;outline:none;transition:all 0.2s;}input:focus,select:focus{border-color:#2ecc71;box-shadow:0 0 0 3px rgba(46,204,113,0.08);}textarea{height:80px;resize:vertical;}.btn-save{padding:11px 28px;background:linear-gradient(135deg,#1a7a4a,#2ecc71);color:#fff;border:none;border-radius:10px;font-family:"DM Sans",sans-serif;font-size:13px;font-weight:700;cursor:pointer;}.alert{padding:12px 16px;border-radius:10px;margin-bottom:18px;font-size:13px;display:flex;align-items:center;gap:8px;}.alert-success{background:#f0fdf4;color:#1a7a4a;border:1px solid #bbf7d0;}.stars{color:#f39c12;font-size:12px;}</style></head><body>
<c:set var="adminPage" value="doctors"/>
<%@ include file="admin-navbar.jsp" %>
<div class="admin-main">
  <div class="admin-topbar"><div class="admin-topbar-title">👨‍⚕️ Manage Doctors</div><div class="admin-badge-green"><i class="fas fa-user-md"></i> Specialist Database</div></div>
  <div class="admin-page-content">
    <c:if test="${not empty success}"><div class="alert alert-success"><i class="fas fa-check-circle"></i>${success}</div></c:if>
    <div class="form-card">
      <h4><c:choose><c:when test="${doctor.doctorId != 0}">✏️ Edit Doctor</c:when><c:otherwise>➕ Add New Doctor</c:otherwise></c:choose></h4>
      <form method="post" action="${pageContext.request.contextPath}/admin/doctors/save" enctype="multipart/form-data">
        <input type="hidden" name="doctorId" value="${doctor.doctorId}"/>
        <div class="form-grid">
          <div class="form-group"><label>Doctor Name *</label><input type="text" name="doctorName" value="${doctor.doctorName}" placeholder="Dr. Full Name" required></div>
          <div class="form-group"><label>Specialization</label><select name="specialization"><option value="Endocrinologist" ${doctor.specialization=='Endocrinologist'?'selected':''}>Endocrinologist</option><option value="Cardiologist" ${doctor.specialization=='Cardiologist'?'selected':''}>Cardiologist</option><option value="Nutritionist" ${doctor.specialization=='Nutritionist'?'selected':''}>Nutritionist</option><option value="Diabetologist" ${doctor.specialization=='Diabetologist'?'selected':''}>Diabetologist</option><option value="Bariatric Surgeon" ${doctor.specialization=='Bariatric Surgeon'?'selected':''}>Bariatric Surgeon</option><option value="General Physician" ${doctor.specialization=='General Physician'?'selected':''}>General Physician</option></select></div>
          <div class="form-group"><label>Hospital / Clinic</label><input type="text" name="hospital" value="${doctor.hospital}" placeholder="Hospital name"></div>
          <div class="form-group"><label>Location / City</label><input type="text" name="location" value="${doctor.location}" placeholder="Chennai, Bangalore..."></div>
          <div class="form-group"><label>Contact Number</label><input type="text" name="contact" value="${doctor.contact}" placeholder="98765 43210"></div>
          <div class="form-group"><label>Email</label><input type="email" name="email" value="${doctor.email}" placeholder="doctor@hospital.com"></div>
          <div class="form-group"><label>Suitable For (Condition)</label><select name="suitableFor"><option value="All" ${doctor.suitableFor=='All'?'selected':''}>All</option><option value="Diabetes" ${doctor.suitableFor=='Diabetes'?'selected':''}>Diabetes</option><option value="Hypertension" ${doctor.suitableFor=='Hypertension'?'selected':''}>Hypertension</option><option value="Obesity" ${doctor.suitableFor=='Obesity'?'selected':''}>Obesity</option><option value="Thyroid" ${doctor.suitableFor=='Thyroid'?'selected':''}>Thyroid</option></select></div>
          <div class="form-group"><label>Experience (Years)</label><input type="number" name="experience" value="${doctor.experience}" placeholder="10"></div>
          <div class="form-group"><label>Rating (0-5)</label><input type="number" step="0.1" min="0" max="5" name="rating" value="${doctor.rating}" placeholder="4.8"></div>
          <div class="form-group"><label>Available Days</label><input type="text" name="availableDays" value="${doctor.availableDays}" placeholder="Mon-Fri"></div>
          <div class="form-group"><label>Hospital Website Link</label><input type="url" name="hospitalLink" value="${doctor.hospitalLink}" placeholder="https://apollo.com/doctor/..."></div>
          <div class="form-group">
            <label>Profile Photo (JPG / PNG, max 5MB)</label>
            <input type="file" name="imageFile" accept="image/*" onchange="previewImg(this,'docImgPrev')" style="padding:8px 14px;cursor:pointer;">
            <c:if test="${doctor.doctorId != 0 and not empty doctor.imageName}">
              <div style="margin-top:8px;display:flex;align-items:center;gap:10px;">
                <img id="docImgPrev" src="${pageContext.request.contextPath}/admin/doctor/image/${doctor.doctorId}" style="width:56px;height:56px;object-fit:cover;border-radius:50%;border:2px solid #d1e8dc;">
                <span style="font-size:11px;color:#6b7c73;">Current: ${doctor.imageName}</span>
              </div>
            </c:if>
            <c:if test="${doctor.doctorId == 0 or empty doctor.imageName}">
              <img id="docImgPrev" src="" style="display:none;width:56px;height:56px;object-fit:cover;border-radius:50%;margin-top:8px;border:2px solid #d1e8dc;">
            </c:if>
          </div>
        </div>
        <div style="margin-top:18px;display:flex;gap:10px;align-items:center;">
          <button type="submit" class="btn-save">💾 Save Doctor</button>
          <c:if test="${doctor.doctorId != 0}"><a href="${pageContext.request.contextPath}/admin/doctors" style="color:#6b7c73;font-size:13px;text-decoration:none;">Cancel</a></c:if>
        </div>
      </form>
    </div>
    <div class="toolbar"><h3>All Doctors (Total: ${fn:length(doctors)})</h3></div>
    <table class="data-table">
      <tr><th>#</th><th>Name</th><th>Specialization</th><th>Hospital</th><th>Condition</th><th>Exp</th><th>Rating</th><th>Actions</th></tr>
      <c:forEach var="d" items="${doctors}" varStatus="s">
      <tr>
        <td>${s.count}</td>
        <td><strong>${d.doctorName}</strong><br><span style="font-size:11px;color:#9ab5a5;">${d.location}</span></td>
        <td><span style="background:#e8f0f8;color:#1a4a7a;font-size:11px;padding:3px 8px;border-radius:6px;font-weight:600;">${d.specialization}</span></td>
        <td>${d.hospital}</td>
        <td>${d.suitableFor}</td>
        <td>${d.experience} yrs</td>
        <td><span class="stars">★</span> ${d.rating}</td>
        <td>
          <a href="${pageContext.request.contextPath}/admin/doctors/edit/${d.doctorId}" class="btn-edit">✏️ Edit</a>
          <a href="${pageContext.request.contextPath}/admin/doctors/delete/${d.doctorId}" class="btn-del" onclick="return confirm('Delete?')">🗑️ Del</a>
        </td>
      </tr>
      </c:forEach>
    </table>
  </div>
</div>
<script>function previewImg(input,previewId){const f=input.files[0];if(!f)return;const r=new FileReader();r.onload=e=>{const img=document.getElementById(previewId);img.src=e.target.result;img.style.display="block";};r.readAsDataURL(f);}</script></body></html>
