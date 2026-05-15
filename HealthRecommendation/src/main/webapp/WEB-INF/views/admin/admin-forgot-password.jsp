<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html><html lang="en"><head>
<meta charset="UTF-8">
<link rel="icon" href="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 64 64'><rect width='64' height='64' rx='14' fill='%231a3a7a'/><text y='46' x='8' font-size='42'>🛡️</text></svg>"><meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Admin Forgot Password | HealthCare+</title>
<link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@600;700&family=DM+Sans:wght@300;400;500;600&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<style>
*{margin:0;padding:0;box-sizing:border-box;}
body{font-family:'DM Sans',sans-serif;min-height:100vh;background:linear-gradient(135deg,#0a0e1a,#0d1733,#111d42);display:flex;align-items:center;justify-content:center;padding:20px;position:relative;overflow:hidden;}
body::before{content:'';position:absolute;top:-150px;right:-150px;width:400px;height:400px;background:rgba(59,130,246,0.06);border-radius:50%;}
body::after{content:'';position:absolute;bottom:-100px;left:-100px;width:300px;height:300px;background:rgba(99,102,241,0.05);border-radius:50%;}
.card{background:#fff;border-radius:24px;padding:44px;width:100%;max-width:420px;box-shadow:0 24px 60px rgba(0,0,0,0.35);position:relative;z-index:2;animation:slideUp 0.4s ease;}
@keyframes slideUp{from{opacity:0;transform:translateY(20px);}to{opacity:1;transform:translateY(0);}}
.card-icon{width:72px;height:72px;background:linear-gradient(135deg,#1e3a8a,#3b82f6);border-radius:20px;display:flex;align-items:center;justify-content:center;font-size:30px;margin:0 auto 24px;box-shadow:0 10px 28px rgba(59,130,246,0.35);}
.role-badge{display:inline-flex;align-items:center;gap:6px;background:#eff6ff;border:1px solid #bfdbfe;border-radius:20px;padding:4px 12px;margin-bottom:16px;}
.role-badge span{font-size:11px;font-weight:700;color:#1d4ed8;letter-spacing:0.5px;}
h2{font-family:'Playfair Display',serif;font-size:24px;color:#0f172a;text-align:center;margin-bottom:8px;}
p{color:#64748b;font-size:13px;text-align:center;margin-bottom:28px;line-height:1.6;}
.alert{padding:12px 16px;border-radius:10px;margin-bottom:20px;font-size:13px;display:flex;align-items:center;gap:8px;}
.alert-error{background:#fef2f2;color:#b91c1c;border:1px solid #fecaca;}
.alert-success{background:#eff6ff;color:#1d4ed8;border:1px solid #bfdbfe;}
label{display:block;font-size:11px;font-weight:700;color:#475569;text-transform:uppercase;letter-spacing:1.2px;margin-bottom:7px;}
.input-wrap{position:relative;margin-bottom:20px;}
.input-wrap i{position:absolute;left:13px;top:50%;transform:translateY(-50%);color:#94a3b8;}
input{width:100%;padding:13px 13px 13px 40px;border:1.5px solid #e2e8f0;border-radius:10px;font-family:'DM Sans',sans-serif;font-size:14px;color:#0f172a;background:#f8fafc;outline:none;transition:all 0.2s;}
input:focus{border-color:#3b82f6;box-shadow:0 0 0 3px rgba(59,130,246,0.1);background:#fff;}
.btn{width:100%;padding:14px;background:linear-gradient(135deg,#1e40af,#3b82f6);color:#fff;border:none;border-radius:10px;font-family:'DM Sans',sans-serif;font-size:14px;font-weight:700;cursor:pointer;transition:all 0.2s;display:flex;align-items:center;justify-content:center;gap:8px;}
.btn:hover{transform:translateY(-1px);box-shadow:0 6px 18px rgba(59,130,246,0.4);}
.back{display:flex;align-items:center;justify-content:center;gap:6px;margin-top:20px;color:#64748b;font-size:13px;text-decoration:none;transition:color 0.2s;}
.back:hover{color:#2563eb;}
</style>
</head>
<body>
<div class="card">
  <div style="text-align:center;">
    <div class="card-icon">📧</div>
    <div class="role-badge"><i class="fas fa-shield-halved" style="color:#2563eb;font-size:11px;"></i><span>ADMIN PORTAL</span></div>
  </div>
  <h2>Forgot Password?</h2>
  <p>Enter your admin email address and we'll send a 6-digit OTP to reset your password.</p>
  <c:if test="${not empty error}"><div class="alert alert-error"><i class="fas fa-exclamation-circle"></i>${error}</div></c:if>
  <c:if test="${not empty success}"><div class="alert alert-success"><i class="fas fa-circle-check"></i>${success}</div></c:if>
  <form method="post" action="${pageContext.request.contextPath}/admin/forgot-password/send-otp">
    <label>Admin Email Address</label>
    <div class="input-wrap"><i class="fas fa-envelope"></i><input type="email" name="email" placeholder="admin@healthcare.com" required autofocus></div>
    <button type="submit" class="btn"><i class="fas fa-paper-plane"></i> Send OTP</button>
  </form>
  <a href="${pageContext.request.contextPath}/admin/login" class="back"><i class="fas fa-arrow-left"></i> Back to Admin Login</a>
</div>
</body></html>
