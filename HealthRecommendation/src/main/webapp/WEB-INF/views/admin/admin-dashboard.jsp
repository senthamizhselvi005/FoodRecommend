<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<link rel="icon" href="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 64 64'><rect width='64' height='64' rx='14' fill='%231a3a7a'/><text y='46' x='8' font-size='42'>🛡️</text></svg>"><meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Admin Dashboard | HealthCare+</title>
<style>
*{margin:0;padding:0;box-sizing:border-box;}body{font-family:'DM Sans',sans-serif;background:#f0f4f8;color:#1e3a2a;}
.stats-grid{display:grid;grid-template-columns:repeat(4,1fr);gap:20px;margin-bottom:28px;}
.stat-card{background:#fff;border-radius:18px;padding:24px;border:1px solid #e2e8f0;display:flex;align-items:center;gap:18px;transition:all 0.2s;}
.stat-card:hover{transform:translateY(-2px);box-shadow:0 8px 24px rgba(0,0,0,0.07);}
.sc-icon{width:56px;height:56px;border-radius:16px;display:flex;align-items:center;justify-content:center;font-size:22px;flex-shrink:0;}
.sc-icon.green{background:#e8f8f0;color:#1a7a4a;}
.sc-icon.blue{background:#e8f0f8;color:#1a4a7a;}
.sc-icon.orange{background:#fef3e8;color:#b45309;}
.sc-icon.purple{background:#f3e8fe;color:#7a1ab4;}
.sc-val{font-family:'Playfair Display',serif;font-size:30px;font-weight:800;color:#0d1f17;}
.sc-lbl{font-size:12px;color:#6b7c73;margin-top:2px;}
.content-grid{display:grid;grid-template-columns:1fr 1fr;gap:20px;}
.card{background:#fff;border-radius:18px;padding:24px;border:1px solid #e2e8f0;}
.card-title{font-family:'Playfair Display',serif;font-size:18px;color:#0d1f17;margin-bottom:18px;display:flex;align-items:center;gap:10px;}
.user-table{width:100%;border-collapse:collapse;}
.user-table th{font-size:11px;font-weight:700;color:#9ab5a5;text-transform:uppercase;letter-spacing:1px;padding:8px 12px;text-align:left;border-bottom:2px solid #f0f6f2;}
.user-table td{padding:10px 12px;font-size:13px;color:#2e4a3a;border-bottom:1px solid #f8fdf9;}
.user-table tr:last-child td{border-bottom:none;}
.badge{font-size:10px;font-weight:700;padding:3px 8px;border-radius:6px;}
.badge-active{background:#e8f8f0;color:#1a7a4a;}
.badge-inactive{background:#fef2f2;color:#b91c1c;}
.quick-links{display:grid;grid-template-columns:1fr 1fr;gap:12px;}
.ql-item{display:flex;align-items:center;gap:14px;padding:16px;border-radius:14px;text-decoration:none;border:1.5px solid transparent;transition:all 0.2s;}
.ql-item.green{background:#e8f8f0;border-color:#c0e8d0;color:#1a7a4a;}
.ql-item.blue{background:#e8f0f8;border-color:#c0d0e8;color:#1a4a7a;}
.ql-item.orange{background:#fef3e8;border-color:#f0d8b0;color:#b45309;}
.ql-item.purple{background:#f3e8fe;border-color:#d8c0f0;color:#7a1ab4;}
.ql-item:hover{transform:translateY(-2px);box-shadow:0 4px 12px rgba(0,0,0,0.07);}
.ql-icon{width:40px;height:40px;border-radius:12px;display:flex;align-items:center;justify-content:center;font-size:18px;}
.ql-icon.green{background:#c8f0d8;}
.ql-icon.blue{background:#c8d8f0;}
.ql-icon.orange{background:#f8d8b0;}
.ql-icon.purple{background:#e0c8f8;}
.ql-text .title{font-size:14px;font-weight:700;}
.ql-text .sub{font-size:11px;color:#6b7c73;}
.welcome-strip{background:linear-gradient(135deg,#042a16,#1a7a4a);border-radius:18px;padding:28px 32px;margin-bottom:24px;display:flex;align-items:center;justify-content:space-between;}
.ws-text h2{font-family:'Playfair Display',serif;color:#fff;font-size:24px;margin-bottom:6px;}
.ws-text p{color:rgba(255,255,255,0.6);font-size:13px;}
.ws-icon{font-size:52px;opacity:0.8;}
</style>
</head>
<body>
<c:set var="adminPage" value="dashboard"/>
<%@ include file="admin-navbar.jsp" %>
<div class="admin-main">
  <div class="admin-topbar">
    <div class="admin-topbar-title">Admin Dashboard</div>
    <div class="admin-badge-green"><i class="fas fa-shield-check"></i> Secure Admin Session</div>
  </div>
  <div class="admin-page-content">
    <div class="welcome-strip">
      <div class="ws-text">
        <h2>Welcome back, ${loggedAdmin.fullName}! 🛡️</h2>
        <p>Here's an overview of the HealthCare+ platform</p>
      </div>
      <div class="ws-icon">📊</div>
    </div>
    <div class="stats-grid">
      <div class="stat-card">
        <div class="sc-icon green"><i class="fas fa-users"></i></div>
        <div><div class="sc-val">${totalUsers}</div><div class="sc-lbl">Registered Users</div></div>
      </div>
      <div class="stat-card">
        <div class="sc-icon blue"><i class="fas fa-utensils"></i></div>
        <div><div class="sc-val">${totalFoods}</div><div class="sc-lbl">Food Items</div></div>
      </div>
      <div class="stat-card">
        <div class="sc-icon orange"><i class="fas fa-user-md"></i></div>
        <div><div class="sc-val">${totalDoctors}</div><div class="sc-lbl">Doctors Listed</div></div>
      </div>
      <div class="stat-card">
        <div class="sc-icon purple"><i class="fas fa-store"></i></div>
        <div><div class="sc-val">${totalRestaurants}</div><div class="sc-lbl">Restaurants</div></div>
      </div>
    </div>
    <div class="content-grid">
      <div class="card">
        <div class="card-title">🔗 Quick Actions</div>
        <div class="quick-links">
          <a href="${pageContext.request.contextPath}/admin/food" class="ql-item green">
            <div class="ql-icon green"><i class="fas fa-plus"></i></div>
            <div class="ql-text"><div class="title">Add Food</div><div class="sub">Manage food database</div></div>
          </a>
          <a href="${pageContext.request.contextPath}/admin/doctors" class="ql-item blue">
            <div class="ql-icon blue"><i class="fas fa-user-md"></i></div>
            <div class="ql-text"><div class="title">Add Doctor</div><div class="sub">Manage specialists</div></div>
          </a>
          <a href="${pageContext.request.contextPath}/admin/restaurants" class="ql-item orange">
            <div class="ql-icon orange"><i class="fas fa-store"></i></div>
            <div class="ql-text"><div class="title">Add Restaurant</div><div class="sub">Manage locations</div></div>
          </a>
          <a href="${pageContext.request.contextPath}/admin/users" class="ql-item purple">
            <div class="ql-icon purple"><i class="fas fa-users"></i></div>
            <div class="ql-text"><div class="title">View Users</div><div class="sub">Manage accounts</div></div>
          </a>
        </div>
      </div>
      <div class="card">
        <div class="card-title">👥 Recent Users</div>
        <table class="user-table">
          <tr><th>Name</th><th>Condition</th><th>Status</th></tr>
          <c:forEach var="u" items="${recentUsers}" begin="0" end="7">
          <tr>
            <td><strong>${u.fullName}</strong><br><span style="font-size:11px;color:#9ab5a5;">${u.email}</span></td>
            <td>${u.healthCondition}</td>
            <td><span class="badge ${u.active ? 'badge-active' : 'badge-inactive'}">${u.active ? 'Active' : 'Inactive'}</span></td>
          </tr>
          </c:forEach>
        </table>
      </div>
    </div>
  </div>
</div>
</body>
</html>
