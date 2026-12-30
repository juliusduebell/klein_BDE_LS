<%@ page language="java"
         contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="de">
<head>

<meta charset="UTF-8">
<meta name="viewport"
      content="width=device-width, initial-scale=1.0, user-scalable=no">

<title>BDE Anmeldung</title>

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

html,
body{
    width:100%;
    height:100%;
    overflow:hidden;
}

body{
    background:
        radial-gradient(circle at top right,
        rgba(59,130,246,.25),
        transparent 35%),
        #0f172a;

    font-family:Segoe UI, Arial, sans-serif;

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

    padding:40px;

    box-shadow:
        0 0 40px rgba(0,0,0,.5),
        0 0 20px rgba(59,130,246,.15);
}

.logo{
    text-align:center;
    font-size:90px;
    margin-bottom:15px;
}

.title{
    text-align:center;
    font-size:46px;
    font-weight:600;
    color:white;
}

.clock{
    text-align:center;
    margin-top:15px;
    margin-bottom:35px;

    font-size:32px;
    color:#cbd5e1;
}

.subtitle{
    text-align:center;

    font-size:26px;

    color:var(--muted);

    margin-bottom:30px;
}

.scanner-field{

    width:100%;
    height:120px;

    background:#0b1220;

    border:3px solid var(--primary);

    border-radius:18px;

    color:white;

    font-size:48px;

    font-weight:bold;

    text-align:center;

    outline:none;

    transition:.2s;
}

.scanner-field:focus{

    box-shadow:
        0 0 0 5px rgba(59,130,246,.20),
        0 0 30px rgba(59,130,246,.30);
}

.scanner-field::placeholder{

    font-size:28px;

    font-weight:normal;

    color:#64748b;
}

.info{

    margin-top:30px;

    text-align:center;

    font-size:22px;

    color:var(--muted);
}

.footer{

    margin-top:20px;

    text-align:center;

    color:#64748b;

    font-size:16px;
}

.error{

    background:#7f1d1d;

    border-left:6px solid #ef4444;

    color:#fecaca;

    padding:16px;

    border-radius:10px;

    margin-bottom:20px;

    font-size:20px;
}

/* Zebra TC21 / TC26 / TC57 */

@media (max-width:720px){

    .card{
        padding:25px;
    }

    .logo{
        font-size:70px;
    }

    .title{
        font-size:34px;
    }

    .clock{
        font-size:24px;
    }

    .subtitle{
        font-size:22px;
    }

    .scanner-field{
        height:100px;
        font-size:36px;
    }

    .info{
        font-size:20px;
    }
}

</style>

<script>

window.onload = function(){

    const feld = document.getElementById(
        "txtScannerEingabe"
    );

    setFocus();

    updateClock();

    setInterval(updateClock,1000);

    document.addEventListener(
        "click",
        setFocus
    );

    feld.addEventListener(
        "keydown",
        function(e){

            if(e.key === "Enter"){

                e.preventDefault();

                if(this.value.trim() !== ""){

                    document
                        .getElementById("loginForm")
                        .submit();
                }
            }
        }
    );
};

function setFocus(){

    document
        .getElementById("txtScannerEingabe")
        .focus();
}

function updateClock(){

    const now = new Date();

    const text =
        now.toLocaleDateString("de-DE")
        + "  "
        + now.toLocaleTimeString("de-DE");

    document.getElementById("clock")
        .innerHTML = text;
}

</script>

</head>

<body>

<div class="container">

    <div class="card">

        <div class="logo">
            📦
        </div>

        <div class="title">
            BDE Logistiksystem
        </div>

        <div id="clock" class="clock"></div>

        <div class="subtitle">
            Mitarbeiterausweis scannen
        </div>

        <% if(request.getAttribute("fehlermeldung") != null){ %>

            <div class="error">
                <%= request.getAttribute("fehlermeldung") %>
            </div>

        <% } %>

        <form id="loginForm"
              action="<%= request.getContextPath() %>/loginCheck"
              method="post">

            <input
                type="text"
                id="txtScannerEingabe"
                name="txtScannerEingabe"
                class="scanner-field"
                autocomplete="off"
                placeholder="Barcode scannen..."
                autofocus />

        </form>

        <div class="info">
            Scan startet die Anmeldung automatisch
        </div>

    </div>

    <div class="footer">
        Klein BDE LS
    </div>

</div>

</body>
</html>