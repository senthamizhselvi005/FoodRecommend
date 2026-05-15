<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<link rel="icon" href="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 64 64'><rect width='64' height='64' rx='14' fill='%231a7a4a'/><text y='46' x='8' font-size='42'>🩺</text></svg>">
<title>Calorie Tracker | HealthCare+</title>
<link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@600;700&family=DM+Sans:wght@300;400;500;600&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.0/dist/chart.umd.min.js"></script>
<style>
*{margin:0;padding:0;box-sizing:border-box;}
body{font-family:'DM Sans',sans-serif;background:#f4f9f6;color:#1e3a2a;animation:fadeIn 0.4s ease;}
@keyframes fadeIn{from{opacity:0;transform:translateY(6px)}to{opacity:1;transform:translateY(0)}}
.page-hero{background:linear-gradient(135deg,#0d3d24,#1a7a4a);border-radius:20px;padding:24px 28px;margin-bottom:22px;display:flex;align-items:center;justify-content:space-between;}
.page-hero h2{font-family:'Playfair Display',serif;color:#fff;font-size:24px;margin-bottom:5px;}
.page-hero p{color:rgba(255,255,255,0.65);font-size:13px;}
.hero-badges{display:flex;gap:10px;}
.hero-badge{background:rgba(46,204,113,0.15);border:1px solid rgba(46,204,113,0.3);border-radius:12px;padding:12px 18px;text-align:center;}
.hero-badge .val{font-size:20px;font-weight:700;color:#2ecc71;font-family:'Playfair Display',serif;}
.hero-badge .lbl{font-size:10px;color:rgba(255,255,255,0.55);}
.tracker-grid{display:grid;grid-template-columns:1fr 340px;gap:20px;margin-bottom:20px;}
.card{background:#fff;border-radius:16px;padding:22px;border:1px solid #e5efe8;}
.card-title{font-family:'Playfair Display',serif;font-size:17px;color:#0d1f17;margin-bottom:18px;}
.form-row{display:grid;grid-template-columns:1fr 1fr;gap:10px;margin-bottom:12px;}
.form-group{display:flex;flex-direction:column;gap:5px;}
.form-group label{font-size:12px;font-weight:600;color:#6b7c73;}
.form-group input,.form-group select{padding:9px 12px;border:1.5px solid #e0ebe4;border-radius:8px;font-family:'DM Sans',sans-serif;font-size:13px;background:#fff;transition:border 0.2s;}
.form-group input:focus,.form-group select:focus{outline:none;border-color:#1a7a4a;}
.food-name-full{grid-column:1/-1;}
.btn-add{width:100%;padding:11px;background:linear-gradient(135deg,#1a7a4a,#2ecc71);color:#fff;border:none;border-radius:10px;font-family:'DM Sans',sans-serif;font-size:14px;font-weight:600;cursor:pointer;display:flex;align-items:center;justify-content:center;gap:8px;transition:all 0.2s;margin-top:6px;}
.btn-add:hover{transform:translateY(-1px);box-shadow:0 4px 14px rgba(46,204,113,0.35);}
.preset-title{font-size:12px;font-weight:600;color:#6b7c73;margin:14px 0 8px;}
.preset-grid{display:grid;grid-template-columns:1fr 1fr;gap:6px;max-height:240px;overflow-y:auto;}
.preset-item{padding:8px 10px;background:#f8fdf9;border:1.5px solid #e0ebe4;border-radius:8px;cursor:pointer;transition:all 0.15s;text-align:left;}
.preset-item:hover{background:#e8f8f0;border-color:#1a7a4a;}
.preset-item .pname{font-size:12px;font-weight:600;color:#0d1f17;display:block;}
.preset-item .pcal{font-size:10px;color:#9ab5a5;}
.log-day-header{font-size:11px;font-weight:700;color:#6b7c73;letter-spacing:0.5px;margin:14px 0 8px;display:flex;align-items:center;gap:8px;}
.log-day-header::after{content:'';flex:1;height:1px;background:#e5efe8;}
.log-item{display:flex;align-items:center;justify-content:space-between;padding:10px 12px;background:#f8fdf9;border-radius:10px;margin-bottom:6px;border:1px solid #eaf2ec;}
.log-left{display:flex;flex-direction:column;gap:2px;}
.log-name{font-size:13px;font-weight:600;color:#0d1f17;}
.log-meta{font-size:11px;color:#9ab5a5;}
.log-right{display:flex;align-items:center;gap:10px;}
.log-cal{font-size:14px;font-weight:700;color:#1a7a4a;}
.log-del{width:28px;height:28px;border-radius:7px;background:#fff0f0;border:1px solid #f0c0c0;color:#c0392b;cursor:pointer;display:flex;align-items:center;justify-content:center;font-size:12px;transition:all 0.15s;}
.log-del:hover{background:#ffd8d8;}
.empty-log{text-align:center;padding:30px;color:#9ab5a5;font-size:13px;}
.empty-log i{font-size:32px;display:block;margin-bottom:8px;}
.ring-card{text-align:center;padding:22px;}
.ring-wrap{position:relative;width:150px;height:150px;margin:0 auto 16px;}
.ring-wrap svg{transform:rotate(-90deg);}
.ring-center{position:absolute;top:50%;left:50%;transform:translate(-50%,-50%);text-align:center;}
.ring-center .big{font-size:26px;font-weight:700;color:#0d1f17;font-family:'Playfair Display',serif;}
.ring-center .sm{font-size:10px;color:#9ab5a5;text-transform:uppercase;}
.calorie-stats{display:flex;justify-content:space-around;margin-bottom:16px;}
.cs-item{text-align:center;}
.cs-num{font-size:18px;font-weight:700;color:#0d1f17;font-family:'Playfair Display',serif;}
.cs-lbl{font-size:10px;color:#9ab5a5;}
.macro-grid{display:grid;grid-template-columns:repeat(4,1fr);gap:8px;}
.macro-item{background:#f8fdf9;border-radius:10px;padding:10px 6px;text-align:center;}
.macro-item .mv{font-size:16px;font-weight:700;color:#0d1f17;}
.macro-item .ml{font-size:9px;color:#9ab5a5;text-transform:uppercase;}
.macro-bar{height:4px;border-radius:4px;margin-top:6px;}
.chart-card{margin-bottom:20px;}
.chart-wrap{position:relative;height:200px;}
.toast{position:fixed;top:20px;right:20px;background:#0d3d24;color:#fff;padding:12px 20px;border-radius:12px;font-size:13px;font-weight:600;z-index:9999;opacity:0;transition:opacity 0.3s;display:flex;align-items:center;gap:8px;box-shadow:0 8px 24px rgba(0,0,0,0.2);}
.toast.show{opacity:1;}
.toast.error{background:#c0392b;}
</style>
</head>
<body>
<c:set var="currentPage" value="calorie"/>
<%@ include file="navbar.jsp" %>
<div id="toast" class="toast"><i class="fas fa-check-circle"></i><span id="toastMsg"></span></div>

<div class="main-content">
  <div class="topbar">
    <div class="topbar-title">🔥 Calorie Tracker</div>
    <div class="topbar-right"><span style="font-size:13px;color:#6b7c73;">${user.fullName}</span></div>
  </div>
  <div class="page-content">

    <div class="page-hero">
      <div>
        <h2>🔥 Daily Calorie Tracker</h2>
        <p>Log your meals · Track macros · Stay on target for <strong style="color:#2ecc71;">${user.healthCondition}</strong></p>
      </div>
      <div class="hero-badges">
        <div class="hero-badge"><div class="val" id="heroTotal">${todayCalories}</div><div class="lbl">Calories Today</div></div>
        <div class="hero-badge"><div class="val">${targetCalories}</div><div class="lbl">Daily Target</div></div>
      </div>
    </div>

    <!-- Week bar chart -->
    <div class="card chart-card">
      <div class="card-title">📈 This Week's Calorie Trend</div>
      <div class="chart-wrap"><canvas id="weekChart"></canvas></div>
    </div>

    <div class="tracker-grid">

      <!-- LEFT: Add + Log -->
      <div>
        <div class="card" style="margin-bottom:18px;">
          <div class="card-title">➕ Log a Meal</div>
          <div class="form-row">
            <div class="form-group food-name-full">
              <label>Food Name</label>
              <input type="text" id="inp_name" placeholder="e.g. Oatmeal with Berries">
            </div>
          </div>
          <div class="form-row">
            <div class="form-group">
              <label>Calories (kcal)</label>
              <input type="number" id="inp_cal" placeholder="300" min="0">
            </div>
            <div class="form-group">
              <label>Meal Type</label>
              <select id="inp_meal">
                <option value="Breakfast">🌅 Breakfast</option>
                <option value="Lunch">☀️ Lunch</option>
                <option value="Dinner">🌙 Dinner</option>
                <option value="Snack">🍎 Snack</option>
              </select>
            </div>
            <div class="form-group">
              <label>Protein (g)</label>
              <input type="number" id="inp_pro" placeholder="15" min="0" step="0.1">
            </div>
            <div class="form-group">
              <label>Carbs (g)</label>
              <input type="number" id="inp_carb" placeholder="40" min="0" step="0.1">
            </div>
            <div class="form-group" style="grid-column:1/-1">
              <label>Fat (g)</label>
              <input type="number" id="inp_fat" placeholder="8" min="0" step="0.1">
            </div>
          </div>
          <button class="btn-add" onclick="addLog()"><i class="fas fa-plus-circle"></i> Add to Today's Log</button>

          <div class="preset-title">⚡ Quick Add — Tap to Fill</div>
          <div class="preset-grid">
            <div class="preset-item" onclick="fill('Oatmeal with Mixed Berries',320,'Breakfast',12,54,6)"><span class="pname">Oatmeal with Berries</span><span class="pcal">320 kcal · Breakfast</span></div>
            <div class="preset-item" onclick="fill('Idli with Sambar',200,'Breakfast',8,38,2)"><span class="pname">Idli with Sambar</span><span class="pcal">200 kcal · Breakfast</span></div>
            <div class="preset-item" onclick="fill('Boiled Eggs with Toast',280,'Breakfast',18,28,10)"><span class="pname">Eggs with Toast</span><span class="pcal">280 kcal · Breakfast</span></div>
            <div class="preset-item" onclick="fill('Moong Dal Chilla',210,'Breakfast',14,28,5)"><span class="pname">Moong Dal Chilla</span><span class="pcal">210 kcal · Breakfast</span></div>
            <div class="preset-item" onclick="fill('Brown Rice with Dal',380,'Lunch',16,68,4)"><span class="pname">Brown Rice + Dal</span><span class="pcal">380 kcal · Lunch</span></div>
            <div class="preset-item" onclick="fill('Dal Tadka with Roti',340,'Lunch',15,50,8)"><span class="pname">Dal Tadka + Roti</span><span class="pcal">340 kcal · Lunch</span></div>
            <div class="preset-item" onclick="fill('Grilled Chicken Quinoa',420,'Lunch',42,32,10)"><span class="pname">Chicken + Quinoa</span><span class="pcal">420 kcal · Lunch</span></div>
            <div class="preset-item" onclick="fill('Palak Paneer with Roti',360,'Lunch',20,28,18)"><span class="pname">Palak Paneer</span><span class="pcal">360 kcal · Lunch</span></div>
            <div class="preset-item" onclick="fill('Vegetable Khichdi',300,'Dinner',10,52,7)"><span class="pname">Veg Khichdi</span><span class="pcal">300 kcal · Dinner</span></div>
            <div class="preset-item" onclick="fill('Methi Dal',220,'Dinner',13,32,4)"><span class="pname">Methi Dal</span><span class="pcal">220 kcal · Dinner</span></div>
            <div class="preset-item" onclick="fill('Steamed Fish with Veggies',260,'Dinner',32,14,7)"><span class="pname">Steamed Fish</span><span class="pcal">260 kcal · Dinner</span></div>
            <div class="preset-item" onclick="fill('Chicken Clear Soup',120,'Dinner',18,5,3)"><span class="pname">Chicken Soup</span><span class="pcal">120 kcal · Dinner</span></div>
            <div class="preset-item" onclick="fill('Mixed Nuts and Seeds',180,'Snack',6,8,16)"><span class="pname">Mixed Nuts</span><span class="pcal">180 kcal · Snack</span></div>
            <div class="preset-item" onclick="fill('Boiled Moong Sprouts',80,'Snack',8,12,1)"><span class="pname">Moong Sprouts</span><span class="pcal">80 kcal · Snack</span></div>
            <div class="preset-item" onclick="fill('Greek Yogurt with Walnuts',200,'Snack',17,18,7)"><span class="pname">Greek Yogurt</span><span class="pcal">200 kcal · Snack</span></div>
            <div class="preset-item" onclick="fill('Cucumber and Hummus',100,'Snack',5,14,3)"><span class="pname">Cucumber Hummus</span><span class="pcal">100 kcal · Snack</span></div>
          </div>
        </div>

        <!-- Today's Log -->
        <div class="card">
          <div class="card-title">📋 Today's Food Log</div>
          <div id="logContainer">
            <c:choose>
              <c:when test="${not empty todayLogs}">
                <c:set var="lastMeal" value="NONE"/>
                <c:forEach var="log" items="${todayLogs}">
                  <c:if test="${log.mealType != lastMeal}">
                    <div class="log-day-header">${log.mealType}</div>
                    <c:set var="lastMeal" value="${log.mealType}"/>
                  </c:if>
                  <div class="log-item" id="logRow_${log.logId}">
                    <div class="log-left">
                      <span class="log-name">${log.foodName}</span>
                      <span class="log-meta">P: ${log.protein}g &nbsp;·&nbsp; C: ${log.carbohydrates}g &nbsp;·&nbsp; F: ${log.fat}g</span>
                    </div>
                    <div class="log-right">
                      <span class="log-cal">${log.calories} kcal</span>
                      <button class="log-del" onclick="deleteLog(${log.logId})"><i class="fas fa-trash"></i></button>
                    </div>
                  </div>
                </c:forEach>
              </c:when>
              <c:otherwise>
                <div class="empty-log" id="emptyState">
                  <i class="fas fa-utensils"></i>
                  No meals logged today.<br>Add your first meal above!
                </div>
              </c:otherwise>
            </c:choose>
          </div>
        </div>
      </div>

      <!-- RIGHT: Ring + Macros + Tips -->
      <div>
        <div class="card ring-card" style="margin-bottom:18px;">
          <div class="card-title" style="text-align:center;margin-bottom:12px;">Today's Progress</div>
          <div class="ring-wrap">
            <svg width="150" height="150" viewBox="0 0 150 150">
              <circle cx="75" cy="75" r="60" fill="none" stroke="#f0f6f2" stroke-width="14"/>
              <circle cx="75" cy="75" r="60" fill="none" id="ringCircle"
                stroke="${calorieOver ? '#e74c3c' : '#2ecc71'}"
                stroke-width="14"
                stroke-dasharray="377"
                stroke-dashoffset="${ringOffset}"
                stroke-linecap="round"
                style="transition:stroke-dashoffset 1s ease;"/>
            </svg>
            <div class="ring-center">
              <div class="big" id="ringNum">${todayCalories}</div>
              <div class="sm">kcal eaten</div>
            </div>
          </div>

          <div class="calorie-stats">
            <div class="cs-item">
              <div class="cs-num">${targetCalories}</div>
              <div class="cs-lbl">Target</div>
            </div>
            <div class="cs-item">
              <div class="cs-num" id="remainNum">${remaining}</div>
              <div class="cs-lbl">${calorieOver ? 'Over' : 'Remaining'}</div>
            </div>
          </div>

          <!-- Macros — all values from controller, no Math in EL -->
          <div class="macro-grid">
            <div class="macro-item">
              <div class="mv" id="macroP">${macroP}</div>
              <div class="ml">Protein</div>
              <div class="macro-bar" style="background:#e8f8f0;">
                <div id="barP" style="height:100%;width:${barP}%;background:#2ecc71;border-radius:4px;"></div>
              </div>
            </div>
            <div class="macro-item">
              <div class="mv" id="macroC">${macroC}</div>
              <div class="ml">Carbs</div>
              <div class="macro-bar" style="background:#e8f0f8;">
                <div id="barC" style="height:100%;width:${barC}%;background:#3498db;border-radius:4px;"></div>
              </div>
            </div>
            <div class="macro-item">
              <div class="mv" id="macroF">${macroF}</div>
              <div class="ml">Fat</div>
              <div class="macro-bar" style="background:#fef3e8;">
                <div id="barF" style="height:100%;width:${barF}%;background:#f39c12;border-radius:4px;"></div>
              </div>
            </div>
            <div class="macro-item">
              <div class="mv">${todayLogs.size()}</div>
              <div class="ml">Meals</div>
              <div class="macro-bar" style="background:#f3e8fe;">
                <div style="height:100%;width:${barM}%;background:#9b59b6;border-radius:4px;"></div>
              </div>
            </div>
          </div>
        </div>

        <!-- Condition-specific tips -->
        <div class="card" style="padding:18px;">
          <div style="font-weight:600;color:#0d1f17;margin-bottom:10px;font-size:14px;">💡 Tips for ${user.healthCondition}</div>
          <c:choose>
            <c:when test="${user.healthCondition == 'Diabetes'}">
              <p style="font-size:12px;color:#4a6b5a;line-height:1.8;">
                • Eat every 3–4 hours to prevent blood sugar spikes<br>
                • Aim for ${targetCalories} kcal spread across 5–6 small meals<br>
                • Choose high-fiber foods — they slow glucose absorption<br>
                • Avoid skipping meals which can cause dangerous lows
              </p>
            </c:when>
            <c:when test="${user.healthCondition == 'Hypertension'}">
              <p style="font-size:12px;color:#4a6b5a;line-height:1.8;">
                • Keep sodium under 1500mg daily<br>
                • Target ${targetCalories} kcal with DASH diet principles<br>
                • Increase potassium-rich foods (bananas, avocados)<br>
                • Limit processed and packaged foods
              </p>
            </c:when>
            <c:when test="${user.healthCondition == 'Obesity'}">
              <p style="font-size:12px;color:#4a6b5a;line-height:1.8;">
                • Your target ${targetCalories} kcal creates a healthy deficit<br>
                • Eat high-protein foods to preserve muscle<br>
                • Drink water before meals to reduce hunger<br>
                • Never go below 1200 kcal (women) or 1500 kcal (men)
              </p>
            </c:when>
            <c:when test="${user.healthCondition == 'Thyroid'}">
              <p style="font-size:12px;color:#4a6b5a;line-height:1.8;">
                • Thyroid affects metabolism — track calories carefully<br>
                • Eat selenium-rich foods to support thyroid function<br>
                • Space meals evenly throughout the day<br>
                • Take thyroid medication 30–60 min before eating
              </p>
            </c:when>
            <c:otherwise>
              <p style="font-size:12px;color:#4a6b5a;line-height:1.8;">
                • Your daily target is ${targetCalories} kcal<br>
                • Breakfast 25% · Lunch 35% · Dinner 30% · Snacks 10%<br>
                • Drink 8 glasses of water daily<br>
                • Aim for 3 main meals + 2 small snacks
              </p>
            </c:otherwise>
          </c:choose>
        </div>
      </div>
    </div>

  </div><!-- page-content -->
</div><!-- main-content -->

<script>
const CTX_PATH = '${pageContext.request.contextPath}';
let totalCalories = ${todayCalories};
const target = ${targetCalories};
let macroP = ${macroP};
let macroC = ${macroC};
let macroF = ${macroF};

function showToast(msg, isError) {
  const t = document.getElementById('toast');
  document.getElementById('toastMsg').textContent = msg;
  t.className = 'toast show' + (isError ? ' error' : '');
  setTimeout(() => t.className = 'toast', 3000);
}

function fill(name, cal, meal, pro, carb, fat) {
  document.getElementById('inp_name').value = name;
  document.getElementById('inp_cal').value = cal;
  document.getElementById('inp_meal').value = meal;
  document.getElementById('inp_pro').value = pro;
  document.getElementById('inp_carb').value = carb;
  document.getElementById('inp_fat').value = fat;
  document.getElementById('inp_name').scrollIntoView({behavior:'smooth', block:'center'});
}

async function addLog() {
  const name = document.getElementById('inp_name').value.trim();
  const cal  = parseFloat(document.getElementById('inp_cal').value)  || 0;
  const meal = document.getElementById('inp_meal').value;
  const pro  = parseFloat(document.getElementById('inp_pro').value)  || 0;
  const carb = parseFloat(document.getElementById('inp_carb').value) || 0;
  const fat  = parseFloat(document.getElementById('inp_fat').value)  || 0;

  if (!name || cal <= 0) { showToast('Please enter food name and calories!', true); return; }

  const btn = document.querySelector('.btn-add');
  btn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> Adding...';
  btn.disabled = true;

  try {
    const params = new URLSearchParams({foodName:name, calories:cal, protein:pro, carbohydrates:carb, fat:fat, mealType:meal});
    const res  = await fetch(CTX_PATH + '/calorie-tracker/add', {method:'POST', body:params});
    const data = await res.json();
    if (data.success) {
      totalCalories = data.totalCalories;
      macroP += pro; macroC += carb; macroF += fat;
      updateRing(data.totalCalories, data.remaining, data.pct);
      updateMacros();
      appendLogRow({logId:data.logId, foodName:name, mealType:meal, calories:cal, protein:pro, carbohydrates:carb, fat:fat});
      clearForm();
      showToast('✓ ' + name + ' logged (' + cal + ' kcal)');
    }
  } catch(e) { showToast('Network error. Try again.', true); }
  btn.innerHTML = '<i class="fas fa-plus-circle"></i> Add to Today\'s Log';
  btn.disabled = false;
}

function appendLogRow(log) {
  const empty = document.getElementById('emptyState');
  if (empty) empty.remove();
  const container = document.getElementById('logContainer');
  const div = document.createElement('div');
  div.className = 'log-item'; div.id = 'logRow_' + log.logId;
  div.innerHTML =
    '<div class="log-left">' +
    '  <span class="log-name">' + log.foodName + '</span>' +
    '  <span class="log-meta">P: ' + log.protein + 'g &nbsp;·&nbsp; C: ' + log.carbohydrates + 'g &nbsp;·&nbsp; F: ' + log.fat + 'g</span>' +
    '</div>' +
    '<div class="log-right">' +
    '  <span class="log-cal">' + log.calories + ' kcal</span>' +
    '  <button class="log-del" onclick="deleteLog(' + log.logId + ')"><i class="fas fa-trash"></i></button>' +
    '</div>';
  container.appendChild(div);
}

async function deleteLog(id) {
  if (!confirm('Remove this food from today\'s log?')) return;
  try {
    const params = new URLSearchParams({logId:id});
    const res  = await fetch(CTX_PATH + '/calorie-tracker/delete', {method:'POST', body:params});
    const data = await res.json();
    if (data.success) {
      document.getElementById('logRow_' + id)?.remove();
      totalCalories = data.totalCalories;
      updateRing(data.totalCalories, data.remaining, data.pct);
      showToast('Removed from log');
    }
  } catch(e) { showToast('Error removing. Try again.', true); }
}

function updateRing(total, remaining, pct) {
  document.getElementById('ringNum').textContent   = total;
  document.getElementById('heroTotal').textContent = total;
  document.getElementById('remainNum').textContent = Math.abs(remaining);
  const offset = 377 - (377 * Math.min(100, pct) / 100);
  const circle = document.getElementById('ringCircle');
  circle.setAttribute('stroke-dashoffset', offset);
  circle.setAttribute('stroke', total > target ? '#e74c3c' : '#2ecc71');
}

function updateMacros() {
  document.getElementById('macroP').textContent = Math.round(macroP);
  document.getElementById('macroC').textContent = Math.round(macroC);
  document.getElementById('macroF').textContent = Math.round(macroF);
  document.getElementById('barP').style.width = Math.min(100, macroP * 100 / 80)  + '%';
  document.getElementById('barC').style.width = Math.min(100, macroC * 100 / 250) + '%';
  document.getElementById('barF').style.width = Math.min(100, macroF * 100 / 70)  + '%';
}

function clearForm() {
  ['inp_name','inp_cal','inp_pro','inp_carb','inp_fat'].forEach(id => document.getElementById(id).value = '');
}

// Build week chart from server data
const weekLogs = [
  <c:forEach var="l" items="${weekLogs}" varStatus="vs">{date:'${l.logDate}',cal:${l.calories}}<c:if test="${!vs.last}">,</c:if></c:forEach>
];
const dayTotals = {};
weekLogs.forEach(l => { dayTotals[l.date] = (dayTotals[l.date] || 0) + l.cal; });

const days = [];
const now = new Date();
for (let i = 6; i >= 0; i--) {
  const d = new Date(now); d.setDate(d.getDate() - i);
  const key = d.toISOString().split('T')[0];
  days.push({label: ['Sun','Mon','Tue','Wed','Thu','Fri','Sat'][d.getDay()], cal: Math.round(dayTotals[key] || 0), isToday: i === 0});
}

new Chart(document.getElementById('weekChart'), {
  type: 'bar',
  data: {
    labels: days.map(d => d.label + (d.isToday ? ' (Today)' : '')),
    datasets: [
      {
        label: 'Calories',
        data: days.map(d => d.cal),
        backgroundColor: days.map(d => d.isToday ? 'rgba(46,204,113,0.85)' : 'rgba(26,122,74,0.35)'),
        borderColor:     days.map(d => d.isToday ? '#1a7a4a' : '#2ecc71'),
        borderWidth: 2, borderRadius: 8
      },
      {
        label: 'Target',
        type: 'line',
        data: days.map(() => target),
        borderColor: '#e74c3c',
        borderDash: [6,4],
        borderWidth: 2,
        pointRadius: 0,
        fill: false
      }
    ]
  },
  options: {
    responsive: true, maintainAspectRatio: false,
    plugins: {
      legend: {display: false},
      tooltip: {callbacks: {label: ctx => ctx.dataset.label + ': ' + ctx.raw + ' kcal'}}
    },
    scales: {
      y: {beginAtZero: true, grid: {color:'#f0f6f2'}, ticks:{font:{family:'DM Sans',size:11}}},
      x: {grid: {display:false}, ticks:{font:{family:'DM Sans',size:11}}}
    }
  }
});
</script>
</body>
</html>
