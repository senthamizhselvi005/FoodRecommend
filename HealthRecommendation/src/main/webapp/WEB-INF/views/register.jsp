<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<link rel="icon" href="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 64 64'><rect width='64' height='64' rx='14' fill='%231a7a4a'/><text y='46' x='8' font-size='42'>🩺</text></svg>"><meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Register | HealthCare+</title>
<link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@600;700&family=DM+Sans:wght@300;400;500;600&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<style>
*{margin:0;padding:0;box-sizing:border-box;}
:root{--green:#1a7a4a;--green-light:#2ecc71;--green-pale:#e8f8f0;--dark:#0d1f17;--text:#1e3a2a;--gray:#6b7c73;}
body{font-family:'DM Sans',sans-serif;min-height:100vh;background:#f0f7f3;display:flex;align-items:center;justify-content:center;padding:20px;}
.container{width:100%;max-width:780px;background:#fff;border-radius:24px;overflow:hidden;box-shadow:0 20px 60px rgba(26,122,74,0.1);}
.top-bar{background:linear-gradient(135deg,#0d3d24,#1a7a4a);padding:28px 40px;display:flex;align-items:center;justify-content:space-between;}
.top-bar .brand{display:flex;align-items:center;gap:10px;}
.top-bar .brand .icon{width:38px;height:38px;background:rgba(46,204,113,0.2);border-radius:10px;display:flex;align-items:center;justify-content:center;font-size:18px;}
.top-bar .brand h1{font-family:'Playfair Display',serif;color:#fff;font-size:20px;}
.top-bar .brand h1 span{color:#2ecc71;}
.top-bar .login-link{color:rgba(255,255,255,0.7);font-size:13px;text-decoration:none;}
.top-bar .login-link strong{color:#2ecc71;}
.form-area{padding:36px 40px;}
.form-area h2{font-family:'Playfair Display',serif;font-size:26px;color:var(--dark);margin-bottom:6px;}
.form-area p{color:var(--gray);font-size:13px;margin-bottom:28px;}
.alert{padding:12px 16px;border-radius:10px;margin-bottom:20px;font-size:13px;display:flex;align-items:center;gap:8px;}
.alert-error{background:#fef2f2;color:#c0392b;border:1px solid #fecaca;}
.section-title{font-size:11px;font-weight:700;color:var(--green);text-transform:uppercase;letter-spacing:1.5px;padding:14px 0 8px;border-top:1px solid #f0f6f2;margin-top:10px;}
.section-title:first-of-type{border-top:none;margin-top:0;padding-top:0;}
.form-grid{display:grid;grid-template-columns:1fr 1fr;gap:14px;}
.form-group label{display:block;font-size:11px;font-weight:700;color:var(--gray);text-transform:uppercase;letter-spacing:1.2px;margin-bottom:7px;}
.input-wrap{position:relative;}
.input-wrap i{position:absolute;left:13px;top:50%;transform:translateY(-50%);color:#9ab5a5;font-size:13px;}
.form-control{width:100%;padding:11px 13px 11px 38px;border:1.5px solid #d1e8dc;border-radius:10px;font-family:'DM Sans',sans-serif;font-size:13px;color:var(--text);background:#fafffe;outline:none;transition:all 0.2s;}
.form-control:focus{border-color:var(--green-light);box-shadow:0 0 0 3px rgba(46,204,113,0.08);}
select.form-control{padding-left:13px;}
.bmi-preview{background:var(--green-pale);border:1px solid #c0e8d0;border-radius:12px;padding:14px 18px;margin-top:12px;display:flex;align-items:center;justify-content:space-between;}
.bmi-preview .lbl{font-size:12px;color:var(--gray);}
.bmi-preview .val{font-family:'Playfair Display',serif;font-size:22px;font-weight:700;color:var(--green);}
.bmi-preview .cat{font-size:11px;font-weight:700;color:var(--green);margin-top:2px;}
.btn-submit{width:100%;padding:14px;background:linear-gradient(135deg,#1a7a4a,#2ecc71);color:#fff;border:none;border-radius:12px;font-family:'DM Sans',sans-serif;font-size:15px;font-weight:700;cursor:pointer;margin-top:22px;transition:all 0.3s;}
.btn-submit:hover{transform:translateY(-2px);box-shadow:0 8px 24px rgba(46,204,113,0.35);}
.full-span{grid-column:1/-1;}
</style>
</head>
<body>
<div class="container">
  <div class="top-bar">
    <div class="brand"><div class="icon">🩺</div><h1>Health<span>Care+</span></h1></div>
    <a href="login" class="login-link">Already registered? <strong>Sign In</strong></a>
  </div>
  <div class="form-area">
    <h2>Create Your Health Profile 🌱</h2>
    <p>Fill in your details and we'll personalise everything for your health needs</p>
    <c:if test="${not empty error}"><div class="alert alert-error"><i class="fas fa-circle-exclamation"></i>${error}</div></c:if>
    <form method="post" action="register">
      <div class="section-title"><i class="fas fa-user" style="margin-right:6px;"></i>Personal Information</div>
      <div class="form-grid">
        <div class="form-group full-span"><label>Full Name</label><div class="input-wrap"><i class="fas fa-user"></i><input type="text" name="fullName" class="form-control" placeholder="Your full name" required></div></div>
        <div class="form-group"><label>Email Address</label><div class="input-wrap"><i class="fas fa-envelope"></i><input type="email" name="email" class="form-control" placeholder="you@email.com" required></div></div>
        <div class="form-group"><label>Password</label><div class="input-wrap"><i class="fas fa-lock"></i><input type="password" name="password" class="form-control" placeholder="Min 6 characters" required></div></div>
        <div class="form-group"><label>Age</label><div class="input-wrap"><i class="fas fa-calendar"></i><input type="number" name="age" class="form-control" placeholder="25" min="5" max="100"></div></div>
        <div class="form-group"><label>Gender</label><select name="gender" class="form-control"><option value="">Select Gender</option><option value="Male">Male</option><option value="Female">Female</option><option value="Other">Other</option></select></div>
        <div class="form-group"><label>Profession</label><div class="input-wrap"><i class="fas fa-briefcase"></i><input type="text" name="profession" class="form-control" placeholder="Software Engineer, Teacher..."></div></div>
        <div class="form-group"><label>Food Preference</label><select name="foodPreference" class="form-control"><option value="">Select Preference</option><option value="Veg">🥦 Vegetarian</option><option value="Non-Veg">🍗 Non-Vegetarian</option></select></div>
      </div>

      <div class="section-title"><i class="fas fa-weight" style="margin-right:6px;"></i>Body Measurements (for BMI Calculation)</div>
      <div class="form-grid">
        <div class="form-group"><label>Height (cm)</label><div class="input-wrap"><i class="fas fa-ruler-vertical"></i><input type="number" name="height" id="heightInput" class="form-control" placeholder="170" step="0.1" oninput="calcBMI()"></div></div>
        <div class="form-group"><label>Weight (kg)</label><div class="input-wrap"><i class="fas fa-weight-hanging"></i><input type="number" name="weight" id="weightInput" class="form-control" placeholder="70" step="0.1" oninput="calcBMI()"></div></div>
      </div>
      <div class="bmi-preview" id="bmiPreview" style="display:none;">
        <div><div class="lbl">Calculated BMI</div><div class="val" id="bmiVal">—</div></div>
        <div style="text-align:right;"><div class="lbl">Category</div><div class="cat" id="bmiCat">—</div></div>
      </div>

      <div class="section-title"><i class="fas fa-stethoscope" style="margin-right:6px;"></i>Health Condition</div>
      <div class="form-grid">
        <div class="form-group full-span"><label>Health Condition (select if applicable)</label>
          <select name="healthCondition" class="form-control">
            <option value="None">No specific condition</option>
            <option value="Diabetes">🩸 Diabetes</option>
            <option value="Hypertension">❤️ Hypertension (High BP)</option>
            <option value="Obesity">⚖️ Obesity</option>
            <option value="Thyroid">🦋 Thyroid Disorder</option>
          </select>
        </div>
      </div>
      <button type="submit" class="btn-submit"><i class="fas fa-rocket"></i> Create My Health Profile</button>
    </form>
  </div>
</div>
<script>
function calcBMI(){
  const h=parseFloat(document.getElementById('heightInput').value);
  const w=parseFloat(document.getElementById('weightInput').value);
  if(h>0&&w>0){
    const bmi=Math.round((w/((h/100)*(h/100)))*100)/100;
    let cat='Normal';
    if(bmi<18.5)cat='Underweight';
    else if(bmi<25)cat='Normal';
    else if(bmi<30)cat='Overweight';
    else cat='Obese';
    document.getElementById('bmiVal').textContent=bmi;
    document.getElementById('bmiCat').textContent=cat;
    document.getElementById('bmiPreview').style.display='flex';
  }
}
</script>
</body>
</html>
