<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width,initial-scale=1.0">
<link rel="icon" href="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 64 64'><rect width='64' height='64' rx='14' fill='%231a7a4a'/><text y='46' x='8' font-size='42'>🩺</text></svg>">
<title>Food Plan | HealthCare+</title>
<link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@600;700&family=DM+Sans:wght@300;400;500;600&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<style>
*{margin:0;padding:0;box-sizing:border-box;}
body{font-family:'DM Sans',sans-serif;background:#f4f9f6;color:#1e3a2a;animation:fadeIn 0.4s ease;}
@keyframes fadeIn{from{opacity:0;transform:translateY(6px)}to{opacity:1;transform:translateY(0)}}

/* ── Hero ── */
.page-hero{background:linear-gradient(135deg,#0d3d24,#1a7a4a);border-radius:20px;padding:26px 30px;margin-bottom:22px;display:flex;align-items:center;justify-content:space-between;gap:16px;flex-wrap:wrap;}
.page-hero h2{font-family:'Playfair Display',serif;color:#fff;font-size:24px;margin-bottom:5px;}
.page-hero p{color:rgba(255,255,255,0.65);font-size:13px;}
.hero-right{display:flex;gap:10px;align-items:center;flex-wrap:wrap;}
.hero-badge{background:rgba(46,204,113,0.15);border:1px solid rgba(46,204,113,0.3);border-radius:12px;padding:12px 18px;text-align:center;min-width:90px;}
.hero-badge .val{font-size:18px;font-weight:700;color:#2ecc71;font-family:'Playfair Display',serif;}
.hero-badge .lbl{font-size:10px;color:rgba(255,255,255,0.55);text-transform:uppercase;}
.refresh-btn{background:rgba(255,255,255,0.12);border:1.5px solid rgba(255,255,255,0.3);color:#fff;padding:10px 18px;border-radius:12px;cursor:pointer;font-family:'DM Sans',sans-serif;font-size:13px;font-weight:600;display:flex;align-items:center;gap:8px;transition:all 0.2s;text-decoration:none;}
.refresh-btn:hover{background:rgba(255,255,255,0.22);}

/* ── Today Plan Banner ── */
.today-plan{background:#fff;border-radius:18px;padding:24px;border:1px solid #e5efe8;margin-bottom:22px;}
.plan-header{display:flex;align-items:center;justify-content:space-between;margin-bottom:18px;flex-wrap:wrap;gap:10px;}
.plan-title{font-family:'Playfair Display',serif;font-size:19px;color:#0d1f17;}
.plan-date{font-size:12px;color:#9ab5a5;background:#f4f9f6;padding:5px 12px;border-radius:20px;}
.plan-nutrition{display:grid;grid-template-columns:repeat(4,1fr);gap:10px;margin-bottom:20px;}
.pn-item{background:linear-gradient(135deg,#f4f9f6,#e8f8f0);border-radius:12px;padding:14px 10px;text-align:center;border:1px solid #d4edda;}
.pn-val{font-size:22px;font-weight:700;color:#0d1f17;font-family:'Playfair Display',serif;}
.pn-unit{font-size:10px;color:#6b7c73;font-weight:600;}
.pn-lbl{font-size:10px;color:#9ab5a5;text-transform:uppercase;letter-spacing:0.5px;margin-top:2px;}
.plan-meals{display:grid;grid-template-columns:repeat(auto-fill,minmax(220px,1fr));gap:14px;}
.plan-meal-card{background:#f8fdf9;border:1.5px solid #d4edda;border-radius:14px;padding:16px;position:relative;}
.pmc-meal-badge{position:absolute;top:12px;right:12px;font-size:9px;font-weight:700;padding:3px 8px;border-radius:20px;text-transform:uppercase;letter-spacing:0.5px;}
.badge-breakfast{background:#fff3cd;color:#856404;}
.badge-lunch{background:#d1ecf1;color:#0c5460;}
.badge-dinner{background:#d6d8f7;color:#383d8e;}
.badge-snack{background:#f8d7da;color:#721c24;}
.pmc-emoji{font-size:32px;margin-bottom:8px;display:block;}
.pmc-name{font-size:13px;font-weight:700;color:#0d1f17;margin-bottom:5px;}
.pmc-serving{font-size:12px;color:#1a7a4a;font-weight:600;margin-bottom:8px;display:flex;align-items:center;gap:4px;}
.pmc-macros{display:flex;gap:6px;flex-wrap:wrap;}
.pmc-macro{font-size:10px;padding:2px 7px;border-radius:6px;font-weight:600;}
.m-cal{background:#e8f8f0;color:#1a7a4a;}
.m-pro{background:#e8f0f8;color:#1a4a7a;}
.m-carb{background:#fff3cd;color:#856404;}
.m-fat{background:#fef3e8;color:#b45309;}
.pmc-priority{font-size:9px;font-weight:700;margin-top:8px;display:flex;align-items:center;gap:4px;}
.priority-prof{color:#7a1ab4;}
.priority-cond{color:#c0392b;}
.priority-gen{color:#6b7c73;}

/* ── Tabs ── */
.meal-tabs{display:flex;gap:8px;margin-bottom:20px;background:#fff;padding:6px;border-radius:14px;border:1px solid #e5efe8;width:fit-content;flex-wrap:wrap;}
.tab-btn{padding:9px 20px;border-radius:10px;border:none;background:transparent;cursor:pointer;font-family:'DM Sans',sans-serif;font-size:13px;font-weight:600;color:#6b7c73;transition:all 0.2s;display:flex;align-items:center;gap:6px;}
.tab-btn.active{background:linear-gradient(135deg,#1a7a4a,#2ecc71);color:#fff;box-shadow:0 4px 14px rgba(46,204,113,0.3);}
.tab-content{display:none;}.tab-content.active{display:block;}

/* ── Food Cards ── */
.food-grid{display:grid;grid-template-columns:repeat(auto-fill,minmax(270px,1fr));gap:18px;}
.food-card{background:#fff;border-radius:18px;padding:20px;border:1px solid #e5efe8;transition:all 0.25s;position:relative;overflow:hidden;}
.food-card:hover{transform:translateY(-4px);box-shadow:0 12px 36px rgba(26,122,74,0.12);}
.food-card::before{content:'';position:absolute;top:0;left:0;right:0;height:4px;}
.food-card.prof-match::before{background:linear-gradient(90deg,#9b59b6,#e056fd);}
.food-card.cond-match::before{background:linear-gradient(90deg,#e74c3c,#fd79a8);}
.food-card.gen-match::before{background:linear-gradient(90deg,#1a7a4a,#2ecc71);}
.fc-top{display:flex;align-items:flex-start;justify-content:space-between;margin-bottom:10px;}
.fc-emoji{font-size:36px;}
.fc-cal-chip{background:linear-gradient(135deg,#1a7a4a,#2ecc71);color:#fff;font-size:11px;font-weight:700;padding:4px 10px;border-radius:20px;}
.fc-name{font-size:14px;font-weight:700;color:#0d1f17;margin-bottom:4px;}
.fc-desc{font-size:11px;color:#6b7c73;margin-bottom:12px;line-height:1.6;display:-webkit-box;-webkit-line-clamp:2;-webkit-box-orient:vertical;overflow:hidden;}

/* ── Serving Size Section ── */
.serving-box{background:#f0faf5;border:1.5px solid #b8e6cc;border-radius:10px;padding:10px 12px;margin-bottom:12px;}
.serving-title{font-size:10px;font-weight:700;color:#1a7a4a;text-transform:uppercase;letter-spacing:0.5px;margin-bottom:6px;}
.serving-row{display:flex;align-items:center;gap:8px;flex-wrap:wrap;}
.serving-display{font-size:15px;font-weight:700;color:#0d1f17;}
.serving-unit-lbl{font-size:11px;color:#6b7c73;}
.serving-adjust{display:flex;align-items:center;gap:6px;margin-top:6px;}
.srv-btn{width:26px;height:26px;border-radius:7px;border:1.5px solid #b8e6cc;background:#fff;color:#1a7a4a;cursor:pointer;font-size:14px;font-weight:700;display:flex;align-items:center;justify-content:center;transition:all 0.15s;}
.srv-btn:hover{background:#1a7a4a;color:#fff;}
.srv-input{width:55px;padding:4px 6px;border:1.5px solid #b8e6cc;border-radius:7px;font-family:'DM Sans',sans-serif;font-size:13px;font-weight:600;text-align:center;color:#0d1f17;background:#fff;}
.srv-unit-select{padding:4px 8px;border:1.5px solid #b8e6cc;border-radius:7px;font-family:'DM Sans',sans-serif;font-size:11px;background:#fff;color:#0d1f17;cursor:pointer;}
.srv-live{font-size:10px;color:#9ab5a5;margin-top:4px;}

.fc-nutrition{display:grid;grid-template-columns:repeat(4,1fr);gap:5px;margin-bottom:10px;}
.fc-nut{background:#f8fdf9;border-radius:7px;padding:6px 3px;text-align:center;}
.fc-nut .nv{font-size:12px;font-weight:700;color:#0d1f17;}
.fc-nut .nl{font-size:8px;color:#9ab5a5;text-transform:uppercase;}
.fc-badges{display:flex;gap:5px;flex-wrap:wrap;margin-bottom:10px;}
.badge{font-size:9px;font-weight:700;padding:3px 7px;border-radius:5px;}
.badge-veg{background:#e8f8f0;color:#1a7a4a;}
.badge-nonveg{background:#fef3e8;color:#b45309;}
.badge-meal{background:#e8f0f8;color:#1a4a7a;}
.badge-prof{background:#f3e8fe;color:#7a1ab4;}
.badge-cond{background:#fde8e8;color:#b41a1a;}
.add-to-log-btn{width:100%;padding:9px;background:linear-gradient(135deg,#1a7a4a,#2ecc71);color:#fff;border:none;border-radius:10px;font-family:'DM Sans',sans-serif;font-size:12px;font-weight:600;cursor:pointer;display:flex;align-items:center;justify-content:center;gap:6px;transition:all 0.2s;}
.add-to-log-btn:hover{transform:translateY(-1px);box-shadow:0 4px 14px rgba(46,204,113,0.35);}
.priority-row{display:flex;align-items:center;gap:5px;margin-bottom:8px;}
.pr-tag{font-size:9px;font-weight:700;padding:2px 7px;border-radius:4px;}
.pr-prof{background:#f3e8fe;color:#7a1ab4;}
.pr-cond{background:#fde8e8;color:#b41a1a;}
.pr-gen{background:#f4f9f6;color:#6b7c73;}
.empty-state{text-align:center;padding:60px;color:#9ab5a5;grid-column:1/-1;}
.empty-state i{font-size:48px;margin-bottom:16px;display:block;}

/* Toast */
.toast{position:fixed;top:20px;right:20px;background:#0d3d24;color:#fff;padding:12px 20px;border-radius:12px;font-size:13px;font-weight:600;z-index:9999;opacity:0;transition:opacity 0.3s;box-shadow:0 8px 24px rgba(0,0,0,0.2);}
.toast.show{opacity:1;}
</style>
</head>
<body>
<c:set var="currentPage" value="food"/>
<%@ include file="navbar.jsp" %>
<div id="toast" class="toast">✓ <span id="toastMsg"></span></div>

<div class="main-content">
  <div class="topbar">
    <div class="topbar-title">🥗 Food Plan</div>
    <div class="topbar-right"><span style="font-size:13px;color:#6b7c73;">${user.fullName}</span></div>
  </div>
  <div class="page-content">

    <!-- Hero -->
    <div class="page-hero">
      <div>
        <h2>🥗 Your Daily Food Plan</h2>
        <p>Personalized for: <strong style="color:#2ecc71;">${user.healthCondition}</strong>
           &nbsp;·&nbsp; <strong style="color:#2ecc71;">${user.profession}</strong>
           &nbsp;·&nbsp; <strong style="color:#2ecc71;">${user.foodPreference}</strong>
           &nbsp;·&nbsp; Today: <strong style="color:#2ecc71;">${dayLabel}</strong></p>
      </div>
      <div class="hero-right">
        <div class="hero-badge"><div class="val">${user.bmi}</div><div class="lbl">BMI</div></div>
        <div class="hero-badge"><div class="val">${planCalories}</div><div class="lbl">Plan kcal</div></div>
        <a href="${pageContext.request.contextPath}/food/recommendations?seed=${currentSeed}" class="refresh-btn">
          &#8635; New Plan
        </a>
      </div>
    </div>

    <!-- Today's Plan Summary -->
    <div class="today-plan">
      <div class="plan-header">
        <div class="plan-title">📋 Today's Recommended Plan</div>
        <div class="plan-date">📅 ${dayLabel}</div>
      </div>

      <!-- Plan Nutrition Totals -->
      <div class="plan-nutrition">
        <div class="pn-item">
          <div class="pn-val">${planCalories}</div>
          <div class="pn-unit">kcal</div>
          <div class="pn-lbl">Total Calories</div>
        </div>
        <div class="pn-item">
          <div class="pn-val">${planProtein}</div>
          <div class="pn-unit">g</div>
          <div class="pn-lbl">Protein</div>
        </div>
        <div class="pn-item">
          <div class="pn-val">${planCarbs}</div>
          <div class="pn-unit">g</div>
          <div class="pn-lbl">Carbs</div>
        </div>
        <div class="pn-item">
          <div class="pn-val">${planFat}</div>
          <div class="pn-unit">g</div>
          <div class="pn-lbl">Fat</div>
        </div>
      </div>

      <!-- Today's 4 meals -->
      <div class="plan-meals">
        <c:forEach var="f" items="${todayPlan}">
          <div class="plan-meal-card">
            <span class="pmc-meal-badge badge-${f.mealType.toLowerCase()}">${f.mealType}</span>
            <span class="pmc-emoji"><c:choose><c:when test="${f.category == 'Veg'}">&#x1F957;</c:when><c:otherwise>&#x1F357;</c:otherwise></c:choose></span>
            <div class="pmc-name">${f.foodName}</div>
            <div class="pmc-serving">
              &#9878;
              <c:choose>
                <c:when test="${not empty f.servingSize}">${f.servingSize}</c:when>
                <c:otherwise>1 serving</c:otherwise>
              </c:choose>
            </div>
            <div class="pmc-macros">
              <span class="pmc-macro m-cal">${f.calories} kcal</span>
              <span class="pmc-macro m-pro">P: ${f.protein}g</span>
              <span class="pmc-macro m-carb">C: ${f.carbohydrates}g</span>
              <span class="pmc-macro m-fat">F: ${f.fat}g</span>
            </div>
            <div class="pmc-priority" style="margin-top:10px;">
              <c:choose>
                <c:when test="${f.suitableProfession != 'All' and f.suitableFor != 'All'}">
                  <span style="font-size:9px;background:#f3e8fe;color:#7a1ab4;padding:2px 7px;border-radius:4px;font-weight:700;">⭐ Prof + Condition Match</span>
                </c:when>
                <c:when test="${f.suitableProfession != 'All'}">
                  <span style="font-size:9px;background:#f3e8fe;color:#7a1ab4;padding:2px 7px;border-radius:4px;font-weight:700;">👔 Profession Match</span>
                </c:when>
                <c:when test="${f.suitableFor != 'All'}">
                  <span style="font-size:9px;background:#fde8e8;color:#b41a1a;padding:2px 7px;border-radius:4px;font-weight:700;">🏥 Condition Match</span>
                </c:when>
                <c:otherwise>
                  <span style="font-size:9px;background:#f4f9f6;color:#6b7c73;padding:2px 7px;border-radius:4px;font-weight:700;">✓ General Healthy</span>
                </c:otherwise>
              </c:choose>
            </div>
          </div>
        </c:forEach>
      </div>
    </div>

    <!-- Meal Tabs -->
    <div class="meal-tabs">
      <button class="tab-btn active" onclick="showTab('all',this)">🍽️ All</button>
      <button class="tab-btn" onclick="showTab('breakfast',this)">🌅 Breakfast</button>
      <button class="tab-btn" onclick="showTab('lunch',this)">☀️ Lunch</button>
      <button class="tab-btn" onclick="showTab('dinner',this)">🌙 Dinner</button>
      <button class="tab-btn" onclick="showTab('snack',this)">🍎 Snacks</button>
    </div>

    <!-- ALL tab -->
    <div id="tab-all" class="tab-content active">
      <div class="food-grid">
        <c:if test="${empty allFoods}">
          <div class="empty-state"><i class="fas fa-utensils"></i>No foods found for your profile.</div>
        </c:if>
        <c:forEach var="f" items="${allFoods}">
          <%@ include file="food-card-fragment.jsp" %>
        </c:forEach>
      </div>
    </div>

    <!-- Breakfast tab -->
    <div id="tab-breakfast" class="tab-content">
      <div class="food-grid">
        <c:if test="${empty breakfast}"><div class="empty-state"><i class="fas fa-sun"></i>No breakfast items found.</div></c:if>
        <c:forEach var="f" items="${breakfast}"><%@ include file="food-card-fragment.jsp" %></c:forEach>
      </div>
    </div>

    <!-- Lunch tab -->
    <div id="tab-lunch" class="tab-content">
      <div class="food-grid">
        <c:if test="${empty lunch}"><div class="empty-state"><i class="fas fa-sun"></i>No lunch items found.</div></c:if>
        <c:forEach var="f" items="${lunch}"><%@ include file="food-card-fragment.jsp" %></c:forEach>
      </div>
    </div>

    <!-- Dinner tab -->
    <div id="tab-dinner" class="tab-content">
      <div class="food-grid">
        <c:if test="${empty dinner}"><div class="empty-state"><i class="fas fa-moon"></i>No dinner items found.</div></c:if>
        <c:forEach var="f" items="${dinner}"><%@ include file="food-card-fragment.jsp" %></c:forEach>
      </div>
    </div>

    <!-- Snack tab -->
    <div id="tab-snack" class="tab-content">
      <div class="food-grid">
        <c:if test="${empty snack}"><div class="empty-state"><i class="fas fa-apple-alt"></i>No snack items found.</div></c:if>
        <c:forEach var="f" items="${snack}"><%@ include file="food-card-fragment.jsp" %></c:forEach>
      </div>
    </div>

  </div>
</div>

<script>
const CTX = '${pageContext.request.contextPath}';

function showTab(name, btn) {
  document.querySelectorAll('.tab-content').forEach(t => t.classList.remove('active'));
  document.querySelectorAll('.tab-btn').forEach(b => b.classList.remove('active'));
  document.getElementById('tab-' + name).classList.add('active');
  btn.classList.add('active');
}

// Serving size calculator — called from each food card
function updateServing(cardId, baseCalories, baseProtein, baseCarbs, baseFat, baseQty) {
  const qtyInput = document.getElementById('srv_qty_' + cardId);
  const qty = parseFloat(qtyInput.value) || baseQty;
  const ratio = qty / baseQty;

  document.getElementById('srv_kcal_' + cardId).textContent = Math.round(baseCalories * ratio);
  document.getElementById('srv_pro_' + cardId).textContent = Math.round(baseProtein  * ratio);
  document.getElementById('srv_carb_' + cardId).textContent= Math.round(baseCarbs    * ratio);
  document.getElementById('srv_fat_' + cardId).textContent = Math.round(baseFat      * ratio);

  const liveEl = document.getElementById('srv_live_' + cardId);
  if (liveEl) liveEl.textContent = Math.round(baseCalories * ratio) + ' kcal for this serving';
}

function adjustServing(cardId, delta, baseCalories, baseProtein, baseCarbs, baseFat, baseQty) {
  const input = document.getElementById('srv_qty_' + cardId);
  let val = parseFloat(input.value) || baseQty;
  val = Math.max(0.25, parseFloat((val + delta).toFixed(2)));
  input.value = val;
  updateServing(cardId, baseCalories, baseProtein, baseCarbs, baseFat, baseQty);
}

function addToCalorieLog(cardId, foodName, mealType) {
  const qtyInput   = document.getElementById('srv_qty_' + cardId);
  const unitSelect = document.getElementById('srv_unit_' + cardId);
  const calEl      = document.getElementById('srv_kcal_' + cardId);
  const proEl      = document.getElementById('srv_pro_' + cardId);
  const carbEl     = document.getElementById('srv_carb_' + cardId);
  const fatEl      = document.getElementById('srv_fat_' + cardId);

  const qty  = qtyInput  ? qtyInput.value  : '1';
  const unit = unitSelect? unitSelect.value : 'serving';
  const cal  = calEl  ? parseFloat(calEl.textContent)  : 0;
  const pro  = proEl  ? parseFloat(proEl.textContent)  : 0;
  const carb = carbEl ? parseFloat(carbEl.textContent) : 0;
  const fat  = fatEl  ? parseFloat(fatEl.textContent)  : 0;

  const displayName = foodName + ' (' + qty + ' ' + unit + ')';

  const params = new URLSearchParams({
    foodName: displayName,
    calories: cal, protein: pro, carbohydrates: carb, fat: fat, mealType: mealType
  });

  fetch(CTX + '/calorie-tracker/add', {method:'POST', body: params})
    .then(r => r.json())
    .then(data => {
      if (data.success) showToast('Added ' + foodName + ' (' + cal + ' kcal) to your log!');
      else showToast('Could not add — please try again', true);
    }).catch(() => showToast('Network error', true));
}

function showToast(msg, isError) {
  const t = document.getElementById('toast');
  t.style.background = isError ? '#c0392b' : '#0d3d24';
  document.getElementById('toastMsg').textContent = msg;
  t.classList.add('show');
  setTimeout(() => t.classList.remove('show'), 3500);
}
</script>
</body>
</html>
