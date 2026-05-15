<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html><html lang="en"><head>
<meta charset="UTF-8">
<link rel="icon" href="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 64 64'><rect width='64' height='64' rx='14' fill='%231a7a4a'/><text y='46' x='8' font-size='42'>🩺</text></svg>"><meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Forgot Password | HealthCare+</title>
<link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@600;700&family=DM+Sans:wght@300;400;500;600&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<style>
*{margin:0;padding:0;box-sizing:border-box;}
body{font-family:'DM Sans',sans-serif;min-height:100vh;background:linear-gradient(135deg,#0d3d24,#1a7a4a);display:flex;align-items:center;justify-content:center;padding:20px;}
.card{background:#fff;border-radius:24px;padding:44px;width:100%;max-width:420px;box-shadow:0 24px 60px rgba(0,0,0,0.2);}
.card-icon{width:72px;height:72px;background:linear-gradient(135deg,#1a7a4a,#2ecc71);border-radius:20px;display:flex;align-items:center;justify-content:center;font-size:30px;margin:0 auto 24px;box-shadow:0 10px 28px rgba(46,204,113,0.3);}
h2{font-family:'Playfair Display',serif;font-size:26px;color:#0d1f17;text-align:center;margin-bottom:8px;}
p{color:#6b7c73;font-size:13px;text-align:center;margin-bottom:28px;line-height:1.6;}
.alert{padding:12px 16px;border-radius:10px;margin-bottom:20px;font-size:13px;display:flex;align-items:center;gap:8px;}
.alert-error{background:#fef2f2;color:#c0392b;border:1px solid #fecaca;}
.alert-success{background:#f0fdf4;color:#1a7a4a;border:1px solid #bbf7d0;}
label{display:block;font-size:11px;font-weight:700;color:#6b7c73;text-transform:uppercase;letter-spacing:1.2px;margin-bottom:7px;}
.input-wrap{position:relative;margin-bottom:20px;}
.input-wrap i{position:absolute;left:13px;top:50%;transform:translateY(-50%);color:#9ab5a5;}
input{width:100%;padding:13px 13px 13px 40px;border:1.5px solid #d1e8dc;border-radius:10px;font-family:'DM Sans',sans-serif;font-size:14px;color:#1e3a2a;background:#fafffe;outline:none;transition:all 0.2s;}
input:focus{border-color:#2ecc71;box-shadow:0 0 0 3px rgba(46,204,113,0.08);}
.btn{width:100%;padding:14px;background:linear-gradient(135deg,#1a7a4a,#2ecc71);color:#fff;border:none;border-radius:10px;font-family:'DM Sans',sans-serif;font-size:14px;font-weight:700;cursor:pointer;transition:all 0.2s;}
.btn:hover{transform:translateY(-1px);box-shadow:0 6px 18px rgba(46,204,113,0.3);}
.back{display:flex;align-items:center;justify-content:center;gap:6px;margin-top:20px;color:#6b7c73;font-size:13px;text-decoration:none;}
.back:hover{color:#1a7a4a;}
</style>
</head>
<body>
<div class="card">
  <div class="card-icon">📧</div>
  <h2>Forgot Password?</h2>
  <p>Enter your registered email address and we'll send you a 6-digit OTP to reset your password.</p>
  <c:if test="${not empty error}"><div class="alert alert-error"><i class="fas fa-exclamation-circle"></i>${error}</div></c:if>
  <c:if test="${not empty success}"><div class="alert alert-success"><i class="fas fa-check-circle"></i>${success}</div></c:if>
  <form method="post" action="${pageContext.request.contextPath}/forgot-password/send-otp">
    <label>Email Address</label>
    <div class="input-wrap"><i class="fas fa-envelope"></i><input type="email" name="email" placeholder="your@email.com" required autofocus></div>
    <button type="submit" class="btn"><i class="fas fa-paper-plane"></i> Send OTP</button>
  </form>
  <a href="${pageContext.request.contextPath}/login" class="back"><i class="fas fa-arrow-left"></i> Back to Login</a>
</div>
</body></html>
