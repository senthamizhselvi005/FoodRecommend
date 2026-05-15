<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<link rel="icon" href="data:image/svg+xml,<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 64 64'><rect width='64' height='64' rx='14' fill='%231a7a4a'/><text y='46' x='8' font-size='42'>🩺</text></svg>"><meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Health Chatbot | HealthCare+</title>
<link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@600;700&family=DM+Sans:wght@300;400;500;600&display=swap" rel="stylesheet">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
<style>
*{margin:0;padding:0;box-sizing:border-box;}body{font-family:'DM Sans',sans-serif;background:#f4f9f6;color:#1e3a2a;}
.chat-container{display:flex;gap:20px;height:calc(100vh - 120px);}
.chat-sidebar{width:260px;background:#fff;border-radius:16px;border:1px solid #e5efe8;padding:20px;display:flex;flex-direction:column;gap:12px;overflow-y:auto;}
.chat-sidebar h3{font-family:'Playfair Display',serif;font-size:16px;color:#0d1f17;margin-bottom:8px;}
.suggestion-chip{padding:10px 14px;background:#e8f8f0;border:1px solid #c0e8d0;border-radius:10px;font-size:12px;color:#1a7a4a;cursor:pointer;transition:all 0.2s;font-weight:500;}
.suggestion-chip:hover{background:#1a7a4a;color:#fff;}
.chat-main{flex:1;display:flex;flex-direction:column;background:#fff;border-radius:16px;border:1px solid #e5efe8;overflow:hidden;}
.chat-header{padding:20px 24px;border-bottom:1px solid #e5efe8;display:flex;align-items:center;gap:14px;background:linear-gradient(135deg,#0d3d24,#1a7a4a);}
.bot-avatar{width:46px;height:46px;background:rgba(46,204,113,0.2);border-radius:14px;display:flex;align-items:center;justify-content:center;font-size:22px;}
.chat-header .info h3{color:#fff;font-size:16px;font-weight:700;}
.chat-header .info p{color:rgba(255,255,255,0.6);font-size:12px;}
.online-dot{width:8px;height:8px;background:#2ecc71;border-radius:50%;display:inline-block;margin-right:4px;animation:blink 1.5s infinite;}
@keyframes blink{0%,100%{opacity:1;}50%{opacity:0.3;}}
.chat-messages{flex:1;overflow-y:auto;padding:24px;display:flex;flex-direction:column;gap:16px;background:#f8fdf9;}
.message{max-width:70%;animation:fadeIn 0.3s ease;}
@keyframes fadeIn{from{opacity:0;transform:translateY(10px);}to{opacity:1;transform:translateY(0);}}
.message.bot{align-self:flex-start;}
.message.user{align-self:flex-end;}
.message-bubble{padding:14px 18px;border-radius:18px;font-size:14px;line-height:1.6;}
.message.bot .message-bubble{background:#fff;color:#1e3a2a;border:1px solid #e5efe8;border-radius:4px 18px 18px 18px;box-shadow:0 2px 8px rgba(0,0,0,0.06);}
.message.user .message-bubble{background:linear-gradient(135deg,#1a7a4a,#2ecc71);color:#fff;border-radius:18px 4px 18px 18px;}
.message-time{font-size:10px;color:#9ab5a5;margin-top:4px;text-align:center;}
.bot-label{font-size:11px;font-weight:700;color:#1a7a4a;margin-bottom:4px;}
.typing-indicator{display:flex;gap:4px;padding:12px 16px;background:#fff;border-radius:18px;border:1px solid #e5efe8;width:fit-content;display:none;}
.typing-dot{width:8px;height:8px;background:#9ab5a5;border-radius:50%;animation:typing 1.4s infinite;}
.typing-dot:nth-child(2){animation-delay:0.2s;}
.typing-dot:nth-child(3){animation-delay:0.4s;}
@keyframes typing{0%,80%,100%{transform:scale(0.8);opacity:0.5;}40%{transform:scale(1.2);opacity:1;}}
.chat-input-area{padding:16px 20px;border-top:1px solid #e5efe8;display:flex;gap:10px;background:#fff;}
.chat-input{flex:1;padding:13px 18px;border:1.5px solid #d1e8dc;border-radius:50px;font-family:'DM Sans',sans-serif;font-size:14px;color:#1e3a2a;outline:none;transition:all 0.2s;background:#fafffe;}
.chat-input:focus{border-color:#2ecc71;box-shadow:0 0 0 3px rgba(46,204,113,0.1);}
.send-btn{width:48px;height:48px;background:linear-gradient(135deg,#1a7a4a,#2ecc71);color:#fff;border:none;border-radius:50%;cursor:pointer;font-size:18px;display:flex;align-items:center;justify-content:center;transition:all 0.2s;}
.send-btn:hover{transform:scale(1.05);box-shadow:0 4px 12px rgba(46,204,113,0.4);}
</style>
</head>
<body>
<c:set var="currentPage" value="chatbot"/>
<%@ include file="navbar.jsp" %>
<div class="main-content">
  <div class="topbar">
    <div class="topbar-title">Health Chatbot</div>
    <div class="topbar-right"><span style="font-size:14px;color:#6b7c73;">AI Health Assistant</span></div>
  </div>
  <div class="page-content" style="height:calc(100vh - 76px);padding-bottom:0;">
    <div class="chat-container">
      <div class="chat-sidebar">
        <h3>💡 Quick Questions</h3>
        <div class="suggestion-chip" onclick="sendSuggestion('What foods should I eat for diabetes?')">🍎 Foods for Diabetes</div>
        <div class="suggestion-chip" onclick="sendSuggestion('How to control hypertension with diet?')">❤️ Hypertension Diet</div>
        <div class="suggestion-chip" onclick="sendSuggestion('What is BMI and how is it calculated?')">⚖️ About BMI</div>
        <div class="suggestion-chip" onclick="sendSuggestion('Best exercises for weight loss?')">🏃 Weight Loss Exercises</div>
        <div class="suggestion-chip" onclick="sendSuggestion('How much water should I drink daily?')">💧 Daily Water Intake</div>
        <div class="suggestion-chip" onclick="sendSuggestion('Foods to avoid for thyroid?')">🦋 Thyroid Foods</div>
        <div class="suggestion-chip" onclick="sendSuggestion('How to reduce stress naturally?')">🧘 Stress Management</div>
        <div class="suggestion-chip" onclick="sendSuggestion('How many calories should I eat per day?')">🔥 Daily Calories</div>
        <div class="suggestion-chip" onclick="sendSuggestion('Best protein sources for vegetarians?')">🌱 Veg Protein Sources</div>
        <div class="suggestion-chip" onclick="sendSuggestion('How many hours of sleep do I need?')">😴 Sleep Requirements</div>
      </div>
      <div class="chat-main">
        <div class="chat-header">
          <div class="bot-avatar">🤖</div>
          <div class="info">
            <h3>HealthBot AI</h3>
            <p><span class="online-dot"></span>Online · Ready to help</p>
          </div>
        </div>
        <div class="chat-messages" id="chatMessages">
          <div class="message bot">
            <div class="bot-label">HealthBot</div>
            <div class="message-bubble">👋 Hello! I'm your personal health assistant. I can help you with questions about nutrition, exercise, BMI, and managing health conditions like diabetes, hypertension, thyroid, and obesity. What would you like to know today?</div>
            <div class="message-time">Just now</div>
          </div>
          <div class="typing-indicator" id="typingIndicator">
            <div class="typing-dot"></div><div class="typing-dot"></div><div class="typing-dot"></div>
          </div>
        </div>
        <div class="chat-input-area">
          <input type="text" class="chat-input" id="chatInput" placeholder="Ask about health, food, BMI, exercise..." onkeypress="if(event.key==='Enter')sendMessage()">
          <button class="send-btn" onclick="sendMessage()"><i class="fas fa-paper-plane"></i></button>
        </div>
      </div>
    </div>
  </div>
</div>
<script>
const contextPath = '${pageContext.request.contextPath}';
function getTime(){const n=new Date();return n.getHours().toString().padStart(2,'0')+':'+n.getMinutes().toString().padStart(2,'0');}
function appendMessage(text,type){
  const msgs=document.getElementById('chatMessages');
  const typing=document.getElementById('typingIndicator');
  const div=document.createElement('div');
  div.className='message '+type;
  if(type==='bot')div.innerHTML='<div class="bot-label">HealthBot</div><div class="message-bubble">'+text+'</div><div class="message-time">'+getTime()+'</div>';
  else div.innerHTML='<div class="message-bubble">'+text+'</div><div class="message-time">'+getTime()+'</div>';
  msgs.insertBefore(div,typing);
  msgs.scrollTop=msgs.scrollHeight;
}
function sendMessage(){
  const input=document.getElementById('chatInput');
  const msg=input.value.trim();
  if(!msg)return;
  appendMessage(msg,'user');
  input.value='';
  const typing=document.getElementById('typingIndicator');
  typing.style.display='flex';
  document.getElementById('chatMessages').scrollTop=document.getElementById('chatMessages').scrollHeight;
  fetch(contextPath+'/chatbot/ask',{method:'POST',headers:{'Content-Type':'application/json'},body:JSON.stringify({message:msg})})
    .then(r=>r.json()).then(d=>{typing.style.display='none';appendMessage(d.reply,'bot');})
    .catch(()=>{typing.style.display='none';appendMessage('Sorry, I encountered an error. Please try again.','bot');});
}
function sendSuggestion(text){document.getElementById('chatInput').value=text;sendMessage();}
</script>
</body>
</html>
