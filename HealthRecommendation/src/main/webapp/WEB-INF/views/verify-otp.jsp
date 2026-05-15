<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html><html lang="en"><head>
<meta charset="UTF-8">
<link rel="icon" href="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 64 64'><rect width='64' height='64' rx='14' fill='%231a7a4a'/><text y='46' x='8' font-size='42'>🩺</text></svg>"><meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Verify OTP | HealthCare+</title>
<link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@600;700&family=DM+Sans:wght@300;400;500;600&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<style>
*{margin:0;padding:0;box-sizing:border-box;}
body{font-family:'DM Sans',sans-serif;min-height:100vh;background:linear-gradient(135deg,#0d3d24,#1a7a4a);display:flex;align-items:center;justify-content:center;padding:20px;}
.card{background:#fff;border-radius:24px;padding:44px;width:100%;max-width:420px;box-shadow:0 24px 60px rgba(0,0,0,0.2);}
.card-icon{width:72px;height:72px;background:linear-gradient(135deg,#1a7a4a,#2ecc71);border-radius:20px;display:flex;align-items:center;justify-content:center;font-size:30px;margin:0 auto 24px;}
h2{font-family:'Playfair Display',serif;font-size:26px;color:#0d1f17;text-align:center;margin-bottom:8px;}
p{color:#6b7c73;font-size:13px;text-align:center;margin-bottom:28px;}
.alert{padding:12px 16px;border-radius:10px;margin-bottom:20px;font-size:13px;display:flex;align-items:center;gap:8px;}
.alert-error{background:#fef2f2;color:#c0392b;border:1px solid #fecaca;}
.otp-boxes{display:flex;gap:10px;justify-content:center;margin-bottom:24px;}
.otp-box{width:52px;height:56px;border:2px solid #d1e8dc;border-radius:12px;font-size:22px;font-weight:700;text-align:center;color:#0d1f17;background:#fafffe;outline:none;transition:all 0.2s;}
.otp-box:focus{border-color:#2ecc71;box-shadow:0 0 0 3px rgba(46,204,113,0.1);}
input[name="otp"]{display:none;}
.btn{width:100%;padding:14px;background:linear-gradient(135deg,#1a7a4a,#2ecc71);color:#fff;border:none;border-radius:10px;font-family:'DM Sans',sans-serif;font-size:14px;font-weight:700;cursor:pointer;transition:all 0.2s;}
.timer{text-align:center;color:#9ab5a5;font-size:13px;margin-top:14px;}
.timer span{color:#1a7a4a;font-weight:700;}
</style>
</head>
<body>
<div class="card">
  <div class="card-icon">🔐</div>
  <h2>Enter OTP</h2>
  <p>We've sent a 6-digit code to your email. Enter it below to verify your identity.</p>
  <c:if test="${not empty error}"><div class="alert alert-error"><i class="fas fa-exclamation-circle"></i>${error}</div></c:if>
  <form method="post" action="${pageContext.request.contextPath}/verify-otp" id="otpForm">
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
