<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<link rel="icon" href="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 64 64'><rect width='64' height='64' rx='14' fill='%231a7a4a'/><text y='46' x='8' font-size='42'>🩺</text></svg>"><meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Login | HealthCare+</title>
<link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@600;700&family=DM+Sans:wght@300;400;500;600&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<style>
*{margin:0;padding:0;box-sizing:border-box;}
:root{--green:#1a7a4a;--green-light:#2ecc71;--green-pale:#e8f8f0;--dark:#0d1f17;--text:#1e3a2a;--gray:#6b7c73;--white:#fff;}
body{font-family:'DM Sans',sans-serif;min-height:100vh;display:flex;background:#f0f7f3;}
.left-panel{width:55%;background:linear-gradient(135deg,#0d3d24 0%,#1a7a4a 50%,#0f5a35 100%);position:relative;display:flex;flex-direction:column;justify-content:center;align-items:center;padding:60px;overflow:hidden;}
.left-panel::before{content:'';position:absolute;top:-100px;right:-100px;width:400px;height:400px;background:rgba(46,204,113,0.1);border-radius:50%;}
.left-panel::after{content:'';position:absolute;bottom:-80px;left:-80px;width:300px;height:300px;background:rgba(46,204,113,0.08);border-radius:50%;}
.brand{position:relative;z-index:2;text-align:center;}
.brand-icon{width:80px;height:80px;background:rgba(46,204,113,0.2);border:2px solid rgba(46,204,113,0.4);border-radius:20px;display:flex;align-items:center;justify-content:center;margin:0 auto 24px;font-size:36px;}
.brand h1{font-family:'Playfair Display',serif;color:#fff;font-size:38px;line-height:1.2;margin-bottom:16px;}
.brand h1 span{color:#2ecc71;}
.brand p{color:rgba(255,255,255,0.7);font-size:15px;line-height:1.7;max-width:380px;}
.features{position:relative;z-index:2;margin-top:48px;width:100%;}
.feature-item{display:flex;align-items:center;gap:14px;padding:14px 20px;background:rgba(255,255,255,0.07);border-radius:12px;margin-bottom:12px;border:1px solid rgba(255,255,255,0.1);}
.feature-item i{color:#2ecc71;font-size:18px;width:24px;}
.feature-item span{color:rgba(255,255,255,0.85);font-size:14px;}
.right-panel{width:45%;display:flex;align-items:center;justify-content:center;padding:60px 50px;background:#fff;}
.form-container{width:100%;max-width:380px;}
.form-header{margin-bottom:36px;}
.form-header h2{font-family:'Playfair Display',serif;font-size:30px;color:var(--dark);margin-bottom:8px;}
.form-header p{color:var(--gray);font-size:14px;}
.alert{padding:12px 16px;border-radius:10px;margin-bottom:20px;font-size:13px;display:flex;align-items:center;gap:8px;}
.alert-error{background:#fef2f2;color:#c0392b;border:1px solid #fecaca;}
.alert-success{background:#f0fdf4;color:#1a7a4a;border:1px solid #bbf7d0;}
.form-group{margin-bottom:20px;}
.form-group label{display:block;font-size:13px;font-weight:600;color:var(--text);margin-bottom:8px;letter-spacing:0.3px;}
.input-wrapper{position:relative;}
.input-wrapper i{position:absolute;left:14px;top:50%;transform:translateY(-50%);color:var(--gray);font-size:15px;}
.form-control{width:100%;padding:13px 14px 13px 42px;border:1.5px solid #d1e8dc;border-radius:10px;font-family:'DM Sans',sans-serif;font-size:14px;color:var(--text);background:#fafffe;transition:all 0.2s;outline:none;}
.form-control:focus{border-color:var(--green-light);background:#fff;box-shadow:0 0 0 3px rgba(46,204,113,0.1);}
.form-footer{display:flex;justify-content:flex-end;margin-bottom:24px;}
.form-footer a{font-size:13px;color:var(--green);text-decoration:none;font-weight:500;}
.btn-primary{width:100%;padding:14px;background:linear-gradient(135deg,#1a7a4a,#2ecc71);color:#fff;border:none;border-radius:10px;font-family:'DM Sans',sans-serif;font-size:15px;font-weight:600;cursor:pointer;transition:all 0.3s;letter-spacing:0.3px;}
.btn-primary:hover{transform:translateY(-1px);box-shadow:0 6px 20px rgba(46,204,113,0.4);}
.divider{text-align:center;color:var(--gray);font-size:13px;margin:24px 0;position:relative;}
.divider::before,.divider::after{content:'';position:absolute;top:50%;width:40%;height:1px;background:#e5ede9;}
.divider::before{left:0;} .divider::after{right:0;}
.register-link{text-align:center;font-size:14px;color:var(--gray);}
.register-link a{color:var(--green);font-weight:600;text-decoration:none;}
@media(max-width:768px){body{flex-direction:column;}.left-panel{width:100%;padding:40px 30px;min-height:auto;}.right-panel{width:100%;padding:40px 30px;}}
</style>
</head>
<body>
<div class="left-panel">
  <div class="brand">
    <div class="brand-icon"><i class="fas fa-heartbeat" style="color:#2ecc71;"></i></div>
    <h1>Health<span>Care+</span></h1>
    <p>Your personalized health companion — food recommendations, doctor suggestions, and lifestyle guidance tailored just for you.</p>
  </div>
  <div class="features">
    <div class="feature-item"><i class="fas fa-utensils"></i><span>Personalized food plans based on your health</span></div>
    <div class="feature-item"><i class="fas fa-user-md"></i><span>Expert doctor recommendations</span></div>
    <div class="feature-item"><i class="fas fa-map-marker-alt"></i><span>Healthy restaurant suggestions near you</span></div>
    <div class="feature-item"><i class="fas fa-robot"></i><span>AI-powered health chatbot available 24/7</span></div>
  </div>
</div>
<div class="right-panel">
  <div class="form-container">
    <div class="form-header">
      <div style="display:inline-flex;align-items:center;gap:8px;background:#e8f8f0;border:1px solid #c0e8d0;border-radius:20px;padding:5px 14px;margin-bottom:16px;">
        <i class="fas fa-user-circle" style="color:#1a7a4a;font-size:12px;"></i>
        <span style="font-size:12px;font-weight:700;color:#1a7a4a;letter-spacing:0.5px;">USER PORTAL</span>
      </div>
      <h2>Welcome back 👋</h2>
      <p>Sign in to access your personalized health dashboard</p>
    </div>
    <c:if test="${not empty error}"><div class="alert alert-error"><i class="fas fa-circle-exclamation"></i>${error}</div></c:if>
    <c:if test="${not empty success}"><div class="alert alert-success"><i class="fas fa-circle-check"></i>${success}</div></c:if>
    <form method="post" action="login">
      <div class="form-group">
        <label>Email Address</label>
        <div class="input-wrapper"><i class="fas fa-envelope"></i><input type="email" name="email" class="form-control" placeholder="you@example.com" required></div>
      </div>
      <div class="form-group">
        <label>Password</label>
        <div class="input-wrapper"><i class="fas fa-lock"></i><input type="password" name="password" class="form-control" placeholder="Enter your password" required></div>
      </div>
      <div class="form-footer"><a href="forgot-password">Forgot password?</a></div>
      <button type="submit" class="btn-primary">Sign In <i class="fas fa-arrow-right"></i></button>
    </form>
    <div class="divider">or</div>
    <div class="register-link">Don't have an account? <a href="register">Create one free</a></div>
    <div style="margin-top:20px;text-align:center;padding-top:16px;border-top:1px solid #e5ede9;">
      <a href="${pageContext.request.contextPath}/admin/login" style="font-size:12px;color:#94a3b8;text-decoration:none;display:inline-flex;align-items:center;gap:6px;transition:color 0.2s;" onmouseover="this.style.color='#1a7a4a'" onmouseout="this.style.color='#94a3b8'">
        <i class="fas fa-shield-halved"></i> Admin Portal
      </a>
    </div>
  </div>
</div>
</body>
</html>
