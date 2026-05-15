<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<link rel="icon" href="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 64 64'><rect width='64' height='64' rx='14' fill='%231a3a7a'/><text y='46' x='8' font-size='42'>🛡️</text></svg>"><meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Admin Portal | HealthCare+</title>
<link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@600;700&family=DM+Sans:wght@300;400;500;600;700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<style>
*{margin:0;padding:0;box-sizing:border-box;}
body{font-family:'DM Sans',sans-serif;min-height:100vh;display:flex;background:#f0f4fa;}
.left-panel{width:50%;background:linear-gradient(145deg,#0a0e1a 0%,#0d1733 40%,#111d42 80%,#0a1628 100%);position:relative;display:flex;flex-direction:column;justify-content:center;align-items:center;padding:60px;overflow:hidden;}
.left-panel::before{content:'';position:absolute;top:-120px;right:-120px;width:360px;height:360px;background:rgba(99,102,241,0.07);border-radius:50%;}
.left-panel::after{content:'';position:absolute;bottom:-80px;left:-80px;width:280px;height:280px;background:rgba(59,130,246,0.05);border-radius:50%;}
.left-grid-bg{position:absolute;inset:0;background-image:linear-gradient(rgba(99,102,241,0.04) 1px,transparent 1px),linear-gradient(90deg,rgba(99,102,241,0.04) 1px,transparent 1px);background-size:40px 40px;}
.brand{position:relative;z-index:2;text-align:center;margin-bottom:48px;}
.shield-icon{width:88px;height:88px;background:linear-gradient(135deg,#1e3a8a,#3b82f6);border-radius:24px;display:flex;align-items:center;justify-content:center;margin:0 auto 24px;font-size:38px;box-shadow:0 20px 48px rgba(59,130,246,0.3);border:1px solid rgba(59,130,246,0.3);}
.brand h1{font-family:'Playfair Display',serif;color:#fff;font-size:32px;margin-bottom:12px;}
.brand h1 span{color:#60a5fa;}
.brand p{color:rgba(255,255,255,0.45);font-size:14px;line-height:1.7;max-width:320px;}
.admin-features{position:relative;z-index:2;width:100%;}
.af-item{display:flex;align-items:center;gap:14px;padding:14px 18px;background:rgba(255,255,255,0.04);border-radius:12px;margin-bottom:10px;border:1px solid rgba(255,255,255,0.07);}
.af-icon{width:36px;height:36px;border-radius:10px;display:flex;align-items:center;justify-content:center;font-size:16px;flex-shrink:0;}
.af-icon.blue{background:rgba(59,130,246,0.15);color:#60a5fa;}
.af-icon.purple{background:rgba(139,92,246,0.15);color:#a78bfa;}
.af-icon.green{background:rgba(52,211,153,0.12);color:#6ee7b7;}
.af-icon.orange{background:rgba(251,146,60,0.12);color:#fb923c;}
.af-item span{color:rgba(255,255,255,0.6);font-size:13px;}
.right-panel{width:50%;display:flex;align-items:center;justify-content:center;padding:60px 50px;background:#fff;}
.form-box{width:100%;max-width:380px;}
.role-badge{display:inline-flex;align-items:center;gap:8px;background:#eff6ff;border:1px solid #bfdbfe;border-radius:20px;padding:5px 14px;margin-bottom:20px;}
.role-badge i{color:#2563eb;font-size:12px;}
.role-badge span{font-size:12px;font-weight:700;color:#1d4ed8;letter-spacing:0.5px;}
.form-box h2{font-family:'Playfair Display',serif;font-size:28px;color:#0f172a;margin-bottom:8px;}
.form-box p{color:#64748b;font-size:14px;margin-bottom:32px;}
.alert{padding:12px 16px;border-radius:10px;margin-bottom:20px;font-size:13px;display:flex;align-items:center;gap:8px;background:#fef2f2;color:#b91c1c;border:1px solid #fecaca;}
.form-group{margin-bottom:20px;}
.form-group label{display:block;font-size:13px;font-weight:600;color:#374151;margin-bottom:8px;}
.input-wrap{position:relative;}
.input-wrap i{position:absolute;left:14px;top:50%;transform:translateY(-50%);color:#94a3b8;font-size:14px;}
.form-control{width:100%;padding:13px 14px 13px 42px;border:1.5px solid #e2e8f0;border-radius:10px;font-family:'DM Sans',sans-serif;font-size:14px;color:#0f172a;background:#f8fafc;transition:all 0.2s;outline:none;}
.form-control:focus{border-color:#3b82f6;background:#fff;box-shadow:0 0 0 3px rgba(59,130,246,0.1);}
.form-control::placeholder{color:#cbd5e1;}
.btn-admin{width:100%;padding:14px;background:linear-gradient(135deg,#1e40af,#3b82f6);color:#fff;border:none;border-radius:10px;font-family:'DM Sans',sans-serif;font-size:15px;font-weight:700;cursor:pointer;transition:all 0.3s;letter-spacing:0.3px;display:flex;align-items:center;justify-content:center;gap:8px;margin-top:6px;}
.btn-admin:hover{transform:translateY(-1px);box-shadow:0 6px 20px rgba(59,130,246,0.4);}
.divider{text-align:center;color:#94a3b8;font-size:13px;margin:24px 0;position:relative;}
.divider::before,.divider::after{content:'';position:absolute;top:50%;width:40%;height:1px;background:#e2e8f0;}
.divider::before{left:0;}.divider::after{right:0;}
.user-link{text-align:center;font-size:14px;color:#64748b;}
.user-link a{color:#2563eb;font-weight:600;text-decoration:none;}
.user-link a:hover{text-decoration:underline;}
.security-note{display:flex;align-items:center;gap:8px;background:#f0f9ff;border:1px solid #bae6fd;border-radius:10px;padding:12px 14px;margin-top:20px;}
.security-note i{color:#0284c7;font-size:13px;flex-shrink:0;}
.security-note span{font-size:12px;color:#0369a1;}
@media(max-width:768px){body{flex-direction:column;}.left-panel,.right-panel{width:100%;padding:40px 28px;}}
</style>
</head>
<body>
<div class="left-panel">
  <div class="left-grid-bg"></div>
  <div class="brand">
    <div class="shield-icon">🛡️</div>
    <h1>Health<span>Care+</span></h1>
    <p>Restricted access area. Authorised administrators only. All activity is logged and monitored.</p>
  </div>
  <div class="admin-features">
    <div class="af-item"><div class="af-icon blue"><i class="fas fa-users"></i></div><span>Manage all registered user accounts</span></div>
    <div class="af-item"><div class="af-icon green"><i class="fas fa-utensils"></i></div><span>Add, edit, and remove food items</span></div>
    <div class="af-item"><div class="af-icon purple"><i class="fas fa-user-md"></i></div><span>Manage doctor listings and specializations</span></div>
    <div class="af-item"><div class="af-icon orange"><i class="fas fa-store"></i></div><span>Control restaurant recommendations</span></div>
  </div>
</div>
<div class="right-panel">
  <div class="form-box">
    <div class="role-badge"><i class="fas fa-shield-halved"></i><span>ADMIN PORTAL</span></div>
    <h2>Administrator Sign In</h2>
    <p>Enter your admin credentials to access the management dashboard</p>
    <c:if test="${not empty error}"><div class="alert"><i class="fas fa-circle-exclamation"></i>${error}</div></c:if>
    <form method="post" action="${pageContext.request.contextPath}/admin/login">
      <div class="form-group">
        <label>Username</label>
        <div class="input-wrap"><i class="fas fa-user-shield"></i><input type="text" name="username" class="form-control" placeholder="Admin username" required autofocus></div>
      </div>
      <div class="form-group">
        <label>Password</label>
        <div class="input-wrap"><i class="fas fa-lock"></i><input type="password" name="password" class="form-control" placeholder="Admin password" required></div>
      </div>
      <button type="submit" class="btn-admin"><i class="fas fa-arrow-right-to-bracket"></i> Sign In to Admin Panel</button>
    </form>
    <div style="text-align:right;margin-top:12px;">
      <a href="${pageContext.request.contextPath}/admin/forgot-password" style="font-size:13px;color:#2563eb;text-decoration:none;font-weight:500;">Forgot password?</a>
    </div>
    <div class="security-note"><i class="fas fa-lock"></i><span>This portal is secured with BCrypt encryption and session management.</span></div>
    <div class="divider">or</div>
    <div class="user-link">Are you a user? <a href="${pageContext.request.contextPath}/login">Go to User Login</a></div>
  </div>
</div>
</body>
</html>
