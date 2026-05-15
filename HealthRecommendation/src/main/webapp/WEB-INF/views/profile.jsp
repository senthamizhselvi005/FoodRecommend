<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<link rel="icon" href="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 64 64'><rect width='64' height='64' rx='14' fill='%231a7a4a'/><text y='46' x='8' font-size='42'>🩺</text></svg>"><meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>My Profile | HealthCare+</title>
<link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@600;700&family=DM+Sans:wght@300;400;500;600&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<style>
*{margin:0;padding:0;box-sizing:border-box;}body{font-family:'DM Sans',sans-serif;background:#f4f9f6;color:#1e3a2a;}
.profile-header{background:linear-gradient(135deg,#0d3d24,#1a7a4a);border-radius:20px;padding:32px;margin-bottom:24px;display:flex;align-items:center;gap:24px;position:relative;overflow:hidden;}
.profile-header::after{content:'';position:absolute;right:-60px;top:-60px;width:200px;height:200px;background:rgba(46,204,113,0.08);border-radius:50%;}
.ph-avatar{width:80px;height:80px;background:linear-gradient(135deg,rgba(46,204,113,0.3),rgba(46,204,113,0.1));border:3px solid rgba(46,204,113,0.4);border-radius:20px;display:flex;align-items:center;justify-content:center;font-size:36px;font-weight:800;color:#fff;flex-shrink:0;}
.ph-name{font-family:'Playfair Display',serif;color:#fff;font-size:26px;margin-bottom:4px;}
.ph-email{color:rgba(255,255,255,0.6);font-size:13px;}
.ph-badges{display:flex;gap:8px;margin-top:12px;flex-wrap:wrap;}
.ph-badge{background:rgba(255,255,255,0.12);border:1px solid rgba(255,255,255,0.2);border-radius:8px;padding:5px 12px;font-size:12px;color:#fff;font-weight:600;}
.ph-badge.green{background:rgba(46,204,113,0.2);border-color:rgba(46,204,113,0.4);}
.content-grid{display:grid;grid-template-columns:1fr 1.5fr;gap:20px;}
.card{background:#fff;border-radius:18px;padding:24px;border:1px solid #e5efe8;}
.card-title{font-family:'Playfair Display',serif;font-size:18px;color:#0d1f17;margin-bottom:18px;padding-bottom:12px;border-bottom:2px solid #f0f6f2;display:flex;align-items:center;gap:8px;}
.info-row{display:flex;justify-content:space-between;align-items:center;padding:11px 0;border-bottom:1px solid #f4faf6;}
.info-row:last-child{border-bottom:none;}
.ir-label{font-size:12px;color:#9ab5a5;font-weight:600;text-transform:uppercase;letter-spacing:0.8px;}
.ir-value{font-size:13px;font-weight:700;color:#0d1f17;}
.bmi-meter{margin-top:18px;background:#f0f7f3;border-radius:12px;padding:16px;}
.bm-header{display:flex;justify-content:space-between;align-items:center;margin-bottom:10px;}
.bm-val{font-family:'Playfair Display',serif;font-size:28px;font-weight:800;color:#1a7a4a;}
.bm-cat{font-size:12px;font-weight:700;padding:4px 10px;border-radius:6px;}
.bm-cat.Normal{background:#e8f8f0;color:#1a7a4a;}
.bm-cat.Underweight,.bm-cat.Overweight{background:#fef3e8;color:#b45309;}
.bm-cat.Obese{background:#fef2f2;color:#b91c1c;}
.bmi-track{height:8px;background:#e0ede5;border-radius:8px;position:relative;margin-top:6px;}
.bmi-fill{height:100%;border-radius:8px;background:linear-gradient(90deg,#3498db 0%,#2ecc71 30%,#f39c12 60%,#e74c3c 100%);}
.bmi-dot{position:absolute;top:-4px;width:16px;height:16px;background:#fff;border:3px solid #1a7a4a;border-radius:50%;transform:translateX(-50%);box-shadow:0 2px 8px rgba(0,0,0,0.2);}
.bmi-scale-labels{display:flex;justify-content:space-between;font-size:10px;color:#9ab5a5;margin-top:6px;}
.form-group{margin-bottom:16px;}
.form-group label{display:block;font-size:11px;font-weight:700;color:#6b7c73;text-transform:uppercase;letter-spacing:1.2px;margin-bottom:7px;}
.input-wrap{position:relative;}
.input-wrap i{position:absolute;left:13px;top:50%;transform:translateY(-50%);color:#9ab5a5;font-size:13px;}
.form-control{width:100%;padding:11px 13px 11px 38px;border:1.5px solid #d1e8dc;border-radius:10px;font-family:'DM Sans',sans-serif;font-size:13px;color:#1e3a2a;background:#fafffe;outline:none;transition:all 0.2s;}
.form-control:focus{border-color:#2ecc71;box-shadow:0 0 0 3px rgba(46,204,113,0.08);}
select.form-control{padding-left:13px;}
.form-grid-2{display:grid;grid-template-columns:1fr 1fr;gap:14px;}
.btn-save{padding:12px 28px;background:linear-gradient(135deg,#1a7a4a,#2ecc71);color:#fff;border:none;border-radius:10px;font-family:'DM Sans',sans-serif;font-size:14px;font-weight:700;cursor:pointer;transition:all 0.2s;}
.btn-save:hover{transform:translateY(-1px);box-shadow:0 6px 18px rgba(46,204,113,0.3);}
.alert{padding:12px 16px;border-radius:10px;margin-bottom:16px;font-size:13px;display:flex;align-items:center;gap:8px;}
.alert-success{background:#f0fdf4;color:#1a7a4a;border:1px solid #bbf7d0;}
</style>
</head>
<body>
<c:set var="currentPage" value="profile"/>
<%@ include file="navbar.jsp" %>
<div class="main-content">
  <div class="topbar">
    <div class="topbar-title">My Profile</div>
    <div class="topbar-right"><span style="font-size:14px;color:#6b7c73;">${user.fullName}</span></div>
  </div>
  <div class="page-content">
    <div class="profile-header">
      <div class="ph-avatar">${user.fullName.substring(0,1).toUpperCase()}</div>
      <div>
        <div class="ph-name">${user.fullName}</div>
        <div class="ph-email"><i class="fas fa-envelope" style="margin-right:6px;"></i>${user.email}</div>
        <div class="ph-badges">
          <span class="ph-badge green"><i class="fas fa-heartbeat" style="margin-right:4px;"></i>${user.healthCondition}</span>
          <span class="ph-badge"><i class="fas fa-utensils" style="margin-right:4px;"></i>${user.foodPreference}</span>
          <span class="ph-badge"><i class="fas fa-briefcase" style="margin-right:4px;"></i>${user.profession}</span>
          <span class="ph-badge"><i class="fas fa-venus-mars" style="margin-right:4px;"></i>${user.gender}, ${user.age} yrs</span>
        </div>
      </div>
    </div>
    <div class="content-grid">
      <div>
        <div class="card" style="margin-bottom:20px;">
          <div class="card-title"><i class="fas fa-chart-line" style="color:#1a7a4a;"></i>Health Stats</div>
          <div class="info-row"><span class="ir-label">Height</span><span class="ir-value">${user.height} cm</span></div>
          <div class="info-row"><span class="ir-label">Weight</span><span class="ir-value">${user.weight} kg</span></div>
          <div class="info-row"><span class="ir-label">BMI Score</span><span class="ir-value">${user.bmi}</span></div>
          <div class="info-row"><span class="ir-label">BMI Category</span><span class="ir-value">${user.bmiCategory}</span></div>
          <div class="info-row"><span class="ir-label">Health Condition</span><span class="ir-value">${user.healthCondition}</span></div>
          <div class="info-row"><span class="ir-label">Food Preference</span><span class="ir-value">${user.foodPreference}</span></div>
          <div class="bmi-meter">
            <div class="bm-header">
              <div><div style="font-size:11px;color:#9ab5a5;text-transform:uppercase;letter-spacing:1px;margin-bottom:4px;">Your BMI</div><div class="bm-val">${user.bmi}</div></div>
              <span class="bm-cat ${user.bmiCategory}">${user.bmiCategory}</span>
            </div>
            <div class="bmi-track">
              <div class="bmi-fill" style="width:100%;"></div>
              <div class="bmi-dot" style="left:${(user.bmi / 40) * 100 > 96 ? 96 : (user.bmi / 40) * 100}%;"></div>
            </div>
            <div class="bmi-scale-labels"><span>&lt;18.5 Under</span><span>18.5-25 Normal</span><span>25-30 Over</span><span>30+ Obese</span></div>
          </div>
        </div>
      </div>
      <div class="card">
        <div class="card-title"><i class="fas fa-edit" style="color:#1a7a4a;"></i>Update Profile</div>
        <c:if test="${not empty success}"><div class="alert alert-success"><i class="fas fa-check-circle"></i>${success}</div></c:if>
        <form method="post" action="${pageContext.request.contextPath}/profile/update">
          <div class="form-grid-2">
            <div class="form-group" style="grid-column:1/-1"><label>Full Name</label><div class="input-wrap"><i class="fas fa-user"></i><input type="text" name="fullName" class="form-control" value="${user.fullName}" required></div></div>
            <div class="form-group"><label>Age</label><div class="input-wrap"><i class="fas fa-calendar"></i><input type="number" name="age" class="form-control" value="${user.age}"></div></div>
            <div class="form-group"><label>Gender</label><select name="gender" class="form-control"><option value="Male" ${user.gender=='Male'?'selected':''}>Male</option><option value="Female" ${user.gender=='Female'?'selected':''}>Female</option><option value="Other" ${user.gender=='Other'?'selected':''}>Other</option></select></div>
            <div class="form-group"><label>Height (cm)</label><div class="input-wrap"><i class="fas fa-ruler-vertical"></i><input type="number" name="height" class="form-control" value="${user.height}" step="0.1" oninput="liveCalcBMI()"></div></div>
            <div class="form-group"><label>Weight (kg)</label><div class="input-wrap"><i class="fas fa-weight-hanging"></i><input type="number" name="weight" class="form-control" value="${user.weight}" step="0.1" oninput="liveCalcBMI()"></div></div>
            <div class="form-group" style="grid-column:1/-1"><label>Profession</label><div class="input-wrap"><i class="fas fa-briefcase"></i><input type="text" name="profession" class="form-control" value="${user.profession}"></div></div>
            <div class="form-group"><label>Food Preference</label><select name="foodPreference" class="form-control"><option value="Veg" ${user.foodPreference=='Veg'?'selected':''}>🥦 Vegetarian</option><option value="Non-Veg" ${user.foodPreference=='Non-Veg'?'selected':''}>🍗 Non-Vegetarian</option></select></div>
            <div class="form-group"><label>Health Condition</label><select name="healthCondition" class="form-control"><option value="None" ${user.healthCondition=='None'?'selected':''}>None</option><option value="Diabetes" ${user.healthCondition=='Diabetes'?'selected':''}>Diabetes</option><option value="Hypertension" ${user.healthCondition=='Hypertension'?'selected':''}>Hypertension</option><option value="Obesity" ${user.healthCondition=='Obesity'?'selected':''}>Obesity</option><option value="Thyroid" ${user.healthCondition=='Thyroid'?'selected':''}>Thyroid</option></select></div>
          </div>
          <div style="margin-top:8px;"><button type="submit" class="btn-save"><i class="fas fa-save"></i> Save Changes</button></div>
        </form>
      </div>
    </div>
  </div>
</div>
<script>
function liveCalcBMI(){
  const inputs = document.querySelectorAll('input[name="height"], input[name="weight"]');
  const h = parseFloat(inputs[0].value), w = parseFloat(inputs[1].value);
  if(h > 0 && w > 0){
    const bmi = Math.round((w/((h/100)*(h/100)))*100)/100;
    console.log('Live BMI:', bmi);
  }
}
</script>
</body>
</html>
