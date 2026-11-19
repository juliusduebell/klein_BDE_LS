<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="kleinbdels.util.SessionUtil" %>

<%
    String mitarbeiter = (String) session.getAttribute("mitarbeiter");
    if (mitarbeiter == null || mitarbeiter.trim().isEmpty()) mitarbeiter = "Mitarbeiter nicht gesetzt";

    String hinweis = (String) session.getAttribute("hinweisma");
    //if (hinweis == null || hinweis.trim().isEmpty()) hinweis = "Hinweis nicht gesetzt";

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
    body {
        font-family: Arial;
        margin: 10px;
        font-size: 20px;
        max-width: 480px;
        background: rgb(220, 240, 255);   /* gleiche Farbe wie Overlay.info */
   		color: #004a99;                   /* gleiche Schriftfarbe */
    }

    .header {
        margin-bottom: 15px;
        line-height: 1.4;
    }

    .btn {
        display: block;
        width: 220px;
        padding: 12px;
        margin: 6px 0;
        font-size: 18px;
        background: #e0e0e0;
        border: none;
        border-radius: 6px;
    }

    input[type=text] {
        font-size: 20px;
        padding: 8px;
        width: 220px;
        margin-bottom: 12px;
    }

    /* Lokales Overlay unter dem Scanner-Eingabefeld */
    #messageOverlay {
        background: rgba(255, 230, 230, 0.9);
        color: #900;
        font-size: 20px;
        padding: 12px;
	    border: none;	
	    border-radius: 0;
        display: none;
        text-align: leftr;
        padding-left: 6px;
        margin-top: 10px;
    }

    #messageOverlay.error {
        background: rgba(255, 200, 200, 0.9);
        color: #900;
    }

    #messageOverlay.info {
        background: rgba(220, 240, 255, 0.9);
        color: #004a99;
    }
    
    input[type=text] {
    margin-bottom: 0px;
	}
	
	#messageOverlay {
    margin-top: 0px;
	}
	
    
</style>
</head>	

<body>

<% if (hinweis != null && !hinweis.trim().isEmpty()) { %>
    <div class="header">
        <%= hinweis %><br>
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

<button onclick="document.getElementById('errorBeep').play()">
    Klingeln
</button>

<form action="scanCheck" method="post" autocomplete="off">

    <input type="text" id="txtScannerEingabe" name="txtScannerEingabe" autocomplete="off">
    <input type="hidden" id="hiddenIdBu" name="idBu">

    <!-- Overlay direkt unter dem Scanner-Eingabefeld -->
    <div id="messageOverlay">
        <div id="messageOverlayContent"></div>
    </div>

    <button type="button" id="btn1" class="btn"></button>
    <button type="button" id="btn2" class="btn"></button>
    <button type="button" id="btn3" class="btn"></button>
    <button type="button" id="btn4" class="btn"></button>
    <button type="button" id="btn5" class="btn"></button>

</form>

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

    overlay.classList.remove("error", "info");
    overlay.classList.add(isError ? "error" : "info");

    overlay.style.display = "block";

    if (isError) {
        playErrorBeep();
    }
}

function hideMessageOverlay() {
    document.getElementById("messageOverlay").style.display = "none";
}

const overlayText = `<%= messageOverlayText %>`;
if (overlayText.trim() !== "") {
    showMessageOverlay(overlayText);
}

const isZebra = navigator.userAgent.includes("Zebra") ||
                navigator.userAgent.includes("EB");

if (isZebra) {
    document.body.style.fontSize = "20px";
    document.body.style.margin = "10px";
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
    t !== null && t !== undefined && t.trim() !== "" && t !== "null";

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
    document.getElementById("messageOverlay").style.display = "none";
} else {
    input.focus();

    const overlay = document.getElementById("messageOverlay");
    const content = document.getElementById("messageOverlayContent");

    // Dynamischer Text aus JSP
    content.innerHTML = `<%= messageOverlayText %>`;

    // Fehlerfarben entfernen, neutrale Info-Farbe setzen
    overlay.classList.remove("error", "info");
    overlay.classList.add("info");

    overlay.style.display = "block";
}


input.value = "";

document.addEventListener("keydown", function(e) {

    if (document.getElementById("messageOverlay").style.display === "block") return;

    const active = document.activeElement;

    const focusOrder = [
        ...Array.from(document.querySelectorAll(".btn")).filter(b => b.style.display !== "none"),
        document.getElementById("txtScannerEingabe")
    ];

    const index = focusOrder.indexOf(active);
    if (index === -1) return;

    if (e.key === "ArrowDown") {
        let next = index + 1;
        if (next >= focusOrder.length) next = 0;
        focusOrder[next].focus();
        e.preventDefault();
    }

    if (e.key === "ArrowUp") {
        let prev = index - 1;
        if (prev < 0) prev = focusOrder.length - 1;
        focusOrder[prev].focus();
        e.preventDefault();
    }

    if (e.key === "Enter" && active.tagName === "BUTTON") {
        active.click();
        e.preventDefault();
    }
});
</script>

</body>
</html>
