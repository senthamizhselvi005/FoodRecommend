<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1.0">
<link rel="icon" href="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 64 64'><rect width='64' height='64' rx='14' fill='%231a7a4a'/><text y='46' x='8' font-size='42'>🩺</text></svg>">
<title>Dashboard | HealthCare+</title>
<link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@600;700&family=DM+Sans:wght@300;400;500;600&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<style>
*{margin:0;padding:0;box-sizing:border-box;}body{font-family:'DM Sans',sans-serif;background:#f4f9f6;color:#1e3a2a;animation:fadeIn 0.4s ease;}
@keyframes fadeIn{from{opacity:0;transform:translateY(6px)}to{opacity:1;transform:translateY(0)}}
.welcome-banner{background:linear-gradient(135deg,#0d3d24 0%,#1a7a4a 60%,#27ae60 100%);border-radius:20px;padding:28px 32px;margin-bottom:24px;display:flex;align-items:center;justify-content:space-between;position:relative;overflow:hidden;}
.welcome-banner::after{content:'';position:absolute;right:-40px;top:-40px;width:200px;height:200px;background:rgba(46,204,113,0.1);border-radius:50%;}
.welcome-text h2{font-family:'Playfair Display',serif;color:#fff;font-size:26px;margin-bottom:6px;}
.welcome-text p{color:rgba(255,255,255,0.7);font-size:13px;}
.welcome-actions{display:flex;gap:10px;position:relative;z-index:2;}
.btn-white{padding:10px 18px;background:rgba(255,255,255,0.15);color:#fff;border:1.5px solid rgba(255,255,255,0.3);border-radius:10px;font-size:13px;font-weight:600;text-decoration:none;display:flex;align-items:center;gap:7px;backdrop-filter:blur(4px);transition:all 0.2s;}
.btn-white:hover{background:rgba(255,255,255,0.25);}
.stats-grid{display:grid;grid-template-columns:repeat(4,1fr);gap:16px;margin-bottom:22px;}
.stat-card{background:#fff;border-radius:16px;padding:20px;border:1px solid #e5efe8;transition:all 0.2s;}
.stat-card:hover{transform:translateY(-2px);box-shadow:0 8px 24px rgba(26,122,74,0.1);}
.stat-icon{width:44px;height:44px;border-radius:13px;display:flex;align-items:center;justify-content:center;font-size:18px;margin-bottom:12px;}
.stat-icon.green{background:#e8f8f0;color:#1a7a4a;}.stat-icon.blue{background:#e8f0f8;color:#1a4a7a;}
.stat-icon.orange{background:#fef3e8;color:#b45309;}.stat-icon.purple{background:#f3e8fe;color:#7a1ab4;}
.stat-value{font-size:24px;font-weight:700;color:#0d1f17;font-family:'Playfair Display',serif;}
.stat-label{font-size:12px;color:#6b7c73;margin-top:3px;}
.stat-badge{display:inline-block;font-size:10px;font-weight:600;padding:2px 7px;border-radius:20px;margin-top:6px;}
.badge-normal{background:#e8f8f0;color:#1a7a4a;}.badge-warning{background:#fef3e8;color:#b45309;}.badge-danger{background:#fef2f2;color:#b91c1c;}
.content-grid{display:grid;grid-template-columns:1fr 1fr;gap:18px;margin-bottom:22px;}
.card{background:#fff;border-radius:16px;padding:22px;border:1px solid #e5efe8;}
.card-header-row{display:flex;align-items:center;justify-content:space-between;margin-bottom:18px;}
.card-title{font-family:'Playfair Display',serif;font-size:17px;color:#0d1f17;}
.view-all{font-size:12px;color:#1a7a4a;font-weight:600;text-decoration:none;background:#e8f8f0;padding:4px 10px;border-radius:6px;}
.quick-action-grid{display:grid;grid-template-columns:repeat(2,1fr);gap:10px;}
.quick-action{display:flex;align-items:center;gap:12px;padding:14px;border-radius:12px;text-decoration:none;border:1.5px solid transparent;transition:all 0.2s;}
.quick-action.green{background:#e8f8f0;border-color:#c0e8d0;}.quick-action.blue{background:#e8f0f8;border-color:#c0d0e8;}
.quick-action.orange{background:#fef3e8;border-color:#f0d8b0;}.quick-action.purple{background:#f3e8fe;border-color:#d8c0f0;}
.quick-action.teal{background:#e8fef8;border-color:#b0e8d0;}.quick-action.red{background:#fff0f0;border-color:#f0c0c0;}
.quick-action:hover{transform:translateY(-2px);box-shadow:0 4px 14px rgba(0,0,0,0.08);}
.qa-icon{width:38px;height:38px;border-radius:10px;display:flex;align-items:center;justify-content:center;font-size:16px;flex-shrink:0;}
.qa-text .title{font-size:13px;font-weight:600;color:#0d1f17;}.qa-text .sub{font-size:11px;color:#6b7c73;margin-top:1px;}
.health-info-item{display:flex;align-items:center;justify-content:space-between;padding:10px 0;border-bottom:1px solid #f0f6f2;}
.health-info-item:last-child{border-bottom:none;}
.hi-label{font-size:13px;color:#6b7c73;}.hi-value{font-size:13px;font-weight:600;color:#0d1f17;}
.bmi-bar-wrap{margin-top:14px;}
.bmi-labels{display:flex;justify-content:space-between;font-size:10px;color:#9ab5a5;margin-bottom:5px;}
.bmi-bar{height:8px;background:#e8f0ec;border-radius:8px;position:relative;overflow:visible;}
.bmi-fill{height:100%;border-radius:8px;background:linear-gradient(90deg,#3498db,#2ecc71,#f39c12,#e74c3c);}
.bmi-marker{position:absolute;top:-3px;width:14px;height:14px;background:#fff;border:3px solid #1a7a4a;border-radius:50%;transform:translateX(-50%);box-shadow:0 2px 6px rgba(0,0,0,0.2);}
/* Calorie Ring Widget */
.calorie-widget{background:#fff;border-radius:16px;padding:22px;border:1px solid #e5efe8;margin-bottom:22px;}
.calorie-inner{display:grid;grid-template-columns:auto 1fr;gap:24px;align-items:center;}
.ring-wrap{position:relative;width:120px;height:120px;flex-shrink:0;}
.ring-wrap svg{transform:rotate(-90deg);}
.ring-center{position:absolute;top:50%;left:50%;transform:translate(-50%,-50%);text-align:center;}
.ring-center .kcal{font-size:20px;font-weight:700;color:#0d1f17;font-family:'Playfair Display',serif;}
.ring-center .lbl{font-size:9px;color:#9ab5a5;text-transform:uppercase;letter-spacing:0.5px;}
.calorie-info{display:flex;flex-direction:column;gap:10px;}
.calorie-stat{display:flex;align-items:center;justify-content:space-between;}
.calorie-stat .cs-label{font-size:12px;color:#6b7c73;}
.calorie-stat .cs-val{font-size:13px;font-weight:700;color:#0d1f17;}
.calorie-bar-outer{height:6px;background:#f0f6f2;border-radius:6px;overflow:hidden;margin-top:3px;}
.calorie-bar-fill{height:100%;border-radius:6px;background:linear-gradient(90deg,#1a7a4a,#2ecc71);transition:width 0.8s ease;}
.calorie-bar-fill.over{background:linear-gradient(90deg,#f39c12,#e74c3c);}
.today-logs{margin-top:14px;}
.log-item{display:flex;align-items:center;justify-content:space-between;padding:7px 10px;background:#f8fdf9;border-radius:8px;margin-bottom:5px;font-size:12px;}
.log-item .lname{font-weight:600;color:#0d1f17;}.log-item .ltype{color:#9ab5a5;margin-left:5px;}
.log-item .lcal{font-weight:700;color:#1a7a4a;}
.macro-row{display:grid;grid-template-columns:repeat(4,1fr);gap:8px;margin-top:12px;}
.macro-item{background:#f8fdf9;border-radius:8px;padding:8px;text-align:center;}
.macro-item .mval{font-size:14px;font-weight:700;color:#0d1f17;}
.macro-item .mlbl{font-size:9px;color:#9ab5a5;text-transform:uppercase;}
/* Tip card */
.tip-card{background:linear-gradient(135deg,#e8f8f0,#f0fff8);border:1px solid #b8e8cc;border-radius:14px;padding:16px 20px;display:flex;align-items:flex-start;gap:14px;}
.tip-icon{width:38px;height:38px;background:#1a7a4a;border-radius:10px;display:flex;align-items:center;justify-content:center;color:#fff;font-size:16px;flex-shrink:0;}
.tip-text{font-size:13px;color:#1e4a30;line-height:1.6;}
.tip-text strong{color:#0d3d24;}
</style>
</head>
<body>
<c:set var="currentPage" value="dashboard"/>
<%@ include file="navbar.jsp" %>
<div class="main-content">
  <div class="topbar">
    <div class="topbar-title">Dashboard</div>
    <div class="topbar-right">
      <div class="notification-btn"><i class="fas fa-bell"></i><div class="notification-dot"></div></div>
      <span style="font-size:13px;font-weight:500;color:#1e3a2a;">${loggedUser.fullName}</span>
    </div>
  </div>
  <div class="page-content">

    <div class="welcome-banner">
      <div class="welcome-text">
        <h2>Good day, ${loggedUser.fullName.split(' ')[0]}! 🌱</h2>
        <p>Here's your personalized health overview for today</p>
      </div>
      <div class="welcome-actions">
        <a href="${pageContext.request.contextPath}/food/recommendations" class="btn-white"><i class="fas fa-utensils"></i> Meal Plan</a>
        <a href="${pageContext.request.contextPath}/calorie-tracker" class="btn-white"><i class="fas fa-fire"></i> Track Calories</a>
        <a href="${pageContext.request.contextPath}/chatbot" class="btn-white"><i class="fas fa-robot"></i> Chatbot</a>
      </div>
    </div>

    <div class="stats-grid">
      <div class="stat-card">
        <div class="stat-icon green"><i class="fas fa-weight"></i></div>
        <div class="stat-value">${loggedUser.bmi}</div>
        <div class="stat-label">Your BMI Score</div>
        <c:choose>
          <c:when test="${loggedUser.bmiCategory=='Normal'}"><span class="stat-badge badge-normal"><i class="fas fa-check"></i> ${loggedUser.bmiCategory}</span></c:when>
          <c:when test="${loggedUser.bmiCategory=='Underweight'||loggedUser.bmiCategory=='Overweight'}"><span class="stat-badge badge-warning">${loggedUser.bmiCategory}</span></c:when>
          <c:otherwise><span class="stat-badge badge-danger">${loggedUser.bmiCategory}</span></c:otherwise>
        </c:choose>
      </div>
      <div class="stat-card">
        <div class="stat-icon orange"><i class="fas fa-briefcase"></i></div>
        <div class="stat-value" style="font-size:15px;margin-top:4px;">${loggedUser.profession}</div>
        <div class="stat-label">Profession</div>
        <span class="stat-badge badge-warning">${loggedUser.foodPreference}</span>
      </div>
      <div class="stat-card">
        <div class="stat-icon purple"><i class="fas fa-stethoscope"></i></div>
        <div class="stat-value" style="font-size:15px;margin-top:4px;">${loggedUser.healthCondition}</div>
        <div class="stat-label">Health Condition</div>
        <span class="stat-badge badge-normal">Monitored ✓</span>
      </div>
      <div class="stat-card">
        <div class="stat-icon blue"><i class="fas fa-fire"></i></div>
        <div class="stat-value" id="dashCals">${todayCalories}</div>
        <div class="stat-label">Calories Today</div>
        <span class="stat-badge ${todayCalories > targetCalories ? 'badge-danger' : 'badge-normal'}">Target: ${targetCalories}</span>
      </div>
    </div>

    <!-- Calorie Ring Widget -->
    <div class="calorie-widget">
      <div class="card-header-row">
        <span class="card-title">📊 Today's Calorie Progress</span>
        <a href="${pageContext.request.contextPath}/calorie-tracker" class="view-all">Full Tracker →</a>
      </div>
      <div class="calorie-inner">
        <div class="ring-wrap">
          
          
          <svg width="120" height="120" viewBox="0 0 120 120">
            <circle cx="60" cy="60" r="50" fill="none" stroke="#f0f6f2" stroke-width="12"/>
            <circle cx="60" cy="60" r="50" fill="none" stroke="${calorieOver ? '#e74c3c' : '#2ecc71'}" stroke-width="12"
              stroke-dasharray="314" stroke-dashoffset="${314 - (314 * caloriePct / 100)}"
              stroke-linecap="round" style="transition:stroke-dashoffset 1s ease;"/>
          </svg>
          <div class="ring-center">
            <div class="kcal">${todayCalories}</div>
            <div class="lbl">kcal eaten</div>
          </div>
        </div>
        <div class="calorie-info">
          <div class="calorie-stat"><span class="cs-label">Target calories</span><span class="cs-val">${targetCalories} kcal</span></div>
          <div class="calorie-bar-outer">
            <div class="calorie-bar-fill ${calorieOver ? 'over' : ''}" style="width:${caloriePct}%;"></div>
          </div>
          <div class="calorie-stat"><span class="cs-label">Remaining</span>
            <span class="cs-val" style="color:${targetCalories - todayCalories < 0 ? '#e74c3c' : '#1a7a4a'};">
              ${targetCalories - todayCalories < 0 ? '+' : ''}${todayCalories - targetCalories < 0 ? targetCalories - todayCalories : todayCalories - targetCalories} kcal ${todayCalories > targetCalories ? 'over' : 'left'}
            </span>
          </div>
          <div style="font-size:12px;color:#6b7c73;margin-top:4px;">
            <i class="fas fa-info-circle" style="color:#1a7a4a;"></i>
            Meals logged today: <strong>${todayLogs.size()}</strong>
          </div>
        </div>
      </div>
      <c:if test="${not empty todayLogs}">
        <div class="today-logs" style="margin-top:16px;">
          <div style="font-size:12px;font-weight:600;color:#6b7c73;margin-bottom:8px;">TODAY'S LOGGED MEALS</div>
          <c:forEach var="log" items="${todayLogs}" varStatus="vs">
            <c:if test="${vs.index < 4}">
            <div class="log-item">
              <span><span class="lname">${log.foodName}</span><span class="ltype">(${log.mealType})</span></span>
              <span class="lcal">${log.calories} kcal</span>
            </div>
            </c:if>
          </c:forEach>
          <c:if test="${todayLogs.size() > 4}">
            <a href="${pageContext.request.contextPath}/calorie-tracker" style="font-size:12px;color:#1a7a4a;font-weight:600;">+${todayLogs.size()-4} more → View all</a>
          </c:if>
        </div>
      </c:if>
    </div>

    <div class="content-grid">
      <div class="card">
        <div class="card-header-row"><span class="card-title">Quick Actions</span></div>
        <div class="quick-action-grid">
          <a href="${pageContext.request.contextPath}/food/recommendations" class="quick-action green">
            <div class="qa-icon" style="background:#c8f0d8;color:#1a7a4a;"><i class="fas fa-utensils"></i></div>
            <div class="qa-text"><div class="title">Food Plan</div><div class="sub">Personalized meals</div></div>
          </a>
          <a href="${pageContext.request.contextPath}/calorie-tracker" class="quick-action red">
            <div class="qa-icon" style="background:#ffd8d8;color:#c0392b;"><i class="fas fa-fire"></i></div>
            <div class="qa-text"><div class="title">Calorie Log</div><div class="sub">Track what you eat</div></div>
          </a>
          <a href="${pageContext.request.contextPath}/doctor/recommendations" class="quick-action blue">
            <div class="qa-icon" style="background:#c8d8f0;color:#1a4a7a;"><i class="fas fa-user-md"></i></div>
            <div class="qa-text"><div class="title">Find Doctors</div><div class="sub">Specialist advice</div></div>
          </a>
          <a href="${pageContext.request.contextPath}/restaurant/recommendations" class="quick-action orange">
            <div class="qa-icon" style="background:#f8d8b0;color:#b45309;"><i class="fas fa-store"></i></div>
            <div class="qa-text"><div class="title">Restaurants</div><div class="sub">Healthy options</div></div>
          </a>
          <a href="${pageContext.request.contextPath}/bmi-calculator" class="quick-action teal">
            <div class="qa-icon" style="background:#c0f0dc;color:#0d7a4a;"><i class="fas fa-calculator"></i></div>
            <div class="qa-text"><div class="title">BMI History</div><div class="sub">Track your progress</div></div>
          </a>
          <a href="${pageContext.request.contextPath}/chatbot" class="quick-action purple">
            <div class="qa-icon" style="background:#e0c8f8;color:#7a1ab4;"><i class="fas fa-robot"></i></div>
            <div class="qa-text"><div class="title">Chatbot</div><div class="sub">Ask health questions</div></div>
          </a>
        </div>
      </div>
      <div class="card">
        <div class="card-header-row"><span class="card-title">Health Profile</span><a href="${pageContext.request.contextPath}/profile" class="view-all">Edit</a></div>
        <div class="health-info-item"><span class="hi-label">Height</span><span class="hi-value">${loggedUser.height} cm</span></div>
        <div class="health-info-item"><span class="hi-label">Weight</span><span class="hi-value">${loggedUser.weight} kg</span></div>
        <div class="health-info-item"><span class="hi-label">Age / Gender</span><span class="hi-value">${loggedUser.age} yrs / ${loggedUser.gender}</span></div>
        <div class="health-info-item"><span class="hi-label">BMI Category</span><span class="hi-value">${loggedUser.bmiCategory}</span></div>
        <div class="health-info-item"><span class="hi-label">Condition</span><span class="hi-value">${loggedUser.healthCondition}</span></div>
        <div class="bmi-bar-wrap">
          <div class="bmi-labels"><span>&lt;18.5 Underweight</span><span>18.5-25 Normal</span><span>&gt;30 Obese</span></div>
          <div class="bmi-bar">
            <div class="bmi-fill" style="width:100%;"></div>
            <div class="bmi-marker" style="left:${loggedUser.bmi > 39 ? 98 : loggedUser.bmi * 100 / 40}%;"></div>
          </div>
        </div>
      </div>
    </div>

    <div class="tip-card">
      <div class="tip-icon"><i class="fas fa-lightbulb"></i></div>
      <div class="tip-text">
        <strong>💡 Health Tip for ${loggedUser.healthCondition != null ? loggedUser.healthCondition : 'You'}:</strong><br>
        <c:choose>
          <c:when test="${loggedUser.healthCondition=='Diabetes'}">Focus on low-glycemic index foods and eat every 3-4 hours. Avoid white rice, sugary drinks and processed foods. Exercise 30 minutes daily to improve insulin sensitivity.</c:when>
          <c:when test="${loggedUser.healthCondition=='Hypertension'}">Follow DASH diet — reduce salt below 1500mg/day, increase potassium-rich foods (banana, spinach, avocado). Avoid processed foods and limit caffeine.</c:when>
          <c:when test="${loggedUser.healthCondition=='Obesity'}">Create a 500 kcal daily deficit, eat high-fiber vegetables and lean protein. Drink 3 litres water daily. Aim for 45 min exercise per day for sustainable weight loss.</c:when>
          <c:when test="${loggedUser.healthCondition=='Thyroid'}">Eat selenium-rich foods (Brazil nuts, eggs, tuna) and iodine sources (seafood, dairy). Limit raw cruciferous vegetables. Take medication consistently at the same time each day.</c:when>
          <c:otherwise>As a ${loggedUser.profession}, take short breaks every hour to stretch. Drink 8 glasses of water daily, maintain 7-9 hours of sleep, and eat regular balanced meals.</c:otherwise>
        </c:choose>
      </div>
    </div>

  </div>
</div>
</body>
</html>
