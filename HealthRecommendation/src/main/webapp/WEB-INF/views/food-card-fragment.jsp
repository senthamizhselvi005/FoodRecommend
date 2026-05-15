<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<c:set var="cardId"    value="${f.foodId}"/>
<c:set var="baseQty"   value="${f.servingQuantity > 0 ? f.servingQuantity : 1}"/>
<c:set var="baseUnit"  value="${not empty f.servingUnit  ? f.servingUnit  : 'serving'}"/>
<c:set var="servLabel" value="${not empty f.servingSize  ? f.servingSize  : '1 serving'}"/>

<%-- Safe null checks for profession/condition --%>
<c:set var="profVal" value="${not empty f.suitableProfession ? f.suitableProfession : 'All'}"/>
<c:set var="condVal" value="${not empty f.suitableFor        ? f.suitableFor        : 'All'}"/>

<c:set var="matchClass" value="gen-match"/>
<c:if test="${condVal != 'All'}"><c:set var="matchClass" value="cond-match"/></c:if>
<c:if test="${profVal != 'All'}"><c:set var="matchClass" value="prof-match"/></c:if>

<div class="food-card ${matchClass}" id="card_${cardId}">

  <%-- Top row: icon + calorie chip --%>
  <div class="fc-top">
    <span class="fc-emoji">
      <c:choose>
        <c:when test="${f.category == 'Veg'}">&#x1F957;</c:when>
        <c:otherwise>&#x1F357;</c:otherwise>
      </c:choose>
    </span>
    <span class="fc-cal-chip" id="srv_cal_${cardId}">${f.calories}</span>
  </div>

  <div class="fc-name">${f.foodName}</div>
  <div class="fc-desc">${f.description}</div>

  <%-- Priority tag — uses HTML entities to avoid encoding issues --%>
  <div class="priority-row">
    <c:choose>
      <c:when test="${profVal != 'All' and condVal != 'All'}">
        <span class="pr-tag pr-prof">&#11088; ${profVal} + ${condVal}</span>
      </c:when>
      <c:when test="${profVal != 'All'}">
        <span class="pr-tag pr-prof">&#128084; For ${profVal}</span>
      </c:when>
      <c:when test="${condVal != 'All'}">
        <span class="pr-tag pr-cond">&#127973; For ${condVal}</span>
      </c:when>
      <c:otherwise>
        <span class="pr-tag pr-gen">&#10003; General Healthy</span>
      </c:otherwise>
    </c:choose>
  </div>

  <%-- Badges --%>
  <div class="fc-badges">
    <span class="badge ${f.category == 'Veg' ? 'badge-veg' : 'badge-nonveg'}">${f.category}</span>
    <span class="badge badge-meal">${f.mealType}</span>
  </div>

  <%-- Serving Size Box --%>
  <div class="serving-box">
    <div class="serving-title">&#128207; Serving Size</div>
    <div class="serving-row">
      <span class="serving-display">${servLabel}</span>
      <span class="serving-unit-lbl">per serving</span>
    </div>
    <div class="serving-adjust">
      <button class="srv-btn" onclick="adjustServing(${cardId},-0.5,${f.calories},${f.protein},${f.carbohydrates},${f.fat},${baseQty})">&#8722;</button>
      <input class="srv-input" type="number" id="srv_qty_${cardId}"
             value="${baseQty}" min="0.25" step="0.25"
             oninput="updateServing(${cardId},${f.calories},${f.protein},${f.carbohydrates},${f.fat},${baseQty})">
      <select class="srv-unit-select" id="srv_unit_${cardId}">
        <c:choose>
          <c:when test="${baseUnit == 'g'}">
            <option value="g" selected>g</option>
            <option value="kg">kg</option>
          </c:when>
          <c:when test="${baseUnit == 'ml'}">
            <option value="ml" selected>ml</option>
            <option value="l">l</option>
          </c:when>
          <c:when test="${baseUnit == 'cup'}">
            <option value="cup" selected>cup</option>
            <option value="ml">ml</option>
          </c:when>
          <c:when test="${baseUnit == 'piece'}">
            <option value="piece" selected>piece(s)</option>
            <option value="g">g</option>
          </c:when>
          <c:when test="${baseUnit == 'bowl'}">
            <option value="bowl" selected>bowl</option>
            <option value="ml">ml</option>
          </c:when>
          <c:otherwise>
            <option value="serving" selected>serving</option>
            <option value="g">g</option>
            <option value="piece">piece</option>
          </c:otherwise>
        </c:choose>
      </select>
      <button class="srv-btn" onclick="adjustServing(${cardId},0.5,${f.calories},${f.protein},${f.carbohydrates},${f.fat},${baseQty})">&#43;</button>
    </div>
    <div class="srv-live" id="srv_live_${cardId}">${f.calories} kcal for this serving</div>
  </div>

  <%-- Nutrition grid (live updating via JS) --%>
  <div class="fc-nutrition">
    <div class="fc-nut"><div class="nv" id="srv_kcal_${cardId}">${f.calories}</div><div class="nl">kcal</div></div>
    <div class="fc-nut"><div class="nv" id="srv_pro_${cardId}">${f.protein}</div><div class="nl">Protein g</div></div>
    <div class="fc-nut"><div class="nv" id="srv_carb_${cardId}">${f.carbohydrates}</div><div class="nl">Carbs g</div></div>
    <div class="fc-nut"><div class="nv" id="srv_fat_${cardId}">${f.fat}</div><div class="nl">Fat g</div></div>
  </div>

  <%-- Add to Calorie Log button --%>
  <button class="add-to-log-btn"
          onclick="addToCalorieLog(${cardId},'${f.foodName}','${f.mealType}')">
    &#43; Add to Calorie Log
  </button>

</div>
