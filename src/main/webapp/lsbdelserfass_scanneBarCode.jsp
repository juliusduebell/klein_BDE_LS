<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="kleinbdels.util.SessionUtil" %>

<%
    String mitarbeiter = (String) session.getAttribute("mitarbeiter");
    if (mitarbeiter == null || mitarbeiter.trim().isEmpty()) mitarbeiter = "Mitarbeiter nicht gesetzt";

    String hinweis = (String) session.getAttribute("hinweisma");

    String prefix = (String) session.getAttribute("prefix");
    if (prefix == null || prefix.trim().isEmpty()) prefix = "prefix nicht gesetzt";

    String versionneu = (String) session.getAttribute("versionneu");
    if (versionneu == null || versionneu.trim().isEmpty()) versionneu = "versionneu nicht gesetzt";

    String idBu1 = (String) session.getAttribute("idBu1"); if (idBu1 == null) idBu1 = "";
    String idBu2 = (String) session.getAttribute("idBu2"); if (idBu2 == null) idBu2 = "";
    String idBu3 = (String) session.getAttribute("idBu3"); if (idBu3 == null) idBu3 = "";
    String idBu4 = (String) session.getAttribute("idBu4"); if (idBu4 == null) idBu4 = "";
    String idBu5 = (String) session.getAttribute("idBu5"); if (idBu5 == null) idBu5 = "";

    String txtbu1 = (String) session.getAttribute("txtbu1"); if (txtbu1 == null) txtbu1 = "";
    String txtbu2 = (String) session.getAttribute("txtbu2"); if (txtbu2 == null) txtbu2 = "";
    String txtbu3 = (String) session.getAttribute("txtbu3"); if (txtbu3 == null) txtbu3 = "";
    String txtbu4 = (String) session.getAttribute("txtbu4"); if (txtbu4 == null) txtbu4 = "";
    String txtbu5 = (String) session.getAttribute("txtbu5"); if (txtbu5 == null) txtbu5 = "";

    String messageOverlayText = (String) session.getAttribute("messageOverlayText");
    if (messageOverlayText == null) messageOverlayText = "";

    String warenEmpfNum = SessionUtil.get(session, "warenEmpfNum", "warenEmpfNum nicht gesetzt");
%>

<!DOCTYPE html>
<html>
<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<style>

:root{
    --bg:#0f172a;
    --card:#1e293b;
    --border:#334155;
    --primary:#3b82f6;
    --text:#f8fafc;
    --muted:#94a3b8;
}

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
}

body{
    min-height:100vh;
    padding:20px;

    font-family:'Segoe UI',Arial,sans-serif;

    background:
        radial-gradient(circle at top right,
        rgba(59,130,246,.2),
        transparent 35%),
        #0f172a;

    color:white;
}

.mainCard{

    max-width:750px;
    margin:0 auto;

    background:#1e293b;

    border:2px solid #334155;

    border-radius:24px;

    padding:30px;

    box-shadow:
        0 0 40px rgba(0,0,0,.5),
        0 0 20px rgba(59,130,246,.15);
}

.logo{
    text-align:center;
    font-size:80px;
    margin-bottom:10px;
}

.title{
    text-align:center;
    font-size:38px;
    font-weight:600;
    margin-bottom:10px;
}

.subTitle{
    text-align:center;
    color:#cbd5e1;
    font-size:20px;
    margin-bottom:5px;
}

.headerHint{
    margin-top:15px;
    margin-bottom:15px;
    color:#fcd34d;
    text-align:center;
    font-size:20px;
}

input[type=text]{

    width:100%;
    height:95px;

    background:#0b1220;

    border:3px solid #3b82f6;

    border-radius:16px;

    color:white;

    font-size:34px;

    text-align:center;

    outline:none;
}

input[type=text]:focus{

    box-shadow:
       0 0 0 5px rgba(59,130,246,.2),
       0 0 25px rgba(59,130,246,.35);
}

#messageOverlay{

    display:none;

    padding:18px;

    margin-top:15px;
    margin-bottom:15px;

    border-radius:12px;

    font-size:20px;
}

#messageOverlay.error{

    background:#7f1d1d;

    color:#fecaca;

    border-left:6px solid #ef4444;
}

#messageOverlay.info{

    background:#172554;

    color:#bfdbfe;

    border-left:6px solid #3b82f6;
}

.btn{

    width:100%;

    min-height:90px;

    margin-bottom:15px;

    border:none;

    border-radius:16px;

    background:#2563eb;

    color:white;

    font-size:28px;

    font-weight:bold;

    cursor:pointer;

    transition:.2s;

    outline:none;
}

.btn:hover,
.btn:focus,
.btn.active{

    background:#3b82f6;

    transform:scale(1.02);

    box-shadow:
        0 0 25px rgba(59,130,246,.45);
}

.footer{

    text-align:center;

    color:#64748b;

    margin-top:20px;

    font-size:15px;
}

@media(max-width:720px){

    .title{
        font-size:30px;
    }

    .subTitle{
        font-size:18px;
    }

    .btn{
        min-height:80px;
        font-size:22px;
    }

    input[type=text]{
        font-size:28px;
        height:85px;
    }
}

</style>

</head>

<body>

