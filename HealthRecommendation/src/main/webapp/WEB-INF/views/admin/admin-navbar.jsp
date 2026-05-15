<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<style>
.admin-sidebar{position:fixed;left:0;top:0;bottom:0;width:260px;background:linear-gradient(180deg,#0a1628 0%,#0d2137 100%);z-index:100;display:flex;flex-direction:column;}
.asb-brand{padding:28px 24px;display:flex;align-items:center;gap:12px;border-bottom:1px solid rgba(255,255,255,0.06);}
.asb-brand .icon{width:40px;height:40px;background:linear-gradient(135deg,#1a7a4a,#2ecc71);border-radius:12px;display:flex;align-items:center;justify-content:center;font-size:18px;}
.asb-brand h3{color:#fff;font-family:'Playfair Display',serif;font-size:17px;line-height:1;}
.asb-brand span{color:rgba(255,255,255,0.35);font-size:10px;font-weight:600;letter-spacing:1.5px;text-transform:uppercase;}
.asb-admin-info{margin:16px;background:rgba(255,255,255,0.05);border-radius:14px;padding:14px 16px;border:1px solid rgba(255,255,255,0.06);}
.asb-admin-info .name{color:#fff;font-size:13px;font-weight:600;}
.asb-admin-info .role{color:rgba(46,204,113,0.8);font-size:11px;font-weight:700;letter-spacing:1px;text-transform:uppercase;margin-top:3px;}
.asb-nav{padding:12px;flex:1;}
.asb-section-label{font-size:10px;font-weight:700;letter-spacing:1.5px;color:rgba(255,255,255,0.25);text-transform:uppercase;padding:12px 8px 6px;}
.asb-item{display:flex;align-items:center;gap:12px;padding:11px 14px;border-radius:10px;color:rgba(255,255,255,0.55);text-decoration:none;font-size:13px;font-weight:500;margin-bottom:2px;transition:all 0.2s;}
.asb-item:hover,.asb-item.active{background:rgba(46,204,113,0.12);color:#fff;}
.asb-item.active{border-left:3px solid #2ecc71;padding-left:11px;}
.asb-item i{width:18px;text-align:center;}
.asb-footer{padding:16px;border-top:1px solid rgba(255,255,255,0.06);}
.asb-logout{display:flex;align-items:center;gap:10px;padding:11px 14px;color:rgba(255,100,100,0.7);font-size:13px;text-decoration:none;border-radius:10px;transition:all 0.2s;}
.asb-logout:hover{background:rgba(255,100,100,0.08);color:#ff6b6b;}
.admin-main{margin-left:260px;min-height:100vh;background:#f0f4f8;}
.admin-topbar{background:#fff;padding:16px 32px;display:flex;align-items:center;justify-content:space-between;border-bottom:1px solid #e2e8f0;position:sticky;top:0;z-index:50;}
.admin-topbar-title{font-family:'Playfair Display',serif;font-size:20px;color:#0d1f17;}
.admin-badge-green{background:#e8f8f0;color:#1a7a4a;font-size:12px;font-weight:700;padding:5px 12px;border-radius:20px;display:flex;align-items:center;gap:6px;}
.admin-page-content{padding:28px 32px;}
</style>
<link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@600;700&family=DM+Sans:wght@300;400;500;600&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<div class="admin-sidebar">
  <div class="asb-brand">
    <div class="icon">🛡️</div>
    <div><h3>HealthCare+</h3><span>Admin Panel</span></div>
  </div>
  <div class="asb-admin-info">
    <div class="name">👋 ${loggedAdmin.fullName}</div>
    <div class="role">Root Administrator</div>
  </div>
  <nav class="asb-nav">
    <div class="asb-section-label">Overview</div>
    <a href="${pageContext.request.contextPath}/admin/dashboard" class="asb-item ${adminPage=='dashboard'?'active':''}"><i class="fas fa-th-large"></i> Dashboard</a>
    <div class="asb-section-label">Manage</div>
    <a href="${pageContext.request.contextPath}/admin/users" class="asb-item ${adminPage=='users'?'active':''}"><i class="fas fa-users"></i> Users</a>
    <a href="${pageContext.request.contextPath}/admin/food" class="asb-item ${adminPage=='food'?'active':''}"><i class="fas fa-utensils"></i> Food Items</a>
    <a href="${pageContext.request.contextPath}/admin/doctors" class="asb-item ${adminPage=='doctors'?'active':''}"><i class="fas fa-user-md"></i> Doctors</a>
    <a href="${pageContext.request.contextPath}/admin/restaurants" class="asb-item ${adminPage=='restaurants'?'active':''}"><i class="fas fa-store"></i> Restaurants</a>
  </nav>
  <div class="asb-footer">
    <a href="${pageContext.request.contextPath}/admin/logout" class="asb-logout"><i class="fas fa-sign-out-alt"></i> Sign Out</a>
  </div>
</div>
