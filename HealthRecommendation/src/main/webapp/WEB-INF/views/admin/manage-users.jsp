<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<%@ taglib prefix="fn" uri="jakarta.tags.functions"%>
<!DOCTYPE html><html lang="en"><head><meta charset="UTF-8">
<link rel="icon" href="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 64 64'><rect width='64' height='64' rx='14' fill='%231a3a7a'/><text y='46' x='8' font-size='42'>🛡️</text></svg>"><meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Manage Users | Admin</title><link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@600;700&family=DM+Sans:wght@300;400;500;600&display=swap" rel="stylesheet"><link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css"><style>*{margin:0;padding:0;box-sizing:border-box;}body{font-family:"DM Sans",sans-serif;background:#f0f4f8;}.toolbar{display:flex;align-items:center;justify-content:space-between;margin-bottom:20px;}.toolbar h3{font-family:"Playfair Display",serif;font-size:18px;color:#0d1f17;}.data-table{width:100%;border-collapse:collapse;background:#fff;border-radius:16px;overflow:hidden;border:1px solid #e2e8f0;}.data-table th{font-size:11px;font-weight:700;color:#9ab5a5;text-transform:uppercase;letter-spacing:1px;padding:14px 16px;text-align:left;background:#fafffe;border-bottom:2px solid #e5efe8;}.data-table td{padding:12px 16px;font-size:13px;color:#2e4a3a;border-bottom:1px solid #f4f8f5;}.data-table tr:hover td{background:#f8fdf9;}.btn-edit{padding:6px 12px;background:#e8f0f8;color:#1a4a7a;border:none;border-radius:8px;font-size:12px;font-weight:600;cursor:pointer;text-decoration:none;margin-right:6px;}.btn-del{padding:6px 12px;background:#fef2f2;color:#b91c1c;border:none;border-radius:8px;font-size:12px;font-weight:600;cursor:pointer;text-decoration:none;}.form-card{background:#fff;border-radius:16px;padding:28px;border:1px solid #e2e8f0;margin-bottom:24px;}.form-card h4{font-family:"Playfair Display",serif;font-size:16px;color:#0d1f17;margin-bottom:20px;padding-bottom:12px;border-bottom:2px solid #e5efe8;}.form-grid{display:grid;grid-template-columns:1fr 1fr;gap:16px;}.form-group label{display:block;font-size:11px;font-weight:700;color:#6b7c73;text-transform:uppercase;letter-spacing:1.2px;margin-bottom:7px;}input,select,textarea{width:100%;padding:11px 14px;border:1.5px solid #d1e8dc;border-radius:10px;font-family:"DM Sans",sans-serif;font-size:13px;color:#1e3a2a;background:#fafffe;outline:none;transition:all 0.2s;}input:focus,select:focus{border-color:#2ecc71;box-shadow:0 0 0 3px rgba(46,204,113,0.08);}textarea{height:80px;resize:vertical;}.btn-save{padding:11px 28px;background:linear-gradient(135deg,#1a7a4a,#2ecc71);color:#fff;border:none;border-radius:10px;font-family:"DM Sans",sans-serif;font-size:13px;font-weight:700;cursor:pointer;}.alert{padding:12px 16px;border-radius:10px;margin-bottom:18px;font-size:13px;display:flex;align-items:center;gap:8px;}.alert-success{background:#f0fdf4;color:#1a7a4a;border:1px solid #bbf7d0;}.stars{color:#f39c12;font-size:12px;}</style></head><body>
<c:set var="adminPage" value="users"/>
<%@ include file="admin-navbar.jsp" %>
<div class="admin-main">
  <div class="admin-topbar"><div class="admin-topbar-title">👥 Manage Users</div><div class="admin-badge-green"><i class="fas fa-users"></i> User Accounts</div></div>
  <div class="admin-page-content">
    <c:if test="${not empty success}"><div class="alert alert-success"><i class="fas fa-check-circle"></i>${success}</div></c:if>
    <div class="toolbar"><h3>All Registered Users (${fn:length(users)} total)</h3></div>
    <table class="data-table">
      <tr><th>#</th><th>Name / Email</th><th>Age/Gender</th><th>Condition</th><th>BMI</th><th>Profession</th><th>Preference</th><th>Status</th><th>Actions</th></tr>
      <c:forEach var="u" items="${users}" varStatus="s">
      <tr>
        <td>${s.count}</td>
        <td><strong>${u.fullName}</strong><br><span style="font-size:11px;color:#9ab5a5;">${u.email}</span></td>
        <td>${u.age} yrs / ${u.gender}</td>
        <td><span style="background:#e8f8f0;color:#1a7a4a;font-size:11px;padding:3px 8px;border-radius:6px;font-weight:600;">${u.healthCondition}</span></td>
        <td><strong>${u.bmi}</strong><br><span style="font-size:11px;color:#6b7c73;">${u.bmiCategory}</span></td>
        <td>${u.profession}</td>
        <td>${u.foodPreference}</td>
        <td>
          <c:choose>
            <c:when test="${u.active}"><span style="background:#e8f8f0;color:#1a7a4a;font-size:11px;font-weight:700;padding:3px 8px;border-radius:6px;">Active</span></c:when>
            <c:otherwise><span style="background:#fef2f2;color:#b91c1c;font-size:11px;font-weight:700;padding:3px 8px;border-radius:6px;">Inactive</span></c:otherwise>
          </c:choose>
        </td>
        <td>
          <a href="${pageContext.request.contextPath}/admin/users/toggle/${u.userId}" class="btn-edit">⚡ Toggle</a>
          <a href="${pageContext.request.contextPath}/admin/users/delete/${u.userId}" class="btn-del" onclick="return confirm('Delete user ${u.fullName}?')">🗑️ Del</a>
        </td>
      </tr>
      </c:forEach>
    </table>
  </div>
</div>
</body></html>
