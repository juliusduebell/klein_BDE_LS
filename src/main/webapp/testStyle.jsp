<!DOCTYPE html>
<html lang="de">
<head>
<meta charset="UTF-8">
<title>BDE Anmeldung</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Segoe UI',Arial,sans-serif;
}

body{
    background:#0f172a;
    min-height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    color:#f8fafc;
}

.login-card{
    width:450px;
    background:#1e293b;
    border:1px solid #334155;
    border-radius:20px;
    padding:40px;
    box-shadow:0 20px 50px rgba(0,0,0,0.5);
}

.logo{
    text-align:center;
    margin-bottom:20px;
}

.logo img{
    max-width:180px;
}

h1{
    text-align:center;
    color:#ffffff;
    margin-bottom:10px;
    font-size:32px;
}

.subtitle{
    text-align:center;
    color:#94a3b8;
    margin-bottom:30px;
    font-size:16px;
}

.input-group{
    margin-bottom:25px;
}

.input-group input{
    width:100%;
    padding:18px;
    font-size:26px;
    background:#0f172a;
    color:#ffffff;
    border:2px solid #334155;
    border-radius:12px;
    outline:none;
    transition:all .2s ease;
}

.input-group input::placeholder{
    color:#64748b;
}

.input-group input:focus{
    border-color:#3b82f6;
    box-shadow:0 0 20px rgba(59,130,246,.35);
}

.btn-login{
    width:100%;
    padding:18px;
    background:#2563eb;
    color:white;
    border:none;
    border-radius:12px;
    font-size:20px;
    font-weight:600;
    cursor:pointer;
    transition:.2s;
}

.btn-login:hover{
    background:#1d4ed8;
}

.footer{
    margin-top:25px;
    text-align:center;
    color:#64748b;
    font-size:13px;
}

</style>
</head>

<body>

<div class="login-card">

    <h1>BDE Login</h1>

    <div class="subtitle">
        Personalnummer scannen
    </div>

    <form action="<%= request.getContextPath() %>/loginCheck"
          method="post">

        <div class="input-group">
            <input
                type="text"
                id="txtScannerEingabe"
                name="txtScannerEingabe"
                placeholder="Personalnummer scannen..."
                autofocus>
        </div>

        <button type="submit" class="btn-login">
            Anmelden
        </button>

    </form>

    <div class="footer">
        Klein BDE • Logistics System
    </div>

</div>

</body>
</html>