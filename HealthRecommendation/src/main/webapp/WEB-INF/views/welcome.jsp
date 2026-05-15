<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>HealthCare+ | Your Personalized Health Companion</title>
<link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@600;700;800&family=DM+Sans:wght@300;400;500;600;700&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<link rel="icon" href="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 64 64'><rect width='64' height='64' rx='14' fill='%231a7a4a'/><text y='46' x='8' font-size='42'>🩺</text></svg>">
<style>
*{margin:0;padding:0;box-sizing:border-box;}
:root{
  --green:#1a7a4a;--green-light:#2ecc71;--green-pale:#e8f8f0;
  --teal:#0891b2;--teal-light:#22d3ee;
  --dark:#0d1f17;--text:#1e3a2a;--gray:#6b7c73;--white:#fff;
}
html{scroll-behavior:smooth;}
body{font-family:'DM Sans',sans-serif;background:#fff;color:var(--text);overflow-x:hidden;}

/* ===== NAVBAR ===== */
.navbar{position:fixed;top:0;left:0;right:0;z-index:1000;padding:18px 80px;display:flex;align-items:center;justify-content:space-between;transition:all 0.3s;background:rgba(255,255,255,0);}
.navbar.scrolled{background:rgba(255,255,255,0.97);backdrop-filter:blur(20px);box-shadow:0 2px 20px rgba(0,0,0,0.08);padding:14px 80px;}
.nav-brand{display:flex;align-items:center;gap:10px;text-decoration:none;}
.nav-brand .icon{width:38px;height:38px;background:linear-gradient(135deg,var(--green),var(--green-light));border-radius:10px;display:flex;align-items:center;justify-content:center;font-size:18px;}
.nav-brand h1{font-family:'Playfair Display',serif;font-size:22px;color:var(--white);transition:color 0.3s;}
.navbar.scrolled .nav-brand h1{color:var(--dark);}
.nav-brand h1 span{color:var(--green-light);}
.navbar.scrolled .nav-brand h1 span{color:var(--green);}
.nav-links{display:flex;align-items:center;gap:32px;}
.nav-links a{color:rgba(255,255,255,0.85);text-decoration:none;font-size:14px;font-weight:500;transition:all 0.2s;}
.navbar.scrolled .nav-links a{color:var(--gray);}
.nav-links a:hover{color:var(--green-light);}
.navbar.scrolled .nav-links a:hover{color:var(--green);}
.nav-cta{display:flex;gap:10px;}
.btn-nav-outline{padding:9px 20px;border:1.5px solid rgba(255,255,255,0.6);color:#fff;border-radius:8px;text-decoration:none;font-size:13px;font-weight:600;transition:all 0.2s;}
.navbar.scrolled .btn-nav-outline{border-color:var(--green);color:var(--green);}
.btn-nav-outline:hover{background:rgba(255,255,255,0.15);}
.navbar.scrolled .btn-nav-outline:hover{background:var(--green-pale);}
.btn-nav-solid{padding:9px 20px;background:linear-gradient(135deg,var(--green),var(--green-light));color:#fff;border-radius:8px;text-decoration:none;font-size:13px;font-weight:600;transition:all 0.2s;box-shadow:0 4px 12px rgba(46,204,113,0.3);}
.btn-nav-solid:hover{transform:translateY(-1px);box-shadow:0 6px 18px rgba(46,204,113,0.4);}
.btn-nav-admin{padding:9px 16px;background:rgba(59,130,246,0.18);border:1.5px solid rgba(96,165,250,0.5);color:#93c5fd;border-radius:8px;text-decoration:none;font-size:12px;font-weight:700;transition:all 0.2s;display:flex;align-items:center;gap:6px;letter-spacing:0.3px;}
.navbar.scrolled .btn-nav-admin{background:#eff6ff;border-color:#bfdbfe;color:#1d4ed8;}
.btn-nav-admin:hover{background:rgba(59,130,246,0.28);color:#fff;border-color:#93c5fd;transform:translateY(-1px);}
.navbar.scrolled .btn-nav-admin:hover{background:#dbeafe;color:#1e40af;}

/* ===== HERO ===== */
.hero{min-height:100vh;background:linear-gradient(135deg,#042a16 0%,#0d4a26 35%,#1a7a4a 70%,#0f9b5e 100%);position:relative;display:flex;align-items:center;overflow:hidden;}
.hero-bg-shapes{position:absolute;inset:0;overflow:hidden;}
.hero-circle{position:absolute;border-radius:50%;background:rgba(46,204,113,0.06);}
.hero-circle.c1{width:600px;height:600px;top:-200px;right:-150px;}
.hero-circle.c2{width:400px;height:400px;bottom:-100px;left:-100px;}
.hero-circle.c3{width:250px;height:250px;top:200px;right:300px;background:rgba(46,204,113,0.04);}
.hero-grid{width:100%;max-width:1200px;margin:0 auto;padding:120px 80px 80px;display:grid;grid-template-columns:1fr 1fr;gap:80px;align-items:center;}
.hero-text{}
.hero-tag{display:inline-flex;align-items:center;gap:8px;background:rgba(46,204,113,0.15);border:1px solid rgba(46,204,113,0.3);border-radius:50px;padding:8px 18px;margin-bottom:28px;}
.hero-tag span{font-size:12px;font-weight:700;color:var(--green-light);letter-spacing:1px;text-transform:uppercase;}
.hero-tag .dot{width:6px;height:6px;background:var(--green-light);border-radius:50%;animation:blink 2s infinite;}
@keyframes blink{0%,100%{opacity:1;}50%{opacity:0.3;}}
.hero-title{font-family:'Playfair Display',serif;font-size:56px;line-height:1.15;color:#fff;margin-bottom:24px;}
.hero-title span{color:var(--green-light);}
.hero-subtitle{font-size:17px;color:rgba(255,255,255,0.7);line-height:1.8;margin-bottom:40px;max-width:480px;}
.hero-btns{display:flex;gap:14px;flex-wrap:wrap;}
.btn-hero-primary{padding:15px 36px;background:linear-gradient(135deg,var(--green-light),#27ae60);color:#fff;border-radius:50px;text-decoration:none;font-size:15px;font-weight:700;transition:all 0.3s;box-shadow:0 8px 28px rgba(46,204,113,0.4);display:flex;align-items:center;gap:10px;}
.btn-hero-primary:hover{transform:translateY(-3px);box-shadow:0 14px 36px rgba(46,204,113,0.5);}
.btn-hero-secondary{padding:15px 36px;background:rgba(255,255,255,0.1);color:#fff;border:1.5px solid rgba(255,255,255,0.3);border-radius:50px;text-decoration:none;font-size:15px;font-weight:600;transition:all 0.3s;backdrop-filter:blur(4px);display:flex;align-items:center;gap:10px;}
.btn-hero-secondary:hover{background:rgba(255,255,255,0.2);}
.hero-stats{display:flex;gap:32px;margin-top:48px;}
.hero-stat .num{font-family:'Playfair Display',serif;font-size:32px;font-weight:800;color:#fff;}
.hero-stat .lbl{font-size:12px;color:rgba(255,255,255,0.55);margin-top:2px;}
.hero-stat-divider{width:1px;background:rgba(255,255,255,0.15);}

/* Hero Cards */
.hero-visual{position:relative;}
.hero-card-main{background:rgba(255,255,255,0.1);backdrop-filter:blur(20px);border:1px solid rgba(255,255,255,0.2);border-radius:24px;padding:28px;animation:float 4s ease-in-out infinite;}
@keyframes float{0%,100%{transform:translateY(0);}50%{transform:translateY(-12px);}}
.hcm-header{display:flex;align-items:center;gap:14px;margin-bottom:20px;}
.hcm-avatar{width:50px;height:50px;background:linear-gradient(135deg,var(--green),var(--green-light));border-radius:14px;display:flex;align-items:center;justify-content:center;font-size:22px;}
.hcm-name{color:#fff;font-size:15px;font-weight:700;}
.hcm-sub{color:rgba(255,255,255,0.55);font-size:12px;margin-top:2px;}
.bmi-display{background:rgba(0,0,0,0.2);border-radius:14px;padding:14px 18px;margin-bottom:16px;}
.bmi-display .label{font-size:11px;color:rgba(255,255,255,0.5);text-transform:uppercase;letter-spacing:1px;}
.bmi-display .value{font-size:28px;font-weight:800;color:var(--green-light);font-family:'Playfair Display',serif;}
.bmi-display .category{font-size:12px;color:rgba(255,255,255,0.7);margin-top:2px;}
.food-mini-grid{display:grid;grid-template-columns:1fr 1fr;gap:8px;}
.food-mini{background:rgba(255,255,255,0.08);border-radius:10px;padding:10px;text-align:center;}
.food-mini .emoji{font-size:22px;display:block;margin-bottom:4px;}
.food-mini .name{font-size:10px;color:rgba(255,255,255,0.7);font-weight:600;}

.float-badge{position:absolute;background:#fff;border-radius:14px;padding:12px 16px;box-shadow:0 10px 30px rgba(0,0,0,0.15);display:flex;align-items:center;gap:10px;}
.float-badge.top-left{top:-20px;left:-40px;animation:float2 5s ease-in-out infinite;}
.float-badge.bottom-right{bottom:-20px;right:-30px;animation:float2 5s ease-in-out infinite 2s;}
@keyframes float2{0%,100%{transform:translateY(0);}50%{transform:translateY(-8px);}}
.fb-icon{width:36px;height:36px;border-radius:10px;display:flex;align-items:center;justify-content:center;font-size:16px;}
.fb-icon.green{background:var(--green-pale);color:var(--green);}
.fb-icon.blue{background:#e8f0f8;color:#1a4a7a;}
.fb-text .title{font-size:12px;font-weight:700;color:var(--dark);}
.fb-text .sub{font-size:10px;color:var(--gray);}

/* ===== SECTION SHARED ===== */
section{padding:100px 80px;}
.section-tag{display:inline-flex;align-items:center;gap:8px;background:var(--green-pale);border-radius:50px;padding:7px 16px;margin-bottom:16px;}
.section-tag span{font-size:11px;font-weight:700;color:var(--green);letter-spacing:1.2px;text-transform:uppercase;}
.section-title{font-family:'Playfair Display',serif;font-size:42px;color:var(--dark);line-height:1.25;margin-bottom:16px;}
.section-title span{color:var(--green);}
.section-sub{font-size:16px;color:var(--gray);line-height:1.8;max-width:560px;}

/* ===== FEATURES ===== */
.features-section{background:#fafffe;}
.features-grid{display:grid;grid-template-columns:repeat(3,1fr);gap:24px;margin-top:60px;}
.feature-card{background:#fff;border-radius:20px;padding:32px;border:1px solid #e5efe8;transition:all 0.3s;position:relative;overflow:hidden;}
.feature-card::after{content:'';position:absolute;bottom:0;left:0;right:0;height:3px;background:linear-gradient(90deg,var(--green),var(--green-light));transform:scaleX(0);transition:transform 0.3s;}
.feature-card:hover{transform:translateY(-6px);box-shadow:0 20px 50px rgba(26,122,74,0.1);}
.feature-card:hover::after{transform:scaleX(1);}
.fc-icon{width:60px;height:60px;border-radius:18px;display:flex;align-items:center;justify-content:center;font-size:26px;margin-bottom:22px;}
.fc-icon.green{background:var(--green-pale);color:var(--green);}
.fc-icon.blue{background:#e8f0f8;color:#1a4a7a;}
.fc-icon.orange{background:#fef3e8;color:#b45309;}
.fc-icon.purple{background:#f3e8fe;color:#7a1ab4;}
.fc-icon.teal{background:#e0f7fa;color:#00838f;}
.fc-icon.red{background:#fef2f2;color:#b91c1c;}
.fc-title{font-size:18px;font-weight:700;color:var(--dark);margin-bottom:10px;}
.fc-desc{font-size:14px;color:var(--gray);line-height:1.7;}
.fc-badge{display:inline-block;margin-top:16px;font-size:11px;font-weight:700;color:var(--green);background:var(--green-pale);padding:4px 10px;border-radius:6px;}

/* ===== HOW IT WORKS ===== */
.how-section{background:linear-gradient(135deg,#042a16,#0d4a26);}
.how-section .section-title{color:#fff;}
.how-section .section-title span{color:var(--green-light);}
.how-section .section-sub{color:rgba(255,255,255,0.6);}
.how-section .section-tag{background:rgba(46,204,113,0.15);border:1px solid rgba(46,204,113,0.3);}
.how-section .section-tag span{color:var(--green-light);}
.steps-row{display:grid;grid-template-columns:repeat(4,1fr);gap:0;margin-top:60px;position:relative;}
.steps-row::after{content:'';position:absolute;top:38px;left:15%;right:15%;height:2px;background:linear-gradient(90deg,rgba(46,204,113,0.3),rgba(46,204,113,0.6),rgba(46,204,113,0.3));z-index:0;}
.step-item{text-align:center;position:relative;z-index:1;}
.step-circle{width:76px;height:76px;background:linear-gradient(135deg,var(--green),var(--green-light));border-radius:50%;display:flex;align-items:center;justify-content:center;font-size:28px;margin:0 auto 20px;box-shadow:0 8px 24px rgba(46,204,113,0.4);}
.step-num{position:absolute;top:-8px;right:calc(50% - 46px);width:22px;height:22px;background:#fff;color:var(--green);border-radius:50%;font-size:11px;font-weight:800;display:flex;align-items:center;justify-content:center;}
.step-title{font-size:15px;font-weight:700;color:#fff;margin-bottom:8px;}
.step-desc{font-size:13px;color:rgba(255,255,255,0.55);line-height:1.6;max-width:160px;margin:0 auto;}

/* ===== HEALTH CONDITIONS ===== */
.conditions-section{background:#f8fdf9;}
.conditions-header{display:flex;align-items:flex-end;justify-content:space-between;margin-bottom:48px;}
.conditions-grid{display:grid;grid-template-columns:repeat(4,1fr);gap:20px;}
.condition-card{border-radius:20px;padding:28px 24px;text-align:center;cursor:pointer;transition:all 0.3s;border:2px solid transparent;}
.condition-card:hover{transform:translateY(-4px);box-shadow:0 16px 40px rgba(0,0,0,0.08);}
.condition-card.diabetes{background:linear-gradient(135deg,#e8f8f0,#c8f0dc);border-color:#b8e8cc;}
.condition-card.hypertension{background:linear-gradient(135deg,#fef0e8,#fcdcc4);border-color:#f8c8a8;}
.condition-card.obesity{background:linear-gradient(135deg,#f0e8fe,#dcc4f8);border-color:#c8a8f0;}
.condition-card.thyroid{background:linear-gradient(135deg,#e8f0fe,#c4d4f8);border-color:#a8c0f0;}
.condition-card .ci{font-size:48px;margin-bottom:14px;display:block;}
.condition-card .ct{font-size:16px;font-weight:800;color:var(--dark);margin-bottom:8px;}
.condition-card .cd{font-size:12px;color:var(--gray);line-height:1.6;}
.condition-card .link{display:inline-flex;align-items:center;gap:6px;margin-top:14px;font-size:12px;font-weight:700;color:var(--green);text-decoration:none;}

/* ===== TESTIMONIALS ===== */
.testimonials-section{background:#fff;overflow:hidden;}
.testimonials-header{text-align:center;margin-bottom:60px;}
.testimonials-header .section-sub{margin:0 auto;}
.slider-track-wrap{overflow:hidden;position:relative;}
.slider-track-wrap::before,.slider-track-wrap::after{content:'';position:absolute;top:0;bottom:0;width:100px;z-index:10;}
.slider-track-wrap::before{left:0;background:linear-gradient(90deg,#fff,transparent);}
.slider-track-wrap::after{right:0;background:linear-gradient(270deg,#fff,transparent);}
.slider-track{display:flex;gap:24px;animation:scroll 32s linear infinite;width:max-content;}
.slider-track:hover{animation-play-state:paused;}
.testimonial-card{background:#fafffe;border:1px solid #e5efe8;border-radius:20px;padding:28px;width:360px;flex-shrink:0;transition:all 0.3s;}
.testimonial-card:hover{box-shadow:0 12px 32px rgba(26,122,74,0.1);border-color:#c0e8d0;}
@keyframes scroll{0%{transform:translateX(0);}100%{transform:translateX(-50%);}}
.tc-stars{color:#f39c12;font-size:13px;margin-bottom:14px;}
.tc-text{font-size:14px;color:var(--gray);line-height:1.8;margin-bottom:20px;font-style:italic;}
.tc-author{display:flex;align-items:center;gap:12px;}
.tc-avatar{width:42px;height:42px;border-radius:12px;display:flex;align-items:center;justify-content:center;font-size:18px;font-weight:700;color:#fff;flex-shrink:0;}
.tc-name{font-size:14px;font-weight:700;color:var(--dark);}
.tc-role{font-size:11px;color:var(--gray);}

/* ===== STATS BANNER ===== */
.stats-banner{background:linear-gradient(135deg,var(--green),#27ae60);padding:70px 80px;}
.stats-banner-grid{display:grid;grid-template-columns:repeat(4,1fr);gap:40px;text-align:center;}
.sb-num{font-family:'Playfair Display',serif;font-size:48px;font-weight:800;color:#fff;display:block;}
.sb-lbl{font-size:14px;color:rgba(255,255,255,0.75);margin-top:6px;}
.sb-icon{font-size:28px;margin-bottom:10px;display:block;}

/* ===== CTA SECTION ===== */
.cta-section{background:#fafffe;text-align:center;padding:100px 80px;}
.cta-box{background:linear-gradient(135deg,#042a16,#1a7a4a);border-radius:28px;padding:70px;max-width:900px;margin:0 auto;position:relative;overflow:hidden;}
.cta-box::before{content:'';position:absolute;top:-100px;right:-100px;width:300px;height:300px;background:rgba(46,204,113,0.1);border-radius:50%;}
.cta-box::after{content:'';position:absolute;bottom:-80px;left:-80px;width:240px;height:240px;background:rgba(46,204,113,0.08);border-radius:50%;}
.cta-box h2{font-family:'Playfair Display',serif;font-size:40px;color:#fff;margin-bottom:16px;position:relative;z-index:2;}
.cta-box h2 span{color:var(--green-light);}
.cta-box p{font-size:16px;color:rgba(255,255,255,0.65);margin-bottom:36px;position:relative;z-index:2;}
.cta-btns{display:flex;gap:14px;justify-content:center;position:relative;z-index:2;flex-wrap:wrap;}
.btn-cta-primary{padding:16px 42px;background:linear-gradient(135deg,var(--green-light),#27ae60);color:#fff;border-radius:50px;text-decoration:none;font-size:15px;font-weight:700;transition:all 0.3s;box-shadow:0 8px 28px rgba(46,204,113,0.4);}
.btn-cta-primary:hover{transform:translateY(-3px);box-shadow:0 14px 36px rgba(46,204,113,0.5);}
.btn-cta-secondary{padding:16px 42px;background:rgba(255,255,255,0.12);color:#fff;border:1.5px solid rgba(255,255,255,0.3);border-radius:50px;text-decoration:none;font-size:15px;font-weight:600;transition:all 0.3s;}
.btn-cta-secondary:hover{background:rgba(255,255,255,0.2);}

/* ===== FOOTER ===== */
footer{background:#0d1f17;padding:60px 80px 30px;}
.footer-grid{display:grid;grid-template-columns:2fr 1fr 1fr 1fr;gap:60px;margin-bottom:48px;}
.footer-brand h3{font-family:'Playfair Display',serif;font-size:22px;color:#fff;margin-bottom:12px;}
.footer-brand h3 span{color:var(--green-light);}
.footer-brand p{font-size:13px;color:rgba(255,255,255,0.45);line-height:1.8;max-width:280px;}
.footer-col h4{font-size:13px;font-weight:700;color:rgba(255,255,255,0.5);letter-spacing:1.2px;text-transform:uppercase;margin-bottom:16px;}
.footer-col a{display:block;color:rgba(255,255,255,0.6);font-size:13px;text-decoration:none;margin-bottom:10px;transition:color 0.2s;}
.footer-col a:hover{color:var(--green-light);}
.footer-bottom{border-top:1px solid rgba(255,255,255,0.08);padding-top:24px;display:flex;align-items:center;justify-content:space-between;}
.footer-bottom p{font-size:12px;color:rgba(255,255,255,0.3);}
.admin-link{font-size:12px;color:rgba(255,255,255,0.3);text-decoration:none;display:flex;align-items:center;gap:6px;transition:color 0.2s;}
.admin-link:hover{color:var(--green-light);}

/* Scroll animations */
.reveal{opacity:0;transform:translateY(30px);transition:all 0.7s ease;}
.reveal.visible{opacity:1;transform:translateY(0);}

@media(max-width:1024px){
  .hero-grid,.features-grid{grid-template-columns:1fr;}
  .steps-row{grid-template-columns:repeat(2,1fr);gap:40px;}
  .steps-row::after{display:none;}
  .conditions-grid{grid-template-columns:1fr 1fr;}
  .stats-banner-grid{grid-template-columns:1fr 1fr;}
  .footer-grid{grid-template-columns:1fr 1fr;}
  section,.navbar,.stats-banner,.cta-section,footer{padding-left:32px;padding-right:32px;}
}
</style>
</head>
<body>

<!-- NAVBAR -->
<nav class="navbar" id="mainNav">
  <a href="#" class="nav-brand">
    <div class="icon">🩺</div>
    <h1>Health<span>Care+</span></h1>
  </a>
  <div class="nav-links">
    <a href="#features">Features</a>
    <a href="#how-it-works">How It Works</a>
    <a href="#conditions">Conditions</a>
    <a href="#testimonials">Reviews</a>
  </div>
  <div class="nav-cta">
    <a href="${pageContext.request.contextPath}/admin/login" class="btn-nav-admin"><i class="fas fa-shield-halved"></i> Admin</a>
    <a href="${pageContext.request.contextPath}/login" class="btn-nav-outline">Sign In</a>
    <a href="<%= request.getContextPath() %>/register" class="btn-nav-solid">Get Started Free</a>
  </div>
</nav>

<!-- HERO -->
<section class="hero">
  <div class="hero-bg-shapes">
    <div class="hero-circle c1"></div>
    <div class="hero-circle c2"></div>
    <div class="hero-circle c3"></div>
  </div>
  <div class="hero-grid">
    <div class="hero-text">
      <div class="hero-tag">
        <div class="dot"></div>
        <span>AI-Powered Health Platform</span>
      </div>
      <h1 class="hero-title">Your Personalized<br><span>Health & Nutrition</span><br>Companion</h1>
      <p class="hero-subtitle">Get food recommendations tailored to your health condition, BMI, and profession. Connect with specialist doctors and find healthy restaurants — all in one place.</p>
      <div class="hero-btns">
        <a href="<%= request.getContextPath() %>/register" class="btn-hero-primary">
          <i class="fas fa-rocket"></i> Start Your Health Journey
        </a>
        <a href="#features" class="btn-hero-secondary">
          <i class="fas fa-play-circle"></i> See How It Works
        </a>
      </div>
      <div class="hero-stats">
        <div class="hero-stat"><div class="num">10K+</div><div class="lbl">Active Users</div></div>
        <div class="hero-stat-divider"></div>
        <div class="hero-stat"><div class="num">500+</div><div class="lbl">Food Plans</div></div>
        <div class="hero-stat-divider"></div>
        <div class="hero-stat"><div class="num">50+</div><div class="lbl">Specialists</div></div>
      </div>
    </div>
    <div class="hero-visual">
      <div class="float-badge top-left">
        <div class="fb-icon green"><i class="fas fa-heartbeat"></i></div>
        <div class="fb-text"><div class="title">BMI Analyzed</div><div class="sub">Normal Range ✓</div></div>
      </div>
      <div class="hero-card-main">
        <div class="hcm-header">
          <div class="hcm-avatar">🧑‍💼</div>
          <div>
            <div class="hcm-name">Health Dashboard</div>
            <div class="hcm-sub">Personalized for you</div>
          </div>
        </div>
        <div class="bmi-display">
          <div class="label">Your BMI Score</div>
          <div class="value">22.4</div>
          <div class="category">✅ Normal — Keep it up!</div>
        </div>
        <div class="food-mini-grid">
          <div class="food-mini"><span class="emoji">🥗</span><span class="name">Breakfast</span></div>
          <div class="food-mini"><span class="emoji">🍛</span><span class="name">Lunch</span></div>
          <div class="food-mini"><span class="emoji">🥦</span><span class="name">Dinner</span></div>
          <div class="food-mini"><span class="emoji">🍎</span><span class="name">Snacks</span></div>
        </div>
      </div>
      <div class="float-badge bottom-right">
        <div class="fb-icon blue"><i class="fas fa-user-md"></i></div>
        <div class="fb-text"><div class="title">Dr. Priya Sharma</div><div class="sub">Endocrinologist ⭐ 4.8</div></div>
      </div>
    </div>
  </div>
</section>

<!-- FEATURES -->
<section class="features-section" id="features">
  <div style="max-width:1200px;margin:0 auto;">
    <div class="reveal">
      <div class="section-tag"><span>What We Offer</span></div>
      <h2 class="section-title">Everything You Need for a<br><span>Healthier Lifestyle</span></h2>
      <p class="section-sub">Six powerful modules working together to give you a 360° personalized health experience.</p>
    </div>
    <div class="features-grid reveal">
      <div class="feature-card">
        <div class="fc-icon green"><i class="fas fa-utensils"></i></div>
        <div class="fc-title">Smart Food Recommendations</div>
        <div class="fc-desc">Get meal plans tailored to your health condition, BMI, profession, and dietary preference (Veg/Non-Veg). Breakfast, lunch, dinner, and snacks all covered.</div>
        <span class="fc-badge">🥗 Personalized Meals</span>
      </div>
      <div class="feature-card">
        <div class="fc-icon blue"><i class="fas fa-user-md"></i></div>
        <div class="fc-title">Doctor Recommendations</div>
        <div class="fc-desc">Based on your health condition, we suggest the right specialists — Endocrinologist, Cardiologist, Nutritionist, or Diabetologist — with ratings and availability.</div>
        <span class="fc-badge">👨‍⚕️ Verified Specialists</span>
      </div>
      <div class="feature-card">
        <div class="fc-icon orange"><i class="fas fa-store"></i></div>
        <div class="fc-title">Healthy Restaurant Finder</div>
        <div class="fc-desc">Discover restaurants that serve diabetic-friendly, low-sodium, organic, or high-protein meals in your area. Filtered specifically for your health needs.</div>
        <span class="fc-badge">🍴 Health-Filtered</span>
      </div>
      <div class="feature-card">
        <div class="fc-icon teal"><i class="fas fa-calculator"></i></div>
        <div class="fc-title">BMI & Calorie Analysis</div>
        <div class="fc-desc">Instant BMI calculation with health categorization. Get your daily calorie target adjusted for your profession, age, gender, and activity level.</div>
        <span class="fc-badge">⚖️ Smart Analysis</span>
      </div>
      <div class="feature-card">
        <div class="fc-icon purple"><i class="fas fa-robot"></i></div>
        <div class="fc-title">AI Health Chatbot</div>
        <div class="fc-desc">24/7 health assistant that answers your questions about nutrition, exercise, conditions, and wellness. Powered by intelligent rule-based responses.</div>
        <span class="fc-badge">🤖 Available 24/7</span>
      </div>
      <div class="feature-card">
        <div class="fc-icon red"><i class="fas fa-shield-alt"></i></div>
        <div class="fc-title">Secure & Private</div>
        <div class="fc-desc">BCrypt password encryption, Gmail OTP password recovery, and secure session management keep your health data completely safe and private.</div>
        <span class="fc-badge">🔒 Bank-Level Security</span>
      </div>
    </div>
  </div>
</section>

<!-- HOW IT WORKS -->
<section class="how-section" id="how-it-works">
  <div style="max-width:1200px;margin:0 auto;">
    <div class="reveal" style="text-align:center;">
      <div class="section-tag"><span>Simple Process</span></div>
      <h2 class="section-title">Get Started in <span>4 Easy Steps</span></h2>
      <p class="section-sub" style="margin:0 auto;">From registration to personalized recommendations in minutes.</p>
    </div>
    <div class="steps-row reveal">
      <div class="step-item">
        <div style="position:relative;display:inline-block;">
          <div class="step-circle">📝</div>
          <div class="step-num">1</div>
        </div>
        <div class="step-title">Create Account</div>
        <div class="step-desc">Register with your basic details and health information</div>
      </div>
      <div class="step-item">
        <div style="position:relative;display:inline-block;">
          <div class="step-circle">⚖️</div>
          <div class="step-num">2</div>
        </div>
        <div class="step-title">Enter Health Data</div>
        <div class="step-desc">Add height, weight, profession, and health conditions</div>
      </div>
      <div class="step-item">
        <div style="position:relative;display:inline-block;">
          <div class="step-circle">🔍</div>
          <div class="step-num">3</div>
        </div>
        <div class="step-title">System Analyzes</div>
        <div class="step-desc">Our engine calculates your BMI and filters recommendations</div>
      </div>
      <div class="step-item">
        <div style="position:relative;display:inline-block;">
          <div class="step-circle">🎯</div>
          <div class="step-num">4</div>
        </div>
        <div class="step-title">Get Results</div>
        <div class="step-desc">Receive personalized food plans, doctor suggestions & more</div>
      </div>
    </div>
  </div>
</section>

<!-- CONDITIONS -->
<section class="conditions-section" id="conditions">
  <div style="max-width:1200px;margin:0 auto;">
    <div class="conditions-header reveal">
      <div>
        <div class="section-tag"><span>Health Conditions</span></div>
        <h2 class="section-title">We Specialize in<br><span>4 Major Conditions</span></h2>
      </div>
      <p style="font-size:15px;color:var(--gray);max-width:320px;line-height:1.7;">Each condition gets fully tailored food, doctor, and restaurant recommendations.</p>
    </div>
    <div class="conditions-grid reveal">
      <div class="condition-card diabetes">
        <span class="ci">🩸</span>
        <div class="ct">Diabetes</div>
        <div class="cd">Low-GI foods, blood sugar control, Endocrinologist recommendations, and diabetic-friendly restaurant options.</div>
        <a href="<%= request.getContextPath() %>/register" class="link">Get Plan <i class="fas fa-arrow-right"></i></a>
      </div>
      <div class="condition-card hypertension">
        <span class="ci">❤️</span>
        <div class="ct">Hypertension</div>
        <div class="cd">Low-sodium DASH diet, potassium-rich foods, Cardiologist suggestions, and heart-healthy restaurants.</div>
        <a href="<%= request.getContextPath() %>/register" class="link">Get Plan <i class="fas fa-arrow-right"></i></a>
      </div>
      <div class="condition-card obesity">
        <span class="ci">⚖️</span>
        <div class="ct">Obesity</div>
        <div class="cd">Calorie-controlled high-protein meals, Nutritionist referrals, and portion-controlled restaurant picks.</div>
        <a href="<%= request.getContextPath() %>/register" class="link">Get Plan <i class="fas fa-arrow-right"></i></a>
      </div>
      <div class="condition-card thyroid">
        <span class="ci">🦋</span>
        <div class="ct">Thyroid</div>
        <div class="cd">Selenium & iodine-rich diet plans, Endocrinologist specialists, and thyroid-friendly dining options.</div>
        <a href="<%= request.getContextPath() %>/register" class="link">Get Plan <i class="fas fa-arrow-right"></i></a>
      </div>
    </div>
  </div>
</section>

<!-- STATS BANNER -->
<div class="stats-banner">
  <div style="max-width:1200px;margin:0 auto;">
    <div class="stats-banner-grid">
      <div><span class="sb-icon">👥</span><span class="sb-num">10,000+</span><div class="sb-lbl">Users Managing Their Health</div></div>
      <div><span class="sb-icon">🥗</span><span class="sb-num">500+</span><div class="sb-lbl">Food Items in Database</div></div>
      <div><span class="sb-icon">👨‍⚕️</span><span class="sb-num">50+</span><div class="sb-lbl">Verified Specialist Doctors</div></div>
      <div><span class="sb-icon">🍴</span><span class="sb-num">100+</span><div class="sb-lbl">Healthy Restaurants Listed</div></div>
    </div>
  </div>
</div>

<!-- TESTIMONIALS -->
<section class="testimonials-section" id="testimonials">
  <div style="max-width:1200px;margin:0 auto;">
    <div class="testimonials-header reveal">
      <div class="section-tag" style="margin:0 auto 16px;"><span>User Reviews</span></div>
      <h2 class="section-title">What Our Users Are <span>Saying</span></h2>
      <p class="section-sub">Real stories from real people who transformed their health with HealthCare+</p>
    </div>
  </div>
  <div class="slider-track-wrap">
    <div class="slider-track" id="sliderTrack">
      <!-- Row 1 (duplicated for infinite scroll) -->
      <div class="testimonial-card">
        <div class="tc-stars">★★★★★</div>
        <div class="tc-text">"As a software engineer with diabetes, this app changed my life. The food recommendations are perfectly tailored and I've managed to reduce my blood sugar levels significantly!"</div>
        <div class="tc-author"><div class="tc-avatar" style="background:linear-gradient(135deg,#1a7a4a,#2ecc71);">R</div><div><div class="tc-name">Rajesh Kumar</div><div class="tc-role">Software Engineer · Diabetes</div></div></div>
      </div>
      <div class="testimonial-card">
        <div class="tc-stars">★★★★★</div>
        <div class="tc-text">"The doctor recommendation feature connected me with the perfect cardiologist. My hypertension is now under control thanks to the dietary guidance this system provided."</div>
        <div class="tc-author"><div class="tc-avatar" style="background:linear-gradient(135deg,#1a3a7a,#2155cd);">P</div><div><div class="tc-name">Priya Meenakshi</div><div class="tc-role">Teacher · Hypertension</div></div></div>
      </div>
      <div class="testimonial-card">
        <div class="tc-stars">★★★★☆</div>
        <div class="tc-text">"The BMI tracker and personalized meal plans helped me lose 12kg in 4 months. The chatbot answers all my nutrition questions instantly — it's like having a doctor 24/7!"</div>
        <div class="tc-author"><div class="tc-avatar" style="background:linear-gradient(135deg,#7a3a0d,#cd6821);">A</div><div><div class="tc-name">Arjun Nair</div><div class="tc-role">Construction Worker · Obesity</div></div></div>
      </div>
      <div class="testimonial-card">
        <div class="tc-stars">★★★★★</div>
        <div class="tc-text">"As a medical student, I'm impressed by how accurate the health condition filtering is. The thyroid-specific food recommendations are backed by proper nutritional science!"</div>
        <div class="tc-author"><div class="tc-avatar" style="background:linear-gradient(135deg,#7a1ab4,#a855f7);">S</div><div><div class="tc-name">Sneha Reddy</div><div class="tc-role">Medical Student · Thyroid</div></div></div>
      </div>
      <div class="testimonial-card">
        <div class="tc-stars">★★★★★</div>
        <div class="tc-text">"The restaurant finder is a game changer! I now know exactly which places near me serve diabetic-friendly meals. No more guessing at restaurants!"</div>
        <div class="tc-author"><div class="tc-avatar" style="background:linear-gradient(135deg,#0d4a26,#2ecc71);">M</div><div><div class="tc-name">Meera Sundaram</div><div class="tc-role">Accountant · Diabetes</div></div></div>
      </div>
      <div class="testimonial-card">
        <div class="tc-stars">★★★★★</div>
        <div class="tc-text">"I recommended HealthCare+ to all my patients. The food recommendations for hypertension are clinically appropriate and easy to follow for everyday life."</div>
        <div class="tc-author"><div class="tc-avatar" style="background:linear-gradient(135deg,#00838f,#22d3ee);">V</div><div><div class="tc-name">Dr. Vignesh Raj</div><div class="tc-role">Cardiologist</div></div></div>
      </div>
      <div class="testimonial-card">
        <div class="tc-stars">★★★★★</div>
        <div class="tc-text">"The profession-based filtering is brilliant! As an athlete, my calorie and protein needs are very different. This system gets it perfectly right every time."</div>
        <div class="tc-author"><div class="tc-avatar" style="background:linear-gradient(135deg,#b45309,#f59e0b);">K</div><div><div class="tc-name">Karthik Balaji</div><div class="tc-role">Athlete · All Conditions</div></div></div>
      </div>
      <div class="testimonial-card">
        <div class="tc-stars">★★★★☆</div>
        <div class="tc-text">"Simple, clean interface and the recommendations are actually useful. I especially love how it shows macros (protein, carbs, fat) for every food item suggested."</div>
        <div class="tc-author"><div class="tc-avatar" style="background:linear-gradient(135deg,#b91c1c,#f87171);">L</div><div><div class="tc-name">Lakshmi Devi</div><div class="tc-role">Nurse · Hypertension</div></div></div>
      </div>
      <!-- Duplicate for seamless loop -->
      <div class="testimonial-card">
        <div class="tc-stars">★★★★★</div>
        <div class="tc-text">"As a software engineer with diabetes, this app changed my life. The food recommendations are perfectly tailored and I've managed to reduce my blood sugar levels significantly!"</div>
        <div class="tc-author"><div class="tc-avatar" style="background:linear-gradient(135deg,#1a7a4a,#2ecc71);">R</div><div><div class="tc-name">Rajesh Kumar</div><div class="tc-role">Software Engineer · Diabetes</div></div></div>
      </div>
      <div class="testimonial-card">
        <div class="tc-stars">★★★★★</div>
        <div class="tc-text">"The doctor recommendation feature connected me with the perfect cardiologist. My hypertension is now under control thanks to the dietary guidance this system provided."</div>
        <div class="tc-author"><div class="tc-avatar" style="background:linear-gradient(135deg,#1a3a7a,#2155cd);">P</div><div><div class="tc-name">Priya Meenakshi</div><div class="tc-role">Teacher · Hypertension</div></div></div>
      </div>
      <div class="testimonial-card">
        <div class="tc-stars">★★★★☆</div>
        <div class="tc-text">"The BMI tracker and personalized meal plans helped me lose 12kg in 4 months. The chatbot answers all my nutrition questions instantly — it's like having a doctor 24/7!"</div>
        <div class="tc-author"><div class="tc-avatar" style="background:linear-gradient(135deg,#7a3a0d,#cd6821);">A</div><div><div class="tc-name">Arjun Nair</div><div class="tc-role">Construction Worker · Obesity</div></div></div>
      </div>
      <div class="testimonial-card">
        <div class="tc-stars">★★★★★</div>
        <div class="tc-text">"As a medical student, I'm impressed by how accurate the health condition filtering is. The thyroid-specific food recommendations are backed by proper nutritional science!"</div>
        <div class="tc-author"><div class="tc-avatar" style="background:linear-gradient(135deg,#7a1ab4,#a855f7);">S</div><div><div class="tc-name">Sneha Reddy</div><div class="tc-role">Medical Student · Thyroid</div></div></div>
      </div>
      <div class="testimonial-card">
        <div class="tc-stars">★★★★★</div>
        <div class="tc-text">"The restaurant finder is a game changer! I now know exactly which places near me serve diabetic-friendly meals. No more guessing at restaurants!"</div>
        <div class="tc-author"><div class="tc-avatar" style="background:linear-gradient(135deg,#0d4a26,#2ecc71);">M</div><div><div class="tc-name">Meera Sundaram</div><div class="tc-role">Accountant · Diabetes</div></div></div>
      </div>
      <div class="testimonial-card">
        <div class="tc-stars">★★★★★</div>
        <div class="tc-text">"I recommended HealthCare+ to all my patients. The food recommendations for hypertension are clinically appropriate and easy to follow for everyday life."</div>
        <div class="tc-author"><div class="tc-avatar" style="background:linear-gradient(135deg,#00838f,#22d3ee);">V</div><div><div class="tc-name">Dr. Vignesh Raj</div><div class="tc-role">Cardiologist</div></div></div>
      </div>
      <div class="testimonial-card">
        <div class="tc-stars">★★★★★</div>
        <div class="tc-text">"The profession-based filtering is brilliant! As an athlete, my calorie and protein needs are very different. This system gets it perfectly right every time."</div>
        <div class="tc-author"><div class="tc-avatar" style="background:linear-gradient(135deg,#b45309,#f59e0b);">K</div><div><div class="tc-name">Karthik Balaji</div><div class="tc-role">Athlete · All Conditions</div></div></div>
      </div>
      <div class="testimonial-card">
        <div class="tc-stars">★★★★☆</div>
        <div class="tc-text">"Simple, clean interface and the recommendations are actually useful. I especially love how it shows macros (protein, carbs, fat) for every food item suggested."</div>
        <div class="tc-author"><div class="tc-avatar" style="background:linear-gradient(135deg,#b91c1c,#f87171);">L</div><div><div class="tc-name">Lakshmi Devi</div><div class="tc-role">Nurse · Hypertension</div></div></div>
      </div>
    </div>
  </div>
</section>

<!-- CTA -->
<section class="cta-section">
  <div class="cta-box reveal">
    <h2>Start Your Journey to a<br><span>Healthier You Today</span></h2>
    <p>Join thousands of users already benefiting from personalized health recommendations. It's free to get started.</p>
    <div class="cta-btns">
      <a href="<%= request.getContextPath() %>/register" class="btn-cta-primary"><i class="fas fa-user-plus"></i> Create Free Account</a>
      <a href="${pageContext.request.contextPath}/login" class="btn-cta-secondary"><i class="fas fa-sign-in-alt"></i> Already a member? Sign In</a>
    </div>
  </div>
</section>

<!-- FOOTER -->
<footer>
  <div style="max-width:1200px;margin:0 auto;">
    <div class="footer-grid">
      <div class="footer-brand">
        <h3>Health<span>Care+</span></h3>
        <p>A personalized health food and medical recommendation system designed for preventive healthcare and better lifestyle management.</p>
      </div>
      <div class="footer-col">
        <h4>Platform</h4>
        <a href="<%= request.getContextPath() %>/register">Register</a>
        <a href="${pageContext.request.contextPath}/login">Login</a>
        <a href="#features">Features</a>
        <a href="#how-it-works">How It Works</a>
      </div>
      <div class="footer-col">
        <h4>Health Topics</h4>
        <a href="#">Diabetes Management</a>
        <a href="#">Hypertension Diet</a>
        <a href="#">Obesity Solutions</a>
        <a href="#">Thyroid Health</a>
      </div>
      <div class="footer-col">
        <h4>About</h4>
        <a href="#">About The System</a>
        <a href="#">Research Paper</a>
        <a href="#">Contact</a>
        <a href="#">Privacy Policy</a>
      </div>
    </div>
    <div class="footer-bottom">
      <p>© 2025 HealthCare+ · Personalized Health Recommendation System · BE Final Year Project</p>
      <a href="${pageContext.request.contextPath}/admin/login" class="admin-link"><i class="fas fa-lock"></i> Admin Portal</a>
    </div>
  </div>
</footer>

<script>
// Navbar scroll effect
window.addEventListener('scroll', function() {
  const nav = document.getElementById('mainNav');
  if (window.scrollY > 50) nav.classList.add('scrolled');
  else nav.classList.remove('scrolled');
});

// Scroll reveal
const reveals = document.querySelectorAll('.reveal');
const observer = new IntersectionObserver(function(entries) {
  entries.forEach(function(entry) {
    if (entry.isIntersecting) {
      entry.target.classList.add('visible');
    }
  });
}, { threshold: 0.1 });
reveals.forEach(function(el) { observer.observe(el); });
</script>
</body>
</html>
