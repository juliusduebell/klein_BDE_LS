	<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>CMR unterscheiben</title>

<style>
body {
    font-family: Arial, sans-serif;
    background: #eef3f8;
    margin: 0;
    padding: 20px;
}

.container {
    max-width: 900px;
    margin: auto;
}

.header {
    background: #003366;
    color: white;
    padding: 20px;
    border-radius: 10px;
    text-align: center;
    font-size: 32px;
    font-weight: bold;
    margin-bottom: 20px;
}

.card {
    background: white;
    border-radius: 10px;
    padding: 20px;
    box-shadow: 0 2px 10px rgba(0,0,0,0.1);
    margin-bottom: 20px;
}

label {
    display: block;
    font-size: 18px;
    font-weight: bold;
    margin-bottom: 10px;
}

input[type=text] {
    width: 100%;
    padding: 15px;
    font-size: 24px;
    box-sizing: border-box;
    border: 2px solid #c0c0c0;
    border-radius: 6px;
}

.btn {
    width: 100%;
    border: none;
    padding: 18px;
    font-size: 24px;
    cursor: pointer;
    border-radius: 8px;
    margin-top: 15px;
}

.btn-suchen {
    background: #1976d2;
    color: white;
}

.btn-suchen:hover {
    background: #1565c0;
}

.btn-signatur {
    background: #43a047;
    color: white;
}

.btn-signatur:disabled {
    background: #bdbdbd;
    cursor: not-allowed;
}

.info-grid {
    display: grid;
    grid-template-columns: 220px 1fr;
    gap: 10px;
    font-size: 20px;
}

.info-label {
    font-weight: bold;
    color: #444;
}

.info-value {
    color: #000;
}

.status {
    margin-top: 20px;
    padding: 15px;
    border-radius: 6px;
    background: #fff8e1;
    border-left: 6px solid #ffc107;
    font-size: 18px;
}

.footer {
    text-align: center;
    color: #666;
    margin-top: 20px;
}
.popup {
    display: none;
    position: fixed;
    z-index: 9999;
    left: 0;
    top: 0;
    width: 100%;
    height: 100%;
    background: rgba(0,0,0,0.6);
}

.popup-content {
    background: white;
    width: 90%;
    max-width: 900px;
    margin: 40px auto;
    padding: 20px;
    border-radius: 10px;
}

.popup-header {
    text-align: center;
    margin-bottom: 15px;
}

#signaturCanvas {
    width: 100%;
    height: 300px;
    border: 2px solid #333;
    touch-action: none;
    background: white;
}

.popup-buttons {
    display: flex;
    gap: 10px;
    margin-top: 15px;
}

.btn-popup {
    flex: 1;
    padding: 15px;
    font-size: 20px;
    cursor: pointer;
}

.btn-success {
    background: #4caf50;
    color: white;
    border: none;
}

.btn-danger {
    background: #f44336;
    color: white;
    border: none;
}

#pdfOverlay {
    display: none;
    position: fixed;
    inset: 0;
    z-index: 10000;
    background: rgba(0,0,0,0.9);
}

#pdfFrame {
    width: 100%;
    height: 100%;
    border: none;
    background: white;
}

.aktionen-menu {
    display: flex;
    flex-direction: column;
    gap: 12px;
    margin-top: 20px;
}

.aktionen-btn {
    width: 100%;
    padding: 18px;
    border: none;
    border-radius: 8px;
    background: #0b3b75;
    color: white;
    font-size: 22px;
    font-weight: 600;
    text-align: center;
    cursor: pointer;
    transition: background 0.2s;
}

.aktionen-btn:hover,
.aktionen-btn:focus {
    background: #1355a0;
    outline: 3px solid #f0b400;
    outline-offset: 2px;
}

.aktionen-btn.close {
    background: #666;
}

.aktionen-btn.close:hover,
.aktionen-btn.close:focus {
    background: #555;
}

.protokoll-tabelle {
    width: 100%;
    border-collapse: collapse;
    font-size: 18px;
}

.protokoll-tabelle th {
    background: #336699;
    color: white;
    padding: 10px;
    text-align: left;
}

