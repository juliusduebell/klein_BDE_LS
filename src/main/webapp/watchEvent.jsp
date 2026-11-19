<%@ page import="java.nio.file.*, java.nio.charset.StandardCharsets" %>
<%@ page contentType="text/html; charset=UTF-8" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Event Monitor</title>

<style>
    body { font-family: Arial; margin: 20px; }
    #eventBox {
        padding: 20px;
        background: #f0f0f0;
        border: 2px solid #ccc;
        font-size: 20px;
        width: 600px;
    }
    #overlay {
        display: none;
        position: fixed;
        top: 0; left: 0;
        width: 100%; height: 100%;
        background: rgba(255,0,0,0.6);
        color: white;
        font-size: 40px;
        text-align: center;
        padding-top: 200px;
    }
</style>

<script>
function loadEvent() {
    fetch("readEvent.jsp")
        .then(response => response.text())
        .then(event => {
            document.getElementById("eventBox").innerText = event.trim();

	            // Overlay-Bedingung
	            if (event.includes("CREATE")) {
                document.getElementById("overlay").style.display = "block";
            } else {
                document.getElementById("overlay").style.display = "none";
            }
        });
}

// alle 500ms Event nachladen
setInterval(loadEvent, 500);
</script>

</head>
<body>

<h2>Letztes Event:</h2>
<div id="eventBox">Lade...</div>

<div id="overlay">ALARM – Neues File erkannt!</div>	

</body>
</html>