<div class="mainCard">

    <div class="logo">📦</div>

    <!--  <div class="title"> Versand </div>-->

    <!--   <div class="subTitle"> Mitarbeiter: <%= mitarbeiter %></div> -->

   <!--   <div class="subTitle"> WE-Nr.: <%= warenEmpfNum %> </div> --> 

    <% if (hinweis != null && !hinweis.trim().isEmpty()) { %>
        <div class="headerHint">
            <%= hinweis %>
        </div>
    <% } %>

<script>
function playErrorBeep() {
    const beep = document.getElementById("errorBeep");
    if (beep) {
        beep.currentTime = 0;
        beep.play().catch(() => {});
    }
}
</script>

<audio id="errorBeep" src="sounds/klingel.mp3"></audio>

<form action="scanCheck" method="post" autocomplete="off">

    <input
        type="text"
        id="txtScannerEingabe"
        name="txtScannerEingabe"
        autocomplete="off"
        placeholder="Barcode scannen..." />

    <input type="hidden" id="hiddenIdBu" name="idBu">

    <div id="messageOverlay">
        <div id="messageOverlayContent"></div>
    </div>

    <button type="button" id="btn1" class="btn"></button>
    <button type="button" id="btn2" class="btn"></button>
    <button type="button" id="btn3" class="btn"></button>
    <button type="button" id="btn4" class="btn"></button>
    <button type="button" id="btn5" class="btn"></button>

</form>

<div class="footer">
    Klein BDE LS • <%= versionneu %>
</div>

</div>

<script>

function showMessageOverlay(html) {

    const overlay = document.getElementById("messageOverlay");
    const content = document.getElementById("messageOverlayContent");

    content.innerHTML = html;

    const lower = html.toLowerCase();

    const isError =
        lower.includes("fehler") ||
        lower.includes("error") ||
        lower.includes("ungültig") ||
        lower.includes("nicht gefunden") ||
        lower.includes("abgelehnt");

    overlay.classList.remove("error","info");
    overlay.classList.add(isError ? "error" : "info");

    overlay.style.display = "block";

    if(isError){
        playErrorBeep();
    }
}

function hideMessageOverlay(){
    document.getElementById("messageOverlay").style.display = "none";
}

function markActiveButton(btn){

    document
        .querySelectorAll(".btn")
        .forEach(b => b.classList.remove("active"));

    if(btn && btn.classList.contains("btn")){
        btn.classList.add("active");
    }
}

const overlayText = `<%= messageOverlayText %>`;

if (overlayText.trim() !== "") {
    showMessageOverlay(overlayText);
}

const input = document.getElementById("txtScannerEingabe");

const buttons = [
    { domId: "btn1", idBu: "<%= idBu1 %>", text: "<%= txtbu1 %>" },
    { domId: "btn2", idBu: "<%= idBu2 %>", text: "<%= txtbu2 %>" },
    { domId: "btn3", idBu: "<%= idBu3 %>", text: "<%= txtbu3 %>" },
    { domId: "btn4", idBu: "<%= idBu4 %>", text: "<%= txtbu4 %>" },
    { domId: "btn5", idBu: "<%= idBu5 %>", text: "<%= txtbu5 %>" }
];

const isValidText = t =>
    t !== null &&
    t !== undefined &&
    t.trim() !== "" &&
    t !== "null";

const visibleButtons = [];

buttons.forEach(b => {

    const btn = document.getElementById(b.domId);

    if (btn && isValidText(b.text)) {

        btn.innerText = b.text;
        btn.style.display = "block";

        btn.addEventListener("click", () => {

            document.getElementById("hiddenIdBu").value = b.idBu;
            input.value = b.idBu;
            btn.form.submit();
        });

        visibleButtons.push(btn);

    } else if (btn) {

        btn.style.display = "none";
    }
});

if (visibleButtons.length > 0) {

    visibleButtons[0].focus();
    visibleButtons[0].classList.add("active");

    document.getElementById("messageOverlay").style.display = "none";

} else {

    input.focus();

    const overlay = document.getElementById("messageOverlay");
    const content = document.getElementById("messageOverlayContent");

    content.innerHTML = `<%= messageOverlayText %>`;

    overlay.classList.remove("error","info");
    overlay.classList.add("info");
    overlay.style.display = "block";
}

input.value = "";

document.addEventListener("keydown", function(e) {

    if (document.getElementById("messageOverlay").style.display === "block")
        return;

    const active = document.activeElement;

    const focusOrder = [
        ...Array.from(document.querySelectorAll(".btn"))
            .filter(b => b.style.display !== "none"),
        document.getElementById("txtScannerEingabe")
    ];

    const index = focusOrder.indexOf(active);

    if (index === -1) return;

    if (e.key === "ArrowDown") {

        let next = index + 1;
        if (next >= focusOrder.length) next = 0;

        focusOrder[next].focus();
        markActiveButton(focusOrder[next]);

        e.preventDefault();
    }

    if (e.key === "ArrowUp") {

        let prev = index - 1;
        if (prev < 0) prev = focusOrder.length - 1;

        focusOrder[prev].focus();
        markActiveButton(focusOrder[prev]);

        e.preventDefault();
    }

    if(active.id === "txtScannerEingabe"){

        document
            .querySelectorAll(".btn")
            .forEach(b => b.classList.remove("active"));
    }

    if (e.key === "Enter" && active.tagName === "BUTTON") {

        active.click();
        e.preventDefault();
    }
});

</script>

</body>
</html>