.protokoll-tabelle td {
    padding: 10px;
    border-bottom: 1px solid #cccccc;
}

.protokoll-tabelle tr:nth-child(even) {
    background: #f5f5f5;
}

.fahrzeugdaten {
    margin: 15px 0;
    padding: 12px;
    background: #f4f4f4;
    border-left: 4px solid #336699;
    font-size: 18px;
}
</style>
<script>
window.onload = function() {

	window.addEventListener("load", function () {
	    pruefeCmrButton();
	});

	window.addEventListener("DOMContentLoaded", bodyTable);
    const canvas = document.getElementById("signaturCanvas");
    const ctx = canvas.getContext("2d");
    let drawing = false;
    function getPos(e) {
        const rect = canvas.getBoundingClientRect();
        if (e.touches && e.touches.length > 0) {
            return {
                x: e.touches[0].clientX - rect.left,
                y: e.touches[0].clientY - rect.top
            };
        }
        return {
            x: e.clientX - rect.left,
            y: e.clientY - rect.top
        };
    }
    function startDraw(e) {
        drawing = true;

        const pos = getPos(e);

        ctx.beginPath();
        ctx.moveTo(pos.x, pos.y);
    }
    function draw(e) {
        if (!drawing) return;
        e.preventDefault();
        const pos = getPos(e);
        ctx.lineWidth = 3;
        ctx.lineCap = "round";
        ctx.strokeStyle = "#000000";
        ctx.lineTo(pos.x, pos.y);
        ctx.stroke();
    }

    function stopDraw() {
        canvas.addEventListener("mouseup", pruefeCmrButton);
        canvas.addEventListener("touchend", pruefeCmrButton);
        drawing = false;

    }
    canvas.addEventListener("mousedown", startDraw);
    canvas.addEventListener("mousemove", draw);
    canvas.addEventListener("mouseup", stopDraw);
    canvas.addEventListener("mouseleave", stopDraw);
    canvas.addEventListener("touchstart", startDraw);
    canvas.addEventListener("touchmove", draw);
    canvas.addEventListener("touchend", stopDraw);
    window.clearCanvas = function() {
        ctx.clearRect(0, 0, canvas.width, canvas.height);
    };

};

function saveSignature() {
    const canvas = document.getElementById("signaturCanvas");
    const imageData = canvas.toDataURL("image/png");
    document.getElementById("signatur").value = imageData;
 // Webdruck aktiv setzen
    document.getElementById("webdruck").value = "true";
    document.getElementById("frmFrachtbrief").submit();
 // Kennzeichen zurücksetzen
       document.getElementById("kennkfz").value = "";
       document.getElementById("kennanh").value = "";
       // popupKennkfz
       document.getElementById("popupKennkfz").value = "";
       document.getElementById("popupKennkfz").value = "";
       // anzeigeKennkfz
    //   document.getElementById("anzeigeKennkfz").value = "";
    //   document.getElementById("anzeigeKennAnh").value = "";
    //Hinweis beim Speichern - Drucken
    document.body.insertAdjacentHTML(
    	    "beforeend",
    	    "<div id='loading' style='position:fixed;inset:0;background:rgba(0,0,0,0.8);color:white;font-size:40px;display:flex;align-items:center;justify-content:center;z-index:9999;'>PDF wird erzeugt...</div>"
    	);
}

function openSignatur() {
    document.getElementById("signaturPopup").style.display = "block";
}

function closeSignatur() {
    document.getElementById("signaturPopup").style.display = "none";
}

function closePdf() {
    document.getElementById("pdfOverlay").style.display = "none";
    document.getElementById("pdfFrame").src = "pdf/CMR64571.PDF";;
}


document.addEventListener("DOMContentLoaded", function() {
    const feld = document.getElementById("bdeLs");
    feld.addEventListener("keydown", function(event) {
        if(event.key === "Enter") {
            event.preventDefault();
            document.getElementById("frmFrachtbrief").submit();
        }
    });
});

document.addEventListener("DOMContentLoaded", function() {

    const overlay = document.getElementById("pdfOverlay");

    if (overlay) {
        overlay.addEventListener("click", closePdf);
    }

});

