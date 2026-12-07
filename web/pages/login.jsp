<%-- 
    Document   : login
    Created on : 4 dic 2026, 19:35:19
    Author     : Pvzbf
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <link rel="stylesheet" href="../css/base.css">
        <link rel="stylesheet" href="../css/auth.css">
        <title>Iniciar sesion</title>
    </head>
    <body class="auth">

        <main class="card">
            <img class="avatar" src="../img/avatar.svg" alt="">

            <% if (request.getParameter("error") != null) { %>
                <p class="message bad">Correo o contraseña incorrectos.</p>
            <% } %>

            <form action="http://localhost:8080/ReportesDeFallas/processLogin" method="POST">

                <div class="field">
                    <label for="email">Usuario</label>
                    <input type="email" id="email" name="email" placeholder="Ingrese su correo electronico" required>
                </div>

                <div class="field">
                    <label for="password">Contraseña</label>
                    <input type="password" id="password" name="password" placeholder="Ingrese su contraseña" required>
                </div>

                <input type="submit" value="Iniciar sesion">

            </form>

            <div class="links">
                <a href="../index.jsp">Regresar</a>
                <a href="sign.jsp">Registrarse</a>
            </div>
        </main>

    </body>
</html>