<%-- 
    Document   : sign
    Created on : 6 dic 2026, 13:23:14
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
        <title>Registrarse</title>
    </head>
    <body class="auth">

        <main class="card">
            <img class="avatar" src="../img/avatar.svg" alt="">

            <% if (request.getParameter("error") != null) { %>
                <p class="message bad">No se pudo registrar. El correo ya existe o la contraseña tiene menos de 6 caracteres.</p>
            <% } %>

            <form action="http://localhost:8080/ReportesDeFallas/processRegister" method="POST">

                <div class="field">
                    <label for="email">Correo</label>
                    <input type="email" id="email" name="email" placeholder="Ingrese su correo electronico" required>
                </div>

                <div class="field">
                    <label for="password">Contraseña (minimo 6 caracteres)</label>
                    <input type="password" id="password" name="password" minlength="6" placeholder="Cree su contraseña" required>
                </div>

                <input type="submit" value="Registrarse">

            </form>

            <div class="links">
                <a href="../index.jsp">Regresar</a>
                <a href="login.jsp">Ya tengo cuenta</a>
            </div>
        </main>

    </body>
</html>