function openAktionenPopup() {
    document.getElementById("aktionenPopup").style.display = "block";
}

function closeAktionenPopup() {
    document.getElementById("aktionenPopup").style.display = "none";
}

function openKennzeichen() {
    document.getElementById("kennzeichenPopup").style.display = "block";
}

function closeKennzeichen() {
    document.getElementById("kennzeichenPopup").style.display = "none";
}

function openProtokoll() {
	document.getElementById("protokollKennkfz").innerText =
	    document.getElementById("popupKennkfz").value;
	document.getElementById("protokollKennanh").innerText =
	    document.getElementById("popupKennanh").value;

    const daten = "${bdeLs.canvas}";   
    let html =
        "<table class='protokoll-tabelle'>" +
        "<tr>" +
        "<th>BDE_LS</th>" +
        "<th>Kunde</th>" +
        "<th>Info</th>" +
        "</tr>";

        const zeilen = daten.split("#");

        zeilen.forEach(function(zeile) {

    	const spalten = zeile.split("@");

        html +=
            "<tr>" +
            "<td>" + (spalten[0] || "") + "</td>" +
            "<td>" + (spalten[1] || "") + "</td>" +
            "<td>" + (spalten[2] || "") + "</td>" +
            "</tr>";
    });

    html += "</table>";

    document.getElementById("protokollListe").innerHTML = html;
    
    const canvas = document.getElementById("signaturCanvas");
    
    document.getElementById("protokollSignatur").src =
        canvas.toDataURL("image/png");

    document.getElementById("protokollPopup").style.display =
        "block";
    
}

function closeProtokoll() {
    document.getElementById("protokollPopup").style.display = "none";
}

function saveKennzeichen() {
    let kennkfz = document.getElementById("popupKennkfz").value;
    let kennanh = document.getElementById("popupKennanh").value;

    if (kennkfz != null && kennkfz.trim() !== "") {
        // 1. In das versteckte Formularfeld für den Submit schreiben
        document.getElementById("kennkfz").value = kennkfz;
        // 2. Direkt sichtbar im Body anzeigen
        document.getElementById("anzeigeKennkfz").innerText = kennkfz;
    }

    if (kennanh != null && kennanh.trim() !== "") {
        // 1. In das versteckte Formularfeld für den Submit schreiben
        document.getElementById("kennanh").value = kennanh;
        // 2. Direkt sichtbar im Body anzeigen
        document.getElementById("anzeigeKennanh").innerText = kennanh;
    }

    // Optional: Popup nach dem Speichern schließen
    closeKennzeichen();
}

// Stellt sicher, dass die Werte auch nach einem Formular-Submit (Neuladen) im Body angezeigt werden
document.addEventListener("DOMContentLoaded", function() {
    const gespeichertesKfz = document.getElementById("popupKennkfz");
    const gespeichertesAnh = document.getElementById("popupKennanh");

    if (gespeichertesKfz && gespeichertesKfz.value.trim() !== "") {
       // document.getElementById("anzeigeKennkfz").innerText = gespeichertesKfz.value;
    }

    if (gespeichertesAnh && gespeichertesAnh.value.trim() !== "") {
      //  document.getElementById("anzeigeKennanh").innerText = gespeichertesAnh.value;
    }
});

function bodyTable(){
//	alert("Funktion gestartet");
	const container = document.getElementById("tableContainer");
    const daten = "${bdeLs.canvas}";   
    let html =
        "<table class='protokoll-tabelle'>" +
        "<tr>" +
        "<th>BDE_LS</th>" +
        "<th>Kunde</th>" +
        "<th>Info</th>" +
        "</tr>";

        const zeilen = daten.split("#");

        zeilen.forEach(function(zeile) {

    	const spalten = zeile.split("@");

        html +=
            "<tr>" +
            "<td>" + (spalten[0] || "") + "</td>" +
            "<td>" + (spalten[1] || "") + "</td>" +
            "<td>" + (spalten[2] || "") + "</td>" +
            "</tr>";
    });
    html += "</table>";
    
 // Schreibt die fertige HTML-Tabelle in den Body
    if (container) {
       container.innerHTML = html;
   }	
}

