<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<%@ taglib prefix="fn" uri="jakarta.tags.functions"%>
<!DOCTYPE html><html lang="en"><head><meta charset="UTF-8">
<link rel="icon" href="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 64 64'><rect width='64' height='64' rx='14' fill='%231a3a7a'/><text y='46' x='8' font-size='42'>🛡️</text></svg>"><meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Manage Restaurants | Admin</title><link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@600;700&family=DM+Sans:wght@300;400;500;600&display=swap" rel="stylesheet"><link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css"><style>*{margin:0;padding:0;box-sizing:border-box;}body{font-family:"DM Sans",sans-serif;background:#f0f4f8;}.toolbar{display:flex;align-items:center;justify-content:space-between;margin-bottom:20px;}.toolbar h3{font-family:"Playfair Display",serif;font-size:18px;color:#0d1f17;}.data-table{width:100%;border-collapse:collapse;background:#fff;border-radius:16px;overflow:hidden;border:1px solid #e2e8f0;}.data-table th{font-size:11px;font-weight:700;color:#9ab5a5;text-transform:uppercase;letter-spacing:1px;padding:14px 16px;text-align:left;background:#fafffe;border-bottom:2px solid #e5efe8;}.data-table td{padding:12px 16px;font-size:13px;color:#2e4a3a;border-bottom:1px solid #f4f8f5;}.data-table tr:hover td{background:#f8fdf9;}.btn-edit{padding:6px 12px;background:#e8f0f8;color:#1a4a7a;border:none;border-radius:8px;font-size:12px;font-weight:600;cursor:pointer;text-decoration:none;margin-right:6px;}.btn-del{padding:6px 12px;background:#fef2f2;color:#b91c1c;border:none;border-radius:8px;font-size:12px;font-weight:600;cursor:pointer;text-decoration:none;}.form-card{background:#fff;border-radius:16px;padding:28px;border:1px solid #e2e8f0;margin-bottom:24px;}.form-card h4{font-family:"Playfair Display",serif;font-size:16px;color:#0d1f17;margin-bottom:20px;padding-bottom:12px;border-bottom:2px solid #e5efe8;}.form-grid{display:grid;grid-template-columns:1fr 1fr;gap:16px;}.form-group label{display:block;font-size:11px;font-weight:700;color:#6b7c73;text-transform:uppercase;letter-spacing:1.2px;margin-bottom:7px;}input,select,textarea{width:100%;padding:11px 14px;border:1.5px solid #d1e8dc;border-radius:10px;font-family:"DM Sans",sans-serif;font-size:13px;color:#1e3a2a;background:#fafffe;outline:none;transition:all 0.2s;}input:focus,select:focus{border-color:#2ecc71;box-shadow:0 0 0 3px rgba(46,204,113,0.08);}textarea{height:80px;resize:vertical;}.btn-save{padding:11px 28px;background:linear-gradient(135deg,#1a7a4a,#2ecc71);color:#fff;border:none;border-radius:10px;font-family:"DM Sans",sans-serif;font-size:13px;font-weight:700;cursor:pointer;}.alert{padding:12px 16px;border-radius:10px;margin-bottom:18px;font-size:13px;display:flex;align-items:center;gap:8px;}.alert-success{background:#f0fdf4;color:#1a7a4a;border:1px solid #bbf7d0;}.stars{color:#f39c12;font-size:12px;}</style></head><body>
<c:set var="adminPage" value="restaurants"/>
<%@ include file="admin-navbar.jsp" %>
<div class="admin-main">
  <div class="admin-topbar"><div class="admin-topbar-title">🍴 Manage Restaurants</div><div class="admin-badge-green"><i class="fas fa-store"></i> Restaurant Database</div></div>
  <div class="admin-page-content">
    <c:if test="${not empty success}"><div class="alert alert-success"><i class="fas fa-check-circle"></i>${success}</div></c:if>
    <div class="form-card">
      <h4><c:choose><c:when test="${restaurant.restaurantId != 0}">✏️ Edit Restaurant</c:when><c:otherwise>➕ Add New Restaurant</c:otherwise></c:choose></h4>
      <form method="post" action="${pageContext.request.contextPath}/admin/restaurants/save" enctype="multipart/form-data">
        <input type="hidden" name="restaurantId" value="${restaurant.restaurantId}"/>
        <div class="form-grid">
          <div class="form-group"><label>Restaurant Name *</label><input type="text" name="restaurantName" value="${restaurant.restaurantName}" placeholder="Restaurant Name" required></div>
          <div class="form-group"><label>Location</label><input type="text" name="location" value="${restaurant.location}" placeholder="Area, City"></div>
          <div class="form-group"><label>Food Type</label><select name="foodType"><option value="Veg" ${restaurant.foodType=='Veg'?'selected':''}>🥦 Vegetarian Only</option><option value="Non-Veg" ${restaurant.foodType=='Non-Veg'?'selected':''}>🍗 Non-Vegetarian</option><option value="Both" ${restaurant.foodType=='Both'?'selected':''}>🌿 Both</option></select></div>
          <div class="form-group"><label>Health Category</label><input type="text" name="healthCategory" value="${restaurant.healthCategory}" placeholder="Organic, Low-Calorie, Diabetic-Friendly"></div>
          <div class="form-group"><label>Suitable For (Condition)</label><select name="suitableFor"><option value="All" ${restaurant.suitableFor=='All'?'selected':''}>All</option><option value="Diabetes" ${restaurant.suitableFor=='Diabetes'?'selected':''}>Diabetes</option><option value="Hypertension" ${restaurant.suitableFor=='Hypertension'?'selected':''}>Hypertension</option><option value="Obesity" ${restaurant.suitableFor=='Obesity'?'selected':''}>Obesity</option><option value="Thyroid" ${restaurant.suitableFor=='Thyroid'?'selected':''}>Thyroid</option></select></div>
          <div class="form-group"><label>Contact</label><input type="text" name="contact" value="${restaurant.contact}" placeholder="99440 01122"></div>
          <div class="form-group"><label>Email</label><input type="email" name="email" value="${restaurant.email}" placeholder="info@restaurant.com"></div>
          <div class="form-group"><label>Rating (0-5)</label><input type="number" step="0.1" min="0" max="5" name="rating" value="${restaurant.rating}" placeholder="4.7"></div>
          <div class="form-group"><label>Opening Hours</label><input type="text" name="openingHours" value="${restaurant.openingHours}" placeholder="8 AM - 10 PM"></div>
          <div class="form-group"><label>Website Link</label><input type="url" name="websiteLink" value="${restaurant.websiteLink}" placeholder="https://restaurantwebsite.com"></div>
          <div class="form-group">
            <label>Restaurant Image (JPG / PNG, max 5MB)</label>
            <input type="file" name="imageFile" accept="image/*" onchange="previewImg(this,'restImgPrev')" style="padding:8px 14px;cursor:pointer;">
            <c:if test="${restaurant.restaurantId != 0 and not empty restaurant.imageName}">
              <div style="margin-top:8px;display:flex;align-items:center;gap:10px;">
                <img id="restImgPrev" src="${pageContext.request.contextPath}/admin/restaurant/image/${restaurant.restaurantId}" style="width:80px;height:56px;object-fit:cover;border-radius:8px;border:1px solid #d1e8dc;">
                <span style="font-size:11px;color:#6b7c73;">Current: ${restaurant.imageName}</span>
              </div>
            </c:if>
            <c:if test="${restaurant.restaurantId == 0 or empty restaurant.imageName}">
              <img id="restImgPrev" src="" style="display:none;width:80px;height:56px;object-fit:cover;border-radius:8px;margin-top:8px;border:1px solid #d1e8dc;">
            </c:if>
          </div>
          <div class="form-group" style="grid-column:1/-1"><label>Description</label><textarea name="description" placeholder="Brief description...">${restaurant.description}</textarea></div>
        </div>
        <div style="margin-top:18px;display:flex;gap:10px;">
          <button type="submit" class="btn-save">💾 Save Restaurant</button>
          <c:if test="${restaurant.restaurantId != 0}"><a href="${pageContext.request.contextPath}/admin/restaurants" style="color:#6b7c73;font-size:13px;text-decoration:none;">Cancel</a></c:if>
        </div>
      </form>
    </div>
    <table class="data-table">
      <tr><th>#</th><th>Name</th><th>Location</th><th>Food Type</th><th>Category</th><th>Rating</th><th>Actions</th></tr>
      <c:forEach var="r" items="${restaurants}" varStatus="s">
      <tr>
        <td>${s.count}</td>
        <td><strong>${r.restaurantName}</strong></td>
        <td>${r.location}</td>
        <td>${r.foodType}</td>
        <td><span style="font-size:11px;color:#b45309;">${r.healthCategory}</span></td>
        <td><span class="stars">★</span> ${r.rating}</td>
        <td>
          <a href="${pageContext.request.contextPath}/admin/restaurants/edit/${r.restaurantId}" class="btn-edit">✏️ Edit</a>
          <a href="${pageContext.request.contextPath}/admin/restaurants/delete/${r.restaurantId}" class="btn-del" onclick="return confirm('Delete?')">🗑️ Del</a>
        </td>
      </tr>
      </c:forEach>
    </table>
  </div>
</div>
<script>function previewImg(input,previewId){const f=input.files[0];if(!f)return;const r=new FileReader();r.onload=e=>{const img=document.getElementById(previewId);img.src=e.target.result;img.style.display="block";};r.readAsDataURL(f);}</script></body></html>
