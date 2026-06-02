<div id="chatbot-container">
    <div id="chat-header">Pharmacy Assistant 💊</div>
    <div id="chat-body"></div>
    <input type="text" id="chat-input" placeholder="Ask something..." onkeypress="handleChat(event)">
</div>

<style>
#chatbot-container{
    position:fixed;
    bottom:20px;
    right:20px;
    width:280px;
    background:white;
    border-radius:10px;
    box-shadow:0 0 15px rgba(0,0,0,0.3);
    font-family:Arial;
}

#chat-header{
    background:#056574;
    color:white;
    padding:10px;
    border-radius:10px 10px 0 0;
    font-weight:bold;
}

#chat-body{
    height:250px;
    overflow-y:auto;
    padding:10px;
    font-size:14px;
}

#chat-input{
    width:100%;
    border:none;
    border-top:1px solid #ccc;
    padding:10px;
}
</style>

<script src="chatbot.js"></script>