// Führt bodyTable() automatisch aus, sobald die Seite (auch nach einem Submit) geladen ist
document.addEventListener("DOMContentLoaded", function() {
    bodyTable();
});
// Button CMR Druck sichtbar oder nicht
function pruefeCmrButton() {

    const kennkfz =
        document.getElementById("anzeigeKennkfz")?.textContent.trim();

    const canvas =
        document.getElementById("signaturCanvas");

    let unterschrieben = false;

    if (canvas) {
        const ctx = canvas.getContext("2d");
        const bilddaten = ctx.getImageData(
            0,
            0,
            canvas.width,
            canvas.height
        ).data;

        // Prüfen, ob mindestens ein Pixel beschrieben wurde
        for (let i = 3; i < bilddaten.length; i += 4) {
            if (bilddaten[i] !== 0) {
                unterschrieben = true;
                break;
            }
        }
    }

    const btn = document.getElementById("btnCmrDrucken");

    if (btn) {
        btn.style.display =
            kennkfz && unterschrieben ? "inline-block" : "none";
    }
}

</script>
</head>

<body>

<div class="container">


    <div class="header">
        📦 CMR Frachtbrief-Erfassung
    </div>


<!-- Kennzeichen Popup -->
<div id="kennzeichenPopup" class="popup" style="display:none;">
    <div class="popup-content">
        <h2>🚛 Kennzeichen erfassen</h2>
        <div class="form-group">
            <label for="popupKennkfz">LKW</label>
            
            <input type="text"
                   id="popupKennkfz"
                   name="kennkfz"
                   maxlength="15"
                   value="<%= session.getAttribute("kennkfz") != null ? session.getAttribute("kennkfz") : "" %>">
                   >
        </div>
        <div class="form-group">
            <label for="popupKennanh">Anhänger</label>
            <input type="text"
                   id="popupKennanh"
                   maxlength="15"
                     value="<%= session.getAttribute("kennanh") != null ? session.getAttribute("kennanh") : "" %>"
                   >
        </div>
        
        
        <div class="popup-buttons">
        	    <button type="button"
                    class="aktionen-btn"
                    onclick="saveKennzeichen();closeKennzeichen();openAktionenPopup();">
                &#128190; Speichern
            </button>
        
            <button type="button"
                    class="aktionen-btn"
                     onclick="saveKennzeichen();closeKennzeichen();openSignatur()">                
                ✍ Unterschrift erfassen
            </button>        
        </div>
    </div>
</div>

<!-- Protokoll Popup --> 
<div id="protokollPopup" class="popup" style="display: ;">
    <div class="popup-content">
        <h2>📋 Protokoll </h2>
        <h3>🚛 Fahrzeugdaten</h3>

	<div class="fahrzeugdaten">
	    <div>
	        <strong>LKW:</strong>
	        <span id="protokollKennkfz"></span>
	    </div>
	    
	    <div>
	        <strong>Anhänger:</strong>
	        <span id="protokollKennanh"></span>
	   </div>
	</div>
        <div id="protokollListe"></div>
        <br>
        <h3>Unterschrift</h3>

		<div class="signatur-vorschau">
		    <img id="protokollSignatur"
		         style="max-width:100%;
		                max-height:200px;">
		</div>

        <button type="button"
                class="aktionen-btn"
                onclick="closeProtokoll();openAktionenPopup();">
            ❌ Schließen
        </button>
        
        <button type="button"
	        class="aktionen-btn"
	        onclick="closeProtokoll();saveSignature();">
	        &#128190; Speichern
		</button>
        
    </div>
</div>

    <div class="card">

       <form id="frmFrachtbrief" action="frachtbrief" method="post">
            <label for="frachtbriefnummer">
                BDE LS  scannen oder eingeben
            </label>

            <input
                type="text"
                id="bdeLs"
                name="bdeLs"
                placeholder="Eingabe hier"
                autofocus>
                
	          <input type="hidden"
       				id="versionneu"
		       name="versionneu"
		       value="${bdeLs.versionNeu}">
		       			
          <input type="hidden" 
          		id="kennkfz" name="kennkfz">
          	
		 <input type="hidden" 
		 		id="kennanh" 
		 		name="kennanh">
		 		      
          <input type="hidden"
       			id="signatur"
       			name="signatur">
       	 <input type="hidden" 
       	 		id="webdruck" 
       	 		name="webdruck" 
       	 		value="false">	
       	 <input type="hidden" 
       	 		id="kennkfz" 
       	 		name="kennkfz">
		<input type="hidden" 
				id="kennanh" 
				name="kennanh">		
        </form>
    </div>
