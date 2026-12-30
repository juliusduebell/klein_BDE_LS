<%@page import="kleinbdels.model.BdeSession"%>
<%@ page language="java"
         contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="de">

<head>

<meta charset="UTF-8">
<meta name="viewport"
      content="width=device-width, initial-scale=1.0, user-scalable=no">

<title>Anwendungsauswahl</title>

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

    font-family:Segoe UI, Arial, sans-serif;

    background:
        radial-gradient(circle at top right,
        rgba(59,130,246,.25),
        transparent 35%),
        #0f172a;

    display:flex;
    justify-content:center;
    align-items:center;

    color:white;
}

.container{
    width:95%;
    max-width:700px;
}

.card{

    background:var(--card);

    border:2px solid var(--border);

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

.header{

    text-align:center;

    font-size:42px;

    font-weight:600;

    margin-bottom:15px;
}

.info{

    text-align:center;

    color:var(--muted);

    font-size:24px;

    margin-bottom:30px;
}

.menuButton{

    width:100%;

    height:110px;

    margin-bottom:20px;

    border:none;

    border-radius:18px;

    color:white;

    font-size:30px;

    font-weight:bold;

    cursor:pointer;

    transition:.2s;

    outline:none;
}

.scanButton{
    background:#15803d;
}

.scanButton:hover,
.scanButton.active,
.scanButton:focus{

    background:#16a34a;

    transform:scale(1.02);

    box-shadow:
        0 0 20px rgba(22,163,74,.5);
}

.frachtButton{
    background:#2563eb;
}

.frachtButton:hover,
.frachtButton.active,
.frachtButton:focus{

    background:#3b82f6;

    transform:scale(1.02);

    box-shadow:
        0 0 20px rgba(59,130,246,.5);
}

.logoutButton{
    background:#b91c1c;
}

.logoutButton:hover,
.logoutButton.active,
.logoutButton:focus{

    background:#dc2626;

    transform:scale(1.02);

    box-shadow:
        0 0 20px rgba(220,38,38,.5);
}

.footer{

    text-align:center;

    margin-top:25px;

    color:#64748b;

    font-size:18px;
}

.clock{

    text-align:center;

    margin-bottom:20px;

    font-size:26px;

    color:#cbd5e1;
}

@media(max-width:720px){

    .header{
        font-size:32px;
    }

    .info{
        font-size:20px;
    }

    .menuButton{
        height:95px;
        font-size:24px;
    }
}

</style>

<script>

function starteScanner() {
    window.location.href = "lsbdelserfass_scanneBarCode.jsp";
}

function starteFrachtbrief() {
    window.location.href = "frachtbrief.jsp";
}

function logout() {
    window.location.href = "lsbdelserfass_login.jsp";
}

let aktivePosition = 0;
let buttons = [];

window.onload = function(){

    buttons = document.querySelectorAll(".menuButton");

    markiereButton();

    updateClock();
    setInterval(updateClock,1000);

    document.addEventListener(
        "keydown",
        navigation
    );
};

function updateClock(){

    const now = new Date();

    document.getElementById("clock").innerHTML =
        now.toLocaleDateString("de-DE")
        + " "
        + now.toLocaleTimeString("de-DE");
}

function markiereButton(){

    buttons.forEach(btn =>
        btn.classList.remove("active")
    );

    buttons[aktivePosition]
        .classList.add("active");

    buttons[aktivePosition].focus();
}

function navigation(event){

    switch(event.key){

        case "ArrowDown":

            aktivePosition++;

            if(aktivePosition >= buttons.length){
                aktivePosition = 0;
            }

            markiereButton();
            event.preventDefault();
            break;

        case "ArrowUp":

            aktivePosition--;

            if(aktivePosition < 0){
                aktivePosition =
                    buttons.length - 1;
            }

            markiereButton();
            event.preventDefault();
            break;

        case "Enter":

            buttons[aktivePosition].click();
            event.preventDefault();
            break;
    }
}

</script>

</head>

<body>

<div class="container">

    <div class="card">

        <div class="logo">
            📦
        </div>

        <div class="header">
            Mobile Logistik
        </div>

        <div id="clock" class="clock"></div>

        <div class="info">
            ${sessionScope.mitarbeiter}
        </div>

        <button
            class="menuButton scanButton"
            onclick="starteScanner();">
            Versand / Barcode Scannen

        </button>

        <button
            class="menuButton frachtButton"
            onclick="starteFrachtbrief();">

            Frachtbrief erfassen

        </button>

        <button
            class="menuButton logoutButton"
            onclick="logout();">

            Abmelden

        </button>

        <div class="footer">
            Eugen Klein GmbH
        </div>

    </div>

</div>

</body>
</html>