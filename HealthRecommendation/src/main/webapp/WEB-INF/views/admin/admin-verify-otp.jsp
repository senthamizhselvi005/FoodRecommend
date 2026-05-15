<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html><html lang="en"><head>
<meta charset="UTF-8">
<link rel="icon" href="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 64 64'><rect width='64' height='64' rx='14' fill='%231a3a7a'/><text y='46' x='8' font-size='42'>🛡️</text></svg>"><meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Admin Verify OTP | HealthCare+</title>
<link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@600;700&family=DM+Sans:wght@300;400;500;600&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<style>
*{margin:0;padding:0;box-sizing:border-box;}
body{font-family:'DM Sans',sans-serif;min-height:100vh;background:linear-gradient(135deg,#0a0e1a,#0d1733,#111d42);display:flex;align-items:center;justify-content:center;padding:20px;position:relative;overflow:hidden;}
body::before{content:'';position:absolute;top:-150px;right:-150px;width:400px;height:400px;background:rgba(59,130,246,0.06);border-radius:50%;}
.card{background:#fff;border-radius:24px;padding:44px;width:100%;max-width:420px;box-shadow:0 24px 60px rgba(0,0,0,0.35);position:relative;z-index:2;animation:slideUp 0.4s ease;}
@keyframes slideUp{from{opacity:0;transform:translateY(20px);}to{opacity:1;transform:translateY(0);}}
.card-icon{width:72px;height:72px;background:linear-gradient(135deg,#1e3a8a,#3b82f6);border-radius:20px;display:flex;align-items:center;justify-content:center;font-size:30px;margin:0 auto 24px;box-shadow:0 10px 28px rgba(59,130,246,0.35);}
.role-badge{display:inline-flex;align-items:center;gap:6px;background:#eff6ff;border:1px solid #bfdbfe;border-radius:20px;padding:4px 12px;margin-bottom:16px;}
.role-badge span{font-size:11px;font-weight:700;color:#1d4ed8;letter-spacing:0.5px;}
h2{font-family:'Playfair Display',serif;font-size:24px;color:#0f172a;text-align:center;margin-bottom:8px;}
p{color:#64748b;font-size:13px;text-align:center;margin-bottom:28px;line-height:1.6;}
.alert{padding:12px 16px;border-radius:10px;margin-bottom:20px;font-size:13px;display:flex;align-items:center;gap:8px;background:#fef2f2;color:#b91c1c;border:1px solid #fecaca;}
.otp-boxes{display:flex;gap:10px;justify-content:center;margin-bottom:24px;}
.otp-box{width:52px;height:56px;border:2px solid #e2e8f0;border-radius:12px;font-size:22px;font-weight:700;text-align:center;color:#0f172a;background:#f8fafc;outline:none;transition:all 0.2s;}
.otp-box:focus{border-color:#3b82f6;box-shadow:0 0 0 3px rgba(59,130,246,0.12);background:#fff;}
input[name="otp"]{display:none;}
.btn{width:100%;padding:14px;background:linear-gradient(135deg,#1e40af,#3b82f6);color:#fff;border:none;border-radius:10px;font-family:'DM Sans',sans-serif;font-size:14px;font-weight:700;cursor:pointer;transition:all 0.2s;display:flex;align-items:center;justify-content:center;gap:8px;}
.btn:hover{transform:translateY(-1px);box-shadow:0 6px 18px rgba(59,130,246,0.4);}
.timer{text-align:center;color:#94a3b8;font-size:13px;margin-top:14px;}
.timer span{color:#2563eb;font-weight:700;}
.back{display:flex;align-items:center;justify-content:center;gap:6px;margin-top:16px;color:#64748b;font-size:13px;text-decoration:none;}
.back:hover{color:#2563eb;}
</style>
</head>
<body>
<div class="card">
  <div style="text-align:center;">
    <div class="card-icon">🔐</div>
    <div class="role-badge"><i class="fas fa-shield-halved" style="color:#2563eb;font-size:11px;"></i><span>ADMIN PORTAL</span></div>
  </div>
  <h2>Enter OTP</h2>
  <p>A 6-digit verification code has been sent to your admin email address.</p>
  <c:if test="${not empty error}"><div class="alert"><i class="fas fa-exclamation-circle"></i>${error}</div></c:if>
  <form method="post" action="${pageContext.request.contextPath}/admin/verify-otp" id="otpForm">
    <div class="otp-boxes">
      <input type="text" class="otp-box" maxlength="1" pattern="[0-9]">
      <input type="text" class="otp-box" maxlength="1" pattern="[0-9]">
      <input type="text" class="otp-box" maxlength="1" pattern="[0-9]">
      <input type="text" class="otp-box" maxlength="1" pattern="[0-9]">
      <input type="text" class="otp-box" maxlength="1" pattern="[0-9]">
      <input type="text" class="otp-box" maxlength="1" pattern="[0-9]">
    </div>
    <input type="hidden" name="otp" id="otpHidden">
    <button type="submit" class="btn"><i class="fas fa-check-circle"></i> Verify OTP</button>
  </form>
  <div class="timer">OTP expires in <span id="timer">05:00</span></div>
  <a href="${pageContext.request.contextPath}/admin/forgot-password" class="back"><i class="fas fa-arrow-left"></i> Back</a>
</div>
<script>
const boxes = document.querySelectorAll('.otp-box');
boxes.forEach((box, i) => {
  box.addEventListener('input', function() {
    if (this.value.length === 1 && i < 5) boxes[i+1].focus();
    document.getElementById('otpHidden').value = [...boxes].map(b => b.value).join('');
  });
  box.addEventListener('keydown', function(e) {
    if (e.key === 'Backspace' && !this.value && i > 0) boxes[i-1].focus();
  });
});
let secs = 300;
const interval = setInterval(function() {
  secs--;
  if (secs <= 0) { clearInterval(interval); document.getElementById('timer').textContent = 'Expired'; return; }
  const m = Math.floor(secs/60), s = secs%60;
  document.getElementById('timer').textContent = (m<10?'0':'')+m+':'+(s<10?'0':'')+s;
}, 1000);
</script>
</body></html>
