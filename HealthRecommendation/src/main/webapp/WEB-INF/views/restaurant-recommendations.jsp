<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<link rel="icon" href="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 64 64'><rect width='64' height='64' rx='14' fill='%231a7a4a'/><text y='46' x='8' font-size='42'>🩺</text></svg>"><meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Healthy Restaurants | HealthCare+</title>
<link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@600;700&family=DM+Sans:wght@300;400;500;600&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<style>
*{margin:0;padding:0;box-sizing:border-box;}body{font-family:'DM Sans',sans-serif;background:#f4f9f6;color:#1e3a2a;}
.page-hero{background:linear-gradient(135deg,#7a3a0d,#cd6821);border-radius:20px;padding:28px 32px;margin-bottom:24px;}
.page-hero h2{font-family:'Playfair Display',serif;color:#fff;font-size:26px;margin-bottom:6px;}
.page-hero p{color:rgba(255,255,255,0.65);font-size:13px;}
.restaurant-grid{display:grid;grid-template-columns:repeat(auto-fill,minmax(320px,1fr));gap:20px;}
.restaurant-card{background:#fff;border-radius:18px;overflow:hidden;border:1px solid #e5efe8;transition:all 0.25s;}
.restaurant-card:hover{transform:translateY(-4px);box-shadow:0 14px 36px rgba(122,58,13,0.12);}
.card-img{height:130px;display:flex;align-items:center;justify-content:center;font-size:56px;position:relative;}
.card-img.cond-All,.card-img.cond-Diabetes{background:linear-gradient(135deg,#0d3d24,#1a7a4a);}
.card-img.cond-Hypertension{background:linear-gradient(135deg,#7a0d0d,#cd2121);}
.card-img.cond-Obesity{background:linear-gradient(135deg,#7a3a0d,#cd6821);}
.card-img.cond-Thyroid{background:linear-gradient(135deg,#1a3a7a,#2155cd);}
.food-type-badge{position:absolute;top:12px;right:12px;background:rgba(0,0,0,0.45);color:#fff;font-size:11px;font-weight:700;padding:4px 10px;border-radius:20px;backdrop-filter:blur(4px);}
.card-body-r{padding:20px;}
.restaurant-name{font-size:16px;font-weight:700;color:#0d1f17;margin-bottom:4px;}
.health-cat{font-size:12px;color:#cd6821;font-weight:700;margin-bottom:12px;}
.info-row{display:flex;align-items:center;gap:8px;font-size:12px;color:#6b7c73;margin-bottom:6px;}
.info-row i{color:#cd6821;width:14px;flex-shrink:0;}
.rating-row{display:flex;align-items:center;gap:4px;margin-bottom:14px;}
.stars{color:#f39c12;font-size:12px;}
.suitable-tag{background:#e8f8f0;color:#1a7a4a;font-size:11px;font-weight:700;padding:3px 10px;border-radius:6px;display:inline-block;margin-bottom:14px;}
.contact-btn-orange{width:100%;padding:11px;background:linear-gradient(135deg,#7a3a0d,#cd6821);color:#fff;border:none;border-radius:10px;font-family:'DM Sans',sans-serif;font-size:13px;font-weight:700;cursor:pointer;display:flex;align-items:center;justify-content:center;gap:8px;text-decoration:none;transition:all 0.2s;}
.contact-btn-orange:hover{opacity:0.9;}
.empty-state{text-align:center;padding:60px;color:#9ab5a5;grid-column:1/-1;}
.empty-state i{font-size:48px;margin-bottom:16px;display:block;}
.rest-emoji-list{display:none;}
</style>
</head>
<body>
<c:set var="currentPage" value="restaurant"/>
<%@ include file="navbar.jsp" %>
<div class="main-content">
  <div class="topbar">
    <div class="topbar-title">Healthy Restaurants</div>
    <div class="topbar-right"><span style="font-size:14px;color:#6b7c73;">${user.fullName}</span></div>
  </div>
  <div class="page-content">
    <div class="page-hero">
      <h2>🍴 Healthy Restaurants For You</h2>
      <p>Filtered for <strong style="color:#fcd34d;">${user.healthCondition}</strong> condition · <strong style="color:#fcd34d;">${user.foodPreference}</strong> preference</p>
    </div>
    <div class="restaurant-grid">
      <c:choose>
        <c:when test="${not empty restaurants}">
          <c:set var="icons" value="🥗,🍱,🫕,🥙,🍛,🥘,🌿,🥦,🍲,🫙"/>
          <c:forEach var="r" items="${restaurants}" varStatus="vs">
          <div class="restaurant-card">
            <div class="card-img cond-${r.suitableFor}">
              <c:choose>
                <c:when test="${not empty r.imageName}">
                  <img src="${pageContext.request.contextPath}/admin/restaurant/image/${r.restaurantId}" alt="${r.restaurantName}" style="width:100%;height:100%;object-fit:cover;position:absolute;top:0;left:0;border-radius:0;">
                </c:when>
                <c:otherwise>
                  <c:choose><c:when test="${vs.index % 4 == 0}">&#x1F957;</c:when><c:when test="${vs.index % 4 == 1}">&#x1F371;</c:when><c:when test="${vs.index % 4 == 2}">&#x1FAD5;</c:when><c:otherwise>&#x1F33F;</c:otherwise></c:choose>
                </c:otherwise>
              </c:choose>
              <span class="food-type-badge">${r.foodType}</span>
            </div>
            <div class="card-body-r">
              <div class="restaurant-name">${r.restaurantName}</div>
              <div class="health-cat"><i class="fas fa-leaf" style="margin-right:4px;"></i>${r.healthCategory}</div>
              <span class="suitable-tag">✅ ${r.suitableFor}</span>
              <div class="info-row"><i class="fas fa-map-marker-alt"></i>${r.location}</div>
              <div class="info-row"><i class="fas fa-clock"></i>${r.openingHours}</div>
              <div class="info-row"><i class="fas fa-phone"></i>${r.contact}</div>
              <c:if test="${not empty r.websiteLink}">
                <div class="info-row"><i class="fas fa-globe"></i><a href="${r.websiteLink}" target="_blank" style="color:#cd6821;font-weight:600;text-decoration:none;">Visit Website</a></div>
              </c:if>
              <div class="rating-row">
                <span class="stars">★★★★★</span>
                <span style="font-size:12px;color:#6b7c73;margin-left:4px;">${r.rating} / 5.0</span>
              </div>
              <p style="font-size:12px;color:#6b7c73;margin-bottom:14px;line-height:1.5;">${r.description}</p>
              <a href="tel:${r.contact}" class="contact-btn-orange"><i class="fas fa-phone"></i> Contact Restaurant</a>
            </div>
          </div>
          </c:forEach>
        </c:when>
        <c:otherwise><div class="empty-state"><i class="fas fa-store"></i><p>No restaurants found.<br>Admin can add restaurants from the admin panel.</p></div></c:otherwise>
      </c:choose>
    </div>
  </div>
</div>
</body>
</html>
