<!--  Erstellt im Laufe des Jashres 2026 -->>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%
    // Alte Session komplett löschen
    session.invalidate();

    // Neue Session erzeugen
    session = request.getSession(true);
%>

<%
    // BdeSession aus der HTTP-Session holen
    kleinbdels.model.BdeSession bde =
        (kleinbdels.model.BdeSession) session.getAttribute("bde");

    // Browser-Caching deaktivieren
    response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
    response.setHeader("Pragma", "no-cache");
    response.setDateHeader("Expires", 0);
%>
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
}

.card h2 {
    margin-top: 0;
    color: #003366;
}

#txtScannerEingabe {
    width: 100%;
    padding: 15px;
    font-size: 24px;
    box-sizing: border-box;
    border: 2px solid #c0c0c0;
    border-radius: 6px;
}

.hinweis {
    margin-bottom: 15px;
    padding: 15px;
    background: #fff8e1;
    border-left: 6px solid #ffc107;
    border-radius: 6px;
    font-size: 18px;
}

.footer {
    text-align: center;
    color: #666;
    margin-top: 20px;
}
</style>

<!DOCTYPE html>
<html lang="de">
<head>
    <meta charset="UTF-8">
    <title>BDE Login</title>

    <style>
        body {
            font-family: Arial, sans-serif;
            font-size: 22px;
            padding: 40px;
        }
        #txtScannerEingabe {
            width: 400px;
            height: 40px;
            font-size: 22px;
        }
        .hinweis {
            color: red;
            margin-bottom: 20px;111qwqwqwqw
        }
    </style>
</head>

<body>

<div class="container">

    <div class="header">
        👤 Mitarbeiter Login
    </div>

    <div class="card">

        <% if (bde != null && bde.getHinweisma() != null) { %>
            <div class="hinweis">
                Hinweis: <%= bde.getHinweisma() %>
            </div>
        <% } %>

        <h2>Mitarbeiter anmelden</h2>

        <form action="<%= request.getContextPath() %>/loginCheck"
              method="post">

            <input
                type="text"
                id="txtScannerEingabe"
                name="txtScannerEingabe"
                placeholder="Personalnummer scannen..."
                autofocus>

        </form>

    </div>

    <div class="footer">
        Version 1.0 | Logistiksystem
    </div>

</div>

<script>
document.getElementById("txtScannerEingabe")
    .addEventListener("keydown", function(e) {

    if (e.key === "Enter") {
        e.preventDefault();
        this.form.submit();
    }
});
</script>

</body>
</html>
