
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">

<head>

    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Brokian Performance | Login</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', sans-serif;
        }

        body {
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            background: linear-gradient(135deg, #103B63, #20D3B7);
        }

        .login-card {
            width: 420px;
            max-width: 95%;
            background: white;
            border-radius: 20px;
            padding: 45px;
            text-align: center;
            box-shadow: 0 15px 35px rgba(0,0,0,.18);
        }

        .login-card img {
            width: 140px;
            margin-bottom: 10px;
        }

        h1 {
            color: #12315D;
            font-weight: bold;
            margin-bottom: 10px;
        }

        p {
            color: #666;
            margin-bottom: 25px;
        }

        .form-control {
            height: 50px;
            margin-bottom: 18px;
            border-radius: 10px;
        }

        .btn-login {
            background: #20D3B7;
            color: white;
            font-weight: bold;
            height: 50px;
            border: none;
            border-radius: 10px;
        }

        .btn-login:hover {
            background: #15b89f;
            color: white;
        }

        .footer {
            margin-top: 20px;
            font-size: 13px;
            color: #888;
        }

    </style>

<style>.password-wrap{position:relative}.password-wrap input{padding-right:48px}.password-toggle{position:absolute;right:8px;top:50%;transform:translateY(-50%);border:0;background:transparent;color:#52677a;padding:6px;line-height:1;cursor:pointer}.password-toggle:focus-visible{outline:2px solid #159c83;border-radius:4px}.password-wrap{display:flow-root}.password-wrap .password-toggle{top:19px}.login-card .password-wrap .password-toggle{top:25px}</style><link rel="stylesheet" href="${pageContext.request.contextPath}/css/mobile.css">
<script defer src="${pageContext.request.contextPath}/js/mobile.js"></script>
</head>

<body>

<div class="login-card">

    <img src="${pageContext.request.contextPath}/img/brokian.png"
         alt="Brokian">

    <h1>Brokian Performance</h1>

    <p>Sistema Integral de Gestión del Desempeño</p>

    <% if (request.getAttribute("errorLogin") != null || request.getAttribute("error") != null
            || request.getParameter("error") != null) { %>

        <div class="alert alert-danger" role="alert">
            No fue posible iniciar sesión.
            Verifica tu usuario y contraseña.
        </div>

    <% } %>

    <form action="${pageContext.request.contextPath}/login"
          method="post">

        <input
            type="text"
            id="usuario"
            name="usuario"
            class="form-control"
            placeholder="Usuario"
            autocomplete="username"
            required>

        <div class="password-wrap"><input
            type="password"
            id="password"
            name="password"
            class="form-control"
            placeholder="Contraseña"
            autocomplete="current-password"
            required><button type="button" class="password-toggle" aria-label="Mostrar contraseña" aria-pressed="false"><svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M2 12s3.5-7 10-7 10 7 10 7-3.5 7-10 7-10-7-10-7Z"/><circle cx="12" cy="12" r="3"/><path class="eye-slash" d="M3 3l18 18" style="display:none"/></svg></button></div>

        <button
            class="btn btn-login w-100"
            type="submit">

            Iniciar sesión

        </button>

    </form>

    <div class="footer">

        © 2026 Brokian Performance

    </div>

</div>

<script>(function(){function setVisible(b,show){const input=b.parentElement.querySelector('input');input.type=show?'text':'password';b.setAttribute('aria-pressed',String(show));b.setAttribute('aria-label',show?'Ocultar contraseña':'Mostrar contraseña');b.querySelector('.eye-slash').style.display=show?'':'none';}document.querySelectorAll('.password-toggle').forEach(function(b){b.addEventListener('click',function(){setVisible(b,b.parentElement.querySelector('input').type==='password');});const f=b.closest('form');if(f)f.addEventListener('reset',function(){setVisible(b,false);});});})();</script></body>

</html>
