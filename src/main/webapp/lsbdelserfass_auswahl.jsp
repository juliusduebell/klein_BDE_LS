<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Anwendungsauswahl</title>

<meta name="viewport" content="width=device-width, initial-scale=1.0">

<style>

body {
    margin: 0;
    padding: 0;
    font-family: Arial, Helvetica, sans-serif;
    background-color: #f0f4f8;
}

.header {
    background-color: #005a9e;
    color: white;
    text-align: center;
    padding: 20px;
    font-size: 32px;
    font-weight: bold;
}

.container {
    padding: 30px;
    max-width: 800px;
    margin: auto;
}

.info {
    text-align: center;
    font-size: 24px;
    margin-bottom: 30px;
}

.menuButton {
    display: block;
    width: 100%;
    height: 120px;

    margin-bottom: 25px;

    border: none;
    border-radius: 12px;

    font-size: 32px;
    font-weight: bold;

    cursor: pointer;
}

.scanButton {
    background-color: #28a745;
    color: white;
}

.scanButton:hover {
    background-color: #218838;
}

.frachtButton {
    background-color: #007bff;
    color: white;
}

.frachtButton:hover {
    background-color: #0069d9;
}

.logoutButton {
    background-color: #dc3545;
    color: white;
}

.logoutButton:hover {
    background-color: #c82333;
}

.footer {
    text-align: center;
    margin-top: 50px;
    color: #666;
    font-size: 18px;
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
    window.location.href = "logout.jsp";
}

</script>

</head>

<body>

<div class="header">
    Mobile Logistik
</div>

<div class="container">

    <div class="info">
        Bitte Anwendung auswählen
    </div>

    <button
        class="menuButton scanButton"
        onclick="starteScanner();">
        Wareneingang / Barcode Scannen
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

</body>
</html>