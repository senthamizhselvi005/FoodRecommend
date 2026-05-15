<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html><html lang="en"><head>
<meta charset="UTF-8">
<link rel="icon" href="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 64 64'><rect width='64' height='64' rx='14' fill='%231a7a4a'/><text y='46' x='8' font-size='42'>🩺</text></svg>"><meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Reset Password | HealthCare+</title>
<link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@600;700&family=DM+Sans:wght@300;400;500;600&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<style>
*{margin:0;padding:0;box-sizing:border-box;}
body{font-family:'DM Sans',sans-serif;min-height:100vh;background:linear-gradient(135deg,#0d3d24,#1a7a4a);display:flex;align-items:center;justify-content:center;padding:20px;}
.card{background:#fff;border-radius:24px;padding:44px;width:100%;max-width:420px;box-shadow:0 24px 60px rgba(0,0,0,0.2);}
.card-icon{width:72px;height:72px;background:linear-gradient(135deg,#1a7a4a,#2ecc71);border-radius:20px;display:flex;align-items:center;justify-content:center;font-size:30px;margin:0 auto 24px;}
h2{font-family:'Playfair Display',serif;font-size:26px;color:#0d1f17;text-align:center;margin-bottom:8px;}
p{color:#6b7c73;font-size:13px;text-align:center;margin-bottom:28px;}
label{display:block;font-size:11px;font-weight:700;color:#6b7c73;text-transform:uppercase;letter-spacing:1.2px;margin-bottom:7px;}
.input-wrap{position:relative;margin-bottom:16px;}
.input-wrap i.icon{position:absolute;left:13px;top:50%;transform:translateY(-50%);color:#9ab5a5;}
.input-wrap i.toggle{position:absolute;right:13px;top:50%;transform:translateY(-50%);color:#9ab5a5;cursor:pointer;}
input{width:100%;padding:13px 40px 13px 40px;border:1.5px solid #d1e8dc;border-radius:10px;font-family:'DM Sans',sans-serif;font-size:14px;color:#1e3a2a;background:#fafffe;outline:none;transition:all 0.2s;}
input:focus{border-color:#2ecc71;box-shadow:0 0 0 3px rgba(46,204,113,0.08);}
.strength{height:4px;background:#e5efe8;border-radius:4px;margin-bottom:20px;overflow:hidden;}
.strength-fill{height:100%;border-radius:4px;transition:all 0.3s;width:0;}
.btn{width:100%;padding:14px;background:linear-gradient(135deg,#1a7a4a,#2ecc71);color:#fff;border:none;border-radius:10px;font-family:'DM Sans',sans-serif;font-size:14px;font-weight:700;cursor:pointer;transition:all 0.2s;}
</style>
</head>
<body>
<div class="card">
  <div class="card-icon">🔑</div>
  <h2>Set New Password</h2>
  <p>Choose a strong password for your HealthCare+ account.</p>
  <form method="post" action="${pageContext.request.contextPath}/reset-password">
    <label>New Password</label>
    <div class="input-wrap">
      <i class="fas fa-lock icon"></i>
      <input type="password" name="newPassword" id="pwd" placeholder="Min 6 characters" required oninput="checkStrength(this.value)">
      <i class="fas fa-eye toggle" onclick="togglePwd('pwd',this)"></i>
    </div>
    <div class="strength"><div class="strength-fill" id="strengthFill"></div></div>
    <label>Confirm Password</label>
    <div class="input-wrap">
      <i class="fas fa-lock icon"></i>
      <input type="password" id="cpwd" placeholder="Re-enter password" required>
      <i class="fas fa-eye toggle" onclick="togglePwd('cpwd',this)"></i>
    </div>
    <button type="submit" class="btn" style="margin-top:8px;"><i class="fas fa-check-circle"></i> Reset Password</button>
  </form>
</div>
<script>
function togglePwd(id, icon) {
  const input = document.getElementById(id);
  input.type = input.type === 'password' ? 'text' : 'password';
  icon.classList.toggle('fa-eye'); icon.classList.toggle('fa-eye-slash');
}
function checkStrength(val) {
  const fill = document.getElementById('strengthFill');
  let score = 0;
  if(val.length >= 6) score++;
  if(val.length >= 10) score++;
  if(/[A-Z]/.test(val)) score++;
  if(/[0-9]/.test(val)) score++;
  if(/[^a-zA-Z0-9]/.test(val)) score++;
  const colors = ['#e74c3c','#e67e22','#f1c40f','#2ecc71','#1a7a4a'];
  fill.style.width = (score*20) + '%';
  fill.style.background = colors[score-1] || '#e5efe8';
}
</script>
</body></html>