<!--  Anzeige Daten  -->
    <div class="card">    
    
        <h2> BDE LS  ${bdeLs.bdeLs} wurde erfasst </h2>
        <div class="info-grid">
            <div class="info-label">Kunde</div>
            <div class="info-value">${bdeLs.kuname}</div>
			<div class="info-label">KFZ-Kennzeichen</div>
			<div class="info-label"><span id="anzeigeKennkfz"></div>
			<div class="info-label">Anhänger</div>
			<div class="info-label"><span id="anzeigeKennanh"></div>		
		</div>

	<div>	
		<div class="canvasBereich">
	    	<div id="tableContainer"></div>
	</div>
	
<!--  	         
  <div id="signaturStatus" class="status">
    ${empty bdeLs.signaturDatei
      ? 'Status:  BDE - LS eingeben Unterschrift erfassen.'
      : 'Status: ✅ CMR wurde erstellt.'}
	</div>     
-->

	<button id="btnCmrDrucken"
        class="aktionen-btn"
        style="display:none;"
        onclick="saveSignature()">
    CMR drucken
</button>

<!--  Button Aktionen -->   
<button type="button"
        class="btn btn-signatur"
        onclick="openAktionenPopup()">
    ⚙️ Aktionen
</button>
</div>

<!-- Button Unterschrift 
<button
    type="button"
    class="btn btn-signatur"
    onclick="openSignatur()">
    ✍ Unterschrift erfassen
</button>
-->
<!-- Signatur-Popup -->
<div id="signaturPopup" class="popup">
    <div class="popup-content">
        <div class="popup-header">
            <h2>Unterschrift erfassen</h2>
        </div>
        <canvas id="signaturCanvas"
                width="800"
                height="300">
        </canvas>

        <div class="popup-buttons">

            <button type="button"
                    class="btn-popup"
                    onclick="clearCanvas()">
                Löschen
            </button>

            <button type="button"
                    class="aktionen-btn"
                    onclick="closeSignatur();openAktionenPopup()">
               &#128190; Speichern
            </button>

			<button type="button"
                    class="aktionen-btn"                 
                   onclick="closeSignatur();openProtokoll();">
                Protokoll
            </button>

        </div>

    </div>

</div>


<!-- Aktionen-Popup   <div id="signaturPopup" class="popup"> -->
<div id="aktionenPopup" class="popup" style="display:none;">

    <div class="popup-content">

        <h2>Aktionen</h2>
        

        <button type="button"
        	class="aktionen-btn"
        	onclick="closeAktionenPopup(); openKennzeichen();">
   			 🚛 Kennzeichen erfassen
		</button>
		<br>
        <button type="button"
         	id="btnSignatur" class="aktionen-btn"
         	onclick="closeAktionenPopup(); openSignatur();">
            🖍️ Unterschrift erfassen
        </button>

        
        
        <button type="button"
        	class="aktionen-btn"
        	onclick="closeAktionenPopup(); openProtokoll();">
    		📋 Protokoll anzeigen
</button>
        

        <button type="button" class="aktionen-btn"
                onclick="closeAktionenPopup()">
            ❌ Schließen
        </button>

    </div>
</div>


<!-- Testausgabe -->
<input type="hidden"
       value="<%= session.getAttribute("kennkfz") != null ? session.getAttribute("kennkfz") : "" %>">

<input type="hidden"
       value="<%= session.getAttribute("kennanh") != null ? session.getAttribute("kennanh") : "" %>">

    <div class="footer">
        Version 1.0 | Logistiksystem
    </div>

</div>

<div id="pdfOverlay" style="display:none;">
    <iframe id="pdfFrame"></iframe>
</div>
</body>
</html> 