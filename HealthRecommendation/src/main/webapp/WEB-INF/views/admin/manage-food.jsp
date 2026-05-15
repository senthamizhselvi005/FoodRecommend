<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<%@ taglib prefix="fn" uri="jakarta.tags.functions"%>
<!DOCTYPE html><html lang="en"><head><meta charset="UTF-8">
<link rel="icon" href="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 64 64'><rect width='64' height='64' rx='14' fill='%231a3a7a'/><text y='46' x='8' font-size='42'>🛡️</text></svg>"><meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Manage Food | Admin</title>
<style>
*{margin:0;padding:0;box-sizing:border-box;}body{font-family:"DM Sans",sans-serif;background:#f0f4f8;}
.toolbar{display:flex;align-items:center;justify-content:space-between;margin-bottom:20px;}
.toolbar h3{font-family:"Playfair Display",serif;font-size:18px;color:#0d1f17;}
.btn-add{padding:10px 20px;background:linear-gradient(135deg,#1a7a4a,#2ecc71);color:#fff;border:none;border-radius:10px;font-family:"DM Sans",sans-serif;font-size:13px;font-weight:700;cursor:pointer;display:inline-flex;align-items:center;gap:8px;text-decoration:none;transition:all 0.2s;}
.btn-add:hover{transform:translateY(-1px);box-shadow:0 6px 16px rgba(46,204,113,0.3);}
.data-table{width:100%;border-collapse:collapse;background:#fff;border-radius:16px;overflow:hidden;border:1px solid #e2e8f0;}
.data-table th{font-size:11px;font-weight:700;color:#9ab5a5;text-transform:uppercase;letter-spacing:1px;padding:14px 16px;text-align:left;background:#fafffe;border-bottom:2px solid #e5efe8;}
.data-table td{padding:12px 16px;font-size:13px;color:#2e4a3a;border-bottom:1px solid #f4f8f5;}
.data-table tr:last-child td{border-bottom:none;}
.data-table tr:hover td{background:#f8fdf9;}
.btn-edit{padding:6px 12px;background:#e8f0f8;color:#1a4a7a;border:none;border-radius:8px;font-size:12px;font-weight:600;cursor:pointer;text-decoration:none;margin-right:6px;transition:all 0.2s;}
.btn-edit:hover{background:#c8d8f0;}
.btn-del{padding:6px 12px;background:#fef2f2;color:#b91c1c;border:none;border-radius:8px;font-size:12px;font-weight:600;cursor:pointer;text-decoration:none;transition:all 0.2s;}
.btn-del:hover{background:#fecaca;}
.form-card{background:#fff;border-radius:16px;padding:28px;border:1px solid #e2e8f0;margin-bottom:24px;}
.form-card h4{font-family:"Playfair Display",serif;font-size:16px;color:#0d1f17;margin-bottom:20px;padding-bottom:12px;border-bottom:2px solid #e5efe8;}
.form-grid{display:grid;grid-template-columns:1fr 1fr;gap:16px;}
.form-group{margin-bottom:0;}
.form-group.full{grid-column:1/-1;}
.form-group label{display:block;font-size:11px;font-weight:700;color:#6b7c73;text-transform:uppercase;letter-spacing:1.2px;margin-bottom:7px;}
input,select,textarea{width:100%;padding:11px 14px;border:1.5px solid #d1e8dc;border-radius:10px;font-family:"DM Sans",sans-serif;font-size:13px;color:#1e3a2a;background:#fafffe;outline:none;transition:all 0.2s;}
input:focus,select:focus,textarea:focus{border-color:#2ecc71;box-shadow:0 0 0 3px rgba(46,204,113,0.08);}
textarea{height:80px;resize:vertical;}
.btn-save{padding:11px 28px;background:linear-gradient(135deg,#1a7a4a,#2ecc71);color:#fff;border:none;border-radius:10px;font-family:"DM Sans",sans-serif;font-size:13px;font-weight:700;cursor:pointer;transition:all 0.2s;}
.btn-save:hover{transform:translateY(-1px);box-shadow:0 6px 16px rgba(46,204,113,0.3);}
.alert{padding:12px 16px;border-radius:10px;margin-bottom:18px;font-size:13px;display:flex;align-items:center;gap:8px;}
.alert-success{background:#f0fdf4;color:#1a7a4a;border:1px solid #bbf7d0;}
.badge-veg{background:#e8f8f0;color:#1a7a4a;font-size:10px;font-weight:700;padding:3px 8px;border-radius:6px;}
.badge-nonveg{background:#fef3e8;color:#b45309;font-size:10px;font-weight:700;padding:3px 8px;border-radius:6px;}
.stars{color:#f39c12;font-size:11px;}
</style>
</head><body>
<c:set var="adminPage" value="food"/>
<%@ include file="admin-navbar.jsp" %>
<div class="admin-main">
  <div class="admin-topbar"><div class="admin-topbar-title">🥗 Manage Food Items</div><div class="admin-badge-green"><i class="fas fa-utensils"></i> Food Database</div></div>
  <div class="admin-page-content">
    <c:if test="${not empty success}"><div class="alert alert-success"><i class="fas fa-check-circle"></i>${success}</div></c:if>
    <div class="form-card">
      <h4><c:choose><c:when test="${food.foodId != 0}">✏️ Edit Food Item</c:when><c:otherwise>➕ Add New Food Item</c:otherwise></c:choose></h4>
      <form method="post" action="${pageContext.request.contextPath}/admin/food/save" enctype="multipart/form-data">
        <input type="hidden" name="foodId" value="${food.foodId}"/>
        <div class="form-grid">
          <div class="form-group"><label>Food Name *</label><input type="text" name="foodName" value="${food.foodName}" placeholder="e.g. Oatmeal with Berries" required></div>
          <div class="form-group"><label>Category</label><select name="category"><option value="Veg" ${food.category=='Veg'?'selected':''}>🥦 Vegetarian</option><option value="Non-Veg" ${food.category=='Non-Veg'?'selected':''}>🍗 Non-Vegetarian</option></select></div>
          <div class="form-group"><label>Meal Type</label><select name="mealType"><option value="Breakfast" ${food.mealType=='Breakfast'?'selected':''}>🌅 Breakfast</option><option value="Lunch" ${food.mealType=='Lunch'?'selected':''}>☀️ Lunch</option><option value="Dinner" ${food.mealType=='Dinner'?'selected':''}>🌙 Dinner</option><option value="Snack" ${food.mealType=='Snack'?'selected':''}>🍎 Snack</option></select></div>
          <div class="form-group"><label>Suitable For (Health Condition)</label><select name="suitableFor"><option value="All" ${food.suitableFor=='All'?'selected':''}>All Conditions</option><option value="Diabetes" ${food.suitableFor=='Diabetes'?'selected':''}>Diabetes</option><option value="Hypertension" ${food.suitableFor=='Hypertension'?'selected':''}>Hypertension</option><option value="Obesity" ${food.suitableFor=='Obesity'?'selected':''}>Obesity</option><option value="Thyroid" ${food.suitableFor=='Thyroid'?'selected':''}>Thyroid</option></select></div>
          <div class="form-group"><label>Calories (kcal)</label><input type="number" name="calories" value="${food.calories}" placeholder="320"></div>
          <div class="form-group"><label>Protein (g)</label><input type="number" step="0.1" name="protein" value="${food.protein}" placeholder="12"></div>
          <div class="form-group"><label>Carbohydrates (g)</label><input type="number" step="0.1" name="carbohydrates" value="${food.carbohydrates}" placeholder="54"></div>
          <div class="form-group"><label>Fat (g)</label><input type="number" step="0.1" name="fat" value="${food.fat}" placeholder="6"></div>
          <div class="form-group"><label>Suitable Profession</label><input type="text" name="suitableProfession" value="${food.suitableProfession}" placeholder="All / Software Engineer / Athlete"></div>
          <div class="form-group">
            <label>Food Image (JPG / PNG, max 5MB)</label>
            <input type="file" name="imageFile" accept="image/*" onchange="previewImg(this,'foodImgPrev')" style="padding:8px 14px;cursor:pointer;">
            <c:if test="${food.foodId != 0 and not empty food.imageName}">
              <div style="margin-top:8px;display:flex;align-items:center;gap:10px;">
                <img id="foodImgPrev" src="${pageContext.request.contextPath}/admin/food/image/${food.foodId}" style="width:64px;height:64px;object-fit:cover;border-radius:8px;border:1px solid #d1e8dc;">
                <span style="font-size:11px;color:#6b7c73;">Current: ${food.imageName}</span>
              </div>
            </c:if>
            <c:if test="${food.foodId == 0 or empty food.imageName}">
              <img id="foodImgPrev" src="" style="display:none;width:64px;height:64px;object-fit:cover;border-radius:8px;margin-top:8px;border:1px solid #d1e8dc;">
            </c:if>
          </div>
          <div class="form-group full"><label>Description</label><textarea name="description" placeholder="Brief description of this food item...">${food.description}</textarea></div>
        </div>
        <div style="margin-top:18px;display:flex;gap:10px;align-items:center;">
          <button type="submit" class="btn-save">💾 Save Food Item</button>
          <c:if test="${food.foodId != 0}"><a href="${pageContext.request.contextPath}/admin/food" style="color:#6b7c73;font-size:13px;text-decoration:none;">Cancel</a></c:if>
        </div>
      </form>
    </div>
    <div class="toolbar"><h3>All Food Items (Total: ${fn:length(foods)})</h3></div>
    <table class="data-table">
      <tr><th>#</th><th>Food Name</th><th>Category</th><th>Meal</th><th>Suitable For</th><th>Cal</th><th>P/C/F</th><th>Actions</th></tr>
      <c:forEach var="f" items="${foods}" varStatus="s">
      <tr>
        <td>${s.count}</td>
        <td><strong>${f.foodName}</strong></td>
        <td><span class="${f.category=='Veg'?'badge-veg':'badge-nonveg'}">${f.category}</span></td>
        <td>${f.mealType}</td>
        <td>${f.suitableFor}</td>
        <td><strong>${f.calories}</strong> kcal</td>
        <td style="font-size:11px;color:#6b7c73;">${f.protein}g / ${f.carbohydrates}g / ${f.fat}g</td>
        <td>
          <a href="${pageContext.request.contextPath}/admin/food/edit/${f.foodId}" class="btn-edit">✏️ Edit</a>
          <a href="${pageContext.request.contextPath}/admin/food/delete/${f.foodId}" class="btn-del" onclick="return confirm('Delete this food item?')">🗑️ Del</a>
        </td>
      </tr>
      </c:forEach>
    </table>
  </div>
</div>
<script>function previewImg(input,previewId){const f=input.files[0];if(!f)return;const r=new FileReader();r.onload=e=>{const img=document.getElementById(previewId);img.src=e.target.result;img.style.display="block";};r.readAsDataURL(f);}</script></body></html>
