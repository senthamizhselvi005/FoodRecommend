<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8"><meta name="viewport" content="width=device-width, initial-scale=1.0">
<link rel="icon" href="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 64 64'><rect width='64' height='64' rx='14' fill='%231a7a4a'/><text y='46' x='8' font-size='42'>🩺</text></svg>">
<title>BMI History | HealthCare+</title>
<link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@600;700&family=DM+Sans:wght@300;400;500;600&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<script src="https://cdn.jsdelivr.net/npm/chart.js@4.4.0/dist/chart.umd.min.js"></script>
<style>
*{margin:0;padding:0;box-sizing:border-box;}body{font-family:'DM Sans',sans-serif;background:#f4f9f6;color:#1e3a2a;animation:fadeIn 0.4s ease;}
@keyframes fadeIn{from{opacity:0;transform:translateY(6px)}to{opacity:1;transform:translateY(0)}}
.page-hero{background:linear-gradient(135deg,#0d3d24,#1a7a4a);border-radius:20px;padding:24px 28px;margin-bottom:22px;display:flex;align-items:center;justify-content:space-between;}
.page-hero h2{font-family:'Playfair Display',serif;color:#fff;font-size:24px;margin-bottom:5px;}
.page-hero p{color:rgba(255,255,255,0.65);font-size:13px;}
.main-grid{display:grid;grid-template-columns:1fr 380px;gap:20px;margin-bottom:20px;}
.card{background:#fff;border-radius:16px;padding:22px;border:1px solid #e5efe8;}
.card-title{font-family:'Playfair Display',serif;font-size:17px;color:#0d1f17;margin-bottom:18px;}
.form-row{display:grid;grid-template-columns:1fr 1fr;gap:12px;margin-bottom:14px;}
.form-group{display:flex;flex-direction:column;gap:5px;}
.form-group label{font-size:12px;font-weight:600;color:#6b7c73;}
.form-group input,.form-group select{padding:10px 12px;border:1.5px solid #e0ebe4;border-radius:8px;font-family:'DM Sans',sans-serif;font-size:13px;transition:border 0.2s;}
.form-group input:focus,.form-group select:focus{outline:none;border-color:#1a7a4a;}
.btn-calc{width:100%;padding:12px;background:linear-gradient(135deg,#1a7a4a,#2ecc71);color:#fff;border:none;border-radius:10px;font-family:'DM Sans',sans-serif;font-size:15px;font-weight:600;cursor:pointer;margin-top:8px;transition:all 0.2s;}
.btn-calc:hover{transform:translateY(-1px);box-shadow:0 4px 14px rgba(46,204,113,0.35);}
.result-box{background:#f8fdf9;border:2px solid #d0ecd8;border-radius:14px;padding:20px;text-align:center;margin-top:18px;}
.result-bmi{font-size:52px;font-weight:700;color:#1a7a4a;font-family:'Playfair Display',serif;line-height:1;}
.result-cat{font-size:18px;font-weight:600;margin-top:6px;}
.cat-normal{color:#1a7a4a;}.cat-underweight{color:#3498db;}.cat-overweight{color:#f39c12;}.cat-obese{color:#e74c3c;}
.result-cal{font-size:13px;color:#6b7c73;margin-top:8px;}
.bmi-scale{margin-top:16px;}
.scale-bar{height:10px;border-radius:10px;background:linear-gradient(90deg,#3498db 0%,#2ecc71 25%,#f39c12 60%,#e74c3c 100%);position:relative;margin-bottom:6px;}
.scale-marker{position:absolute;top:-4px;width:18px;height:18px;background:#fff;border:3px solid #1a7a4a;border-radius:50%;transform:translateX(-50%);box-shadow:0 2px 8px rgba(0,0,0,0.25);transition:left 0.5s ease;}
.scale-labels{display:flex;justify-content:space-between;font-size:10px;color:#9ab5a5;}
/* History chart */
.chart-wrap{position:relative;height:220px;}
/* History table */
.history-table{width:100%;border-collapse:collapse;margin-top:4px;}
.history-table th{font-size:11px;font-weight:700;color:#9ab5a5;text-transform:uppercase;letter-spacing:0.5px;padding:8px 10px;text-align:left;}
.history-table td{font-size:13px;padding:10px 10px;border-bottom:1px solid #f0f6f2;}
.history-table tr:last-child td{border-bottom:none;}
.cat-badge{display:inline-block;font-size:10px;font-weight:600;padding:2px 8px;border-radius:6px;}
.badge-normal{background:#e8f8f0;color:#1a7a4a;}
.badge-underweight{background:#e8f0f8;color:#2471a3;}
.badge-overweight{background:#fef3e8;color:#b45309;}
.badge-obese{background:#fef2f2;color:#b91c1c;}
.info-grid{display:grid;grid-template-columns:repeat(4,1fr);gap:10px;margin-bottom:20px;}
.info-card{background:#fff;border-radius:14px;padding:16px;border:1px solid #e5efe8;text-align:center;}
.info-range{font-size:13px;font-weight:700;color:#0d1f17;}
.info-label{font-size:11px;color:#9ab5a5;margin-top:4px;}
.info-dot{width:12px;height:12px;border-radius:50%;margin:0 auto 8px;}
</style>
</head>
<body>
<c:set var="currentPage" value="bmi"/>
<%@ include file="navbar.jsp" %>
<div class="main-content">
  <div class="topbar">
    <div class="topbar-title">📊 BMI Calculator & History</div>
    <div class="topbar-right"><span style="font-size:13px;color:#6b7c73;">${user.fullName}</span></div>
  </div>
  <div class="page-content">

    <div class="page-hero">
      <div>
        <h2>📊 BMI Tracker</h2>
        <p>Calculate your BMI · View history chart · Track your progress over time</p>
      </div>
      <div style="text-align:right;">
        <div style="font-size:32px;font-weight:700;color:#2ecc71;font-family:'Playfair Display',serif;">${user.bmi}</div>
        <div style="font-size:13px;color:rgba(255,255,255,0.65);">Current BMI — ${user.bmiCategory}</div>
      </div>
    </div>

    <div class="info-grid">
      <div class="info-card"><div class="info-dot" style="background:#3498db;"></div><div class="info-range">&lt; 18.5</div><div class="info-label">Underweight</div></div>
      <div class="info-card"><div class="info-dot" style="background:#2ecc71;"></div><div class="info-range">18.5 – 24.9</div><div class="info-label">Normal ✓</div></div>
      <div class="info-card"><div class="info-dot" style="background:#f39c12;"></div><div class="info-range">25 – 29.9</div><div class="info-label">Overweight</div></div>
      <div class="info-card"><div class="info-dot" style="background:#e74c3c;"></div><div class="info-range">≥ 30</div><div class="info-label">Obese</div></div>
    </div>

    <div class="main-grid">
      <div>
        <!-- BMI History Chart -->
        <c:if test="${not empty bmiHistory}">
        <div class="card" style="margin-bottom:18px;">
          <div class="card-title">📈 Your BMI History</div>
          <div class="chart-wrap"><canvas id="bmiChart"></canvas></div>
        </div>
        </c:if>

        <!-- History Table -->
        <div class="card">
          <div class="card-title">📋 BMI Records</div>
          <c:choose>
            <c:when test="${not empty bmiHistory}">
              <table class="history-table">
                <thead>
                  <tr><th>Date</th><th>BMI</th><th>Weight</th><th>Category</th></tr>
                </thead>
                <tbody>
                  <c:forEach var="h" items="${bmiHistory}">
                  <tr>
                    <td style="color:#6b7c73;">${h.recordedDate.toLocalDate()}</td>
                    <td><strong>${h.bmi}</strong></td>
                    <td>${h.weight} kg</td>
                    <td>
                      <span class="cat-badge ${h.bmiCategory=='Normal'?'badge-normal':h.bmiCategory=='Underweight'?'badge-underweight':h.bmiCategory=='Overweight'?'badge-overweight':'badge-obese'}">${h.bmiCategory}</span>
                    </td>
                  </tr>
                  </c:forEach>
                </tbody>
              </table>
            </c:when>
            <c:otherwise>
              <div style="text-align:center;padding:30px;color:#9ab5a5;font-size:13px;">
                <i class="fas fa-chart-line" style="font-size:32px;display:block;margin-bottom:10px;"></i>
                No history yet. Update your profile to start tracking!
              </div>
            </c:otherwise>
          </c:choose>
        </div>
      </div>

      <!-- RIGHT: Calculator -->
      <div>
        <div class="card">
          <div class="card-title">🧮 Calculate BMI</div>
          <form method="post" action="${pageContext.request.contextPath}/bmi-calculator/calculate">
            <div class="form-row">
              <div class="form-group">
                <label>Weight (kg)</label>
                <input type="number" name="weight" value="${calcWeight != null ? calcWeight : user.weight}" step="0.1" required>
              </div>
              <div class="form-group">
                <label>Height (cm)</label>
                <input type="number" name="height" value="${calcHeight != null ? calcHeight : user.height}" step="0.1" required>
              </div>
              <div class="form-group">
                <label>Gender</label>
                <select name="gender">
                  <option value="Male" ${(calcGender=='Male'||user.gender=='Male')?'selected':''}>Male</option>
                  <option value="Female" ${(calcGender=='Female'||user.gender=='Female')?'selected':''}>Female</option>
                </select>
              </div>
              <div class="form-group">
                <label>Age</label>
                <input type="number" name="age" value="${calcAge != null ? calcAge : user.age}" min="1" max="120">
              </div>
            </div>
            <button type="submit" class="btn-calc"><i class="fas fa-calculator"></i> Calculate BMI</button>
          </form>

          <c:if test="${calcBmi != null}">
          <div class="result-box">
            <div class="result-bmi">${calcBmi}</div>
            <div class="result-cat cat-${calcCategory=='Normal'?'normal':calcCategory=='Underweight'?'underweight':calcCategory=='Overweight'?'overweight':'obese'}">${calcCategory}</div>
            <div class="result-cal">Recommended daily calories: <strong>${calcCalories} kcal</strong></div>
            <div class="bmi-scale">
              <div class="scale-bar">
                <div class="scale-marker" style="left:${calcScalePos}%;"></div>
              </div>
              <div class="scale-labels"><span>Underweight</span><span>Normal</span><span>Overweight</span><span>Obese</span></div>
            </div>
          </div>
          <div style="margin-top:14px;background:#f8fdf9;border-radius:12px;padding:14px;">
            <div style="font-size:12px;font-weight:600;color:#0d1f17;margin-bottom:8px;">Advice for ${calcCategory}:</div>
            <c:choose>
              <c:when test="${calcCategory=='Normal'}"><p style="font-size:12px;color:#4a6b5a;line-height:1.7;">✅ Your BMI is in the healthy range. Maintain it with balanced diet and regular exercise. Continue monitoring every 1-3 months.</p></c:when>
              <c:when test="${calcCategory=='Underweight'}"><p style="font-size:12px;color:#4a6b5a;line-height:1.7;">⬆️ You need to gain weight healthily. Increase calorie intake with protein-rich foods, healthy fats. Consult a nutritionist for a gain plan.</p></c:when>
              <c:when test="${calcCategory=='Overweight'}"><p style="font-size:12px;color:#4a6b5a;line-height:1.7;">⚠️ Aim to reduce BMI to under 25. Create a 300-500 kcal daily deficit, increase physical activity. Avoid crash diets — aim for 0.5 kg/week loss.</p></c:when>
              <c:otherwise><p style="font-size:12px;color:#4a6b5a;line-height:1.7;">🔴 Consult a doctor or nutritionist urgently. Set a goal to reduce BMI below 30. Focus on portion control, low-calorie high-fiber diet, and daily 30-min walking.</p></c:otherwise>
            </c:choose>
          </div>
          </c:if>
        </div>
      </div>
    </div>

  </div>
</div>

<c:if test="${not empty bmiHistory}">
<script>
const historyData = [
  <c:forEach var="h" items="${bmiHistory}" varStatus="vs">
    {date: '${h.recordedDate.toLocalDate()}', bmi: ${h.bmi}, weight: ${h.weight}}<c:if test="${!vs.last}">,</c:if>
  </c:forEach>
].reverse();

const labels = historyData.map(d => d.date);
const bmis = historyData.map(d => d.bmi);

new Chart(document.getElementById('bmiChart'), {
  type: 'line',
  data: {
    labels: labels,
    datasets: [{
      label: 'BMI',
      data: bmis,
      borderColor: '#1a7a4a', backgroundColor: 'rgba(46,204,113,0.1)',
      borderWidth: 3, pointBackgroundColor: '#2ecc71', pointRadius: 6, pointHoverRadius: 8,
      fill: true, tension: 0.4
    }, {
      label: 'Normal Max (25)', type: 'line',
      data: labels.map(() => 25),
      borderColor: 'rgba(46,204,113,0.5)', borderDash: [6,4], borderWidth: 1.5, pointRadius: 0, fill: false
    }, {
      label: 'Normal Min (18.5)', type: 'line',
      data: labels.map(() => 18.5),
      borderColor: 'rgba(52,152,219,0.5)', borderDash: [6,4], borderWidth: 1.5, pointRadius: 0, fill: false
    }]
  },
  options: {
    responsive: true, maintainAspectRatio: false,
    plugins: {legend: {display: false}, tooltip: {callbacks: {label: ctx => 'BMI: ' + ctx.raw}}},
    scales: {
      y: {min: 10, max: 40, grid: {color: '#f0f6f2'}, ticks: {font: {family:'DM Sans',size:11}}},
      x: {grid: {display: false}, ticks: {font: {family:'DM Sans',size:11}}}
    }
  }
});
</script>
</c:if>
</body>
</html>
