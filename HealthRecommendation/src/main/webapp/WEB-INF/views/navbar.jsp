<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<style>
.sidebar{position:fixed;left:0;top:0;bottom:0;width:260px;background:linear-gradient(180deg,#0d3d24 0%,#0f5a35 100%);z-index:100;display:flex;flex-direction:column;transition:all 0.3s;}
.sidebar-brand{padding:24px 24px;display:flex;align-items:center;gap:12px;border-bottom:1px solid rgba(255,255,255,0.08);}
.sidebar-brand .icon{width:42px;height:42px;background:rgba(46,204,113,0.2);border-radius:12px;display:flex;align-items:center;justify-content:center;font-size:20px;color:#2ecc71;flex-shrink:0;}
.sidebar-brand .text h3{color:#fff;font-family:'Playfair Display',serif;font-size:18px;line-height:1;}
.sidebar-brand .text span{color:rgba(255,255,255,0.5);font-size:11px;}
.sidebar-user{padding:16px 20px;margin:12px 12px 0;background:rgba(255,255,255,0.06);border-radius:14px;border:1px solid rgba(255,255,255,0.08);}
.sidebar-user .avatar{width:40px;height:40px;background:linear-gradient(135deg,#1a7a4a,#2ecc71);border-radius:10px;display:flex;align-items:center;justify-content:center;font-size:16px;color:#fff;font-weight:700;margin-bottom:8px;}
.sidebar-user .name{color:#fff;font-size:13px;font-weight:600;}
.sidebar-user .bmi-badge{display:inline-flex;align-items:center;gap:5px;background:rgba(46,204,113,0.15);border:1px solid rgba(46,204,113,0.3);border-radius:6px;padding:2px 7px;margin-top:5px;}
.sidebar-user .bmi-badge span{font-size:10px;color:#2ecc71;font-weight:600;}
.sidebar-nav{padding:12px;flex:1;overflow-y:auto;}
.nav-section-label{font-size:10px;font-weight:700;letter-spacing:1.5px;color:rgba(255,255,255,0.3);text-transform:uppercase;padding:10px 8px 4px;margin-top:6px;}
.nav-item{display:flex;align-items:center;gap:12px;padding:10px 12px;border-radius:10px;color:rgba(255,255,255,0.65);text-decoration:none;font-size:13.5px;font-weight:500;margin-bottom:2px;transition:all 0.2s;}
.nav-item:hover,.nav-item.active{background:rgba(46,204,113,0.15);color:#fff;}
.nav-item.active{border-left:3px solid #2ecc71;padding-left:9px;}
.nav-item i{width:18px;text-align:center;font-size:14px;}
.sidebar-footer{padding:14px 20px;border-top:1px solid rgba(255,255,255,0.08);}
.logout-btn{display:flex;align-items:center;gap:10px;padding:10px 12px;border-radius:10px;color:rgba(255,100,100,0.8);text-decoration:none;font-size:13.5px;transition:all 0.2s;}
.logout-btn:hover{background:rgba(255,100,100,0.1);color:#ff6b6b;}
.main-content{margin-left:260px;min-height:100vh;background:#f4f9f6;}
.topbar{background:#fff;padding:14px 28px;display:flex;align-items:center;justify-content:space-between;border-bottom:1px solid #e5efe8;position:sticky;top:0;z-index:50;}
.topbar-title{font-family:'Playfair Display',serif;font-size:20px;color:#0d1f17;}
.topbar-right{display:flex;align-items:center;gap:14px;}
.notification-btn{width:38px;height:38px;border-radius:10px;background:#f0f9f3;border:1px solid #d1ead9;display:flex;align-items:center;justify-content:center;color:#1a7a4a;cursor:pointer;position:relative;}
.notification-dot{position:absolute;top:7px;right:7px;width:6px;height:6px;background:#2ecc71;border-radius:50%;}
.page-content{padding:24px 28px;}
</style>
<div class="sidebar">
  <div class="sidebar-brand">
    <div class="icon"><i class="fas fa-heartbeat"></i></div>
    <div class="text"><h3>HealthCare+</h3><span>Health Management</span></div>
  </div>
  <div class="sidebar-user">
    <div class="avatar">${loggedUser.fullName.substring(0,1).toUpperCase()}</div>
    <div class="name">${loggedUser.fullName}</div>
    <div class="bmi-badge"><i class="fas fa-chart-line" style="font-size:9px;color:#2ecc71;"></i><span>BMI: ${loggedUser.bmi} — ${loggedUser.bmiCategory}</span></div>
  </div>
  <nav class="sidebar-nav">
    <div class="nav-section-label">Main</div>
    <a href="${pageContext.request.contextPath}/dashboard" class="nav-item ${currentPage=='dashboard'?'active':''}"><i class="fas fa-th-large"></i> Dashboard</a>
    <a href="${pageContext.request.contextPath}/profile" class="nav-item ${currentPage=='profile'?'active':''}"><i class="fas fa-user-circle"></i> My Profile</a>
    <div class="nav-section-label">Recommendations</div>
    <a href="${pageContext.request.contextPath}/food/recommendations" class="nav-item ${currentPage=='food'?'active':''}"><i class="fas fa-utensils"></i> Food Plan</a>
    <a href="${pageContext.request.contextPath}/doctor/recommendations" class="nav-item ${currentPage=='doctor'?'active':''}"><i class="fas fa-user-md"></i> Doctors</a>
    <a href="${pageContext.request.contextPath}/restaurant/recommendations" class="nav-item ${currentPage=='restaurant'?'active':''}"><i class="fas fa-store"></i> Restaurants</a>
    <div class="nav-section-label">Health Tools</div>
    <a href="${pageContext.request.contextPath}/calorie-tracker" class="nav-item ${currentPage=='calorie'?'active':''}"><i class="fas fa-fire"></i> Calorie Tracker</a>
    <a href="${pageContext.request.contextPath}/bmi-calculator" class="nav-item ${currentPage=='bmi'?'active':''}"><i class="fas fa-calculator"></i> BMI History</a>
    <a href="${pageContext.request.contextPath}/chatbot" class="nav-item ${currentPage=='chatbot'?'active':''}"><i class="fas fa-robot"></i> Health Chatbot</a>
  </nav>
  <div class="sidebar-footer">
    <a href="${pageContext.request.contextPath}/logout" class="logout-btn"><i class="fas fa-sign-out-alt"></i> Sign Out</a>
  </div>
</div>
