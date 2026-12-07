<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <link rel="stylesheet" href="../css/base.css">
        <link rel="stylesheet" href="../css/form.css">
        <link rel="stylesheet" href="../css/buttons.css">
        <link rel="stylesheet" href="../css/report.css">
        <title>Reporte de fallas</title>
    </head>
    <body>

        <header>
            <h1>Reporte de fallas laboratorio de computo</h1>
        </header>
        
        <form action="http://localhost:8080/ReportesDeFallas/processReport" method="POST">

            <div class="field">
                <label for="name">Nombre del alumno</label>
                <input type="text" id="name" name="name" maxlength="50" required>
            </div>

            <div class="field">
                <label>Tipo de falla</label>
                <div class="options">
                    <label><input type="radio" name="issue" value="Hardware" required> Hardware</label>
                    <label><input type="radio" name="issue" value="Software"> Software</label>
                    <label><input type="radio" name="issue" value="Red/Internet"> Red/Internet</label>
                    <label><input type="radio" name="issue" value="Periféricos"> Periféricos</label>
                </div>
            </div>

            <div class="pair">
                <div class="field">
                    <label for="grade">Grado</label>
                    <select id="grade" name="grade" required>
                        <option value=""></option>
                        <option value="1">1</option>
                        <option value="3">3</option>
                        <option value="5">5</option>
                    </select>
                </div>
                <div class="field">
                    <label for="group">Grupo</label>
                    <select id="group" name="group" required>
                        <option value=""></option>
                        <option value="A">A</option>
                        <option value="B">B</option>
                        <option value="C">C</option>
                        <option value="D">D</option>
                        <option value="E">E</option>
                        <option value="F">F</option>
                        <option value="G">G</option>
                        <option value="H">H</option>
                    </select>
                </div>
            </div>

            <div class="field">
                <label>Funciona ¿Si o no?</label>
                <div class="options">
                    <label><input type="radio" name="isWorking" value="1" required> Si</label>
                    <label><input type="radio" name="isWorking" value="0"> No</label>
                </div>
            </div>

            <div class="field">
                <label for="deviceNumber">Numero del equipo (1 a 30)</label>
                <input type="number" id="deviceNumber" name="deviceNumber" min="1" max="30" required>
            </div>

            <div class="field">
                <label>Componentes afectados (opcional)</label>
                <div class="options">
                    <label><input type="checkbox" name="componentsAffected" value="monitor"> Monitor</label>
                    <label><input type="checkbox" name="componentsAffected" value="teclado"> Teclado</label>
                    <label><input type="checkbox" name="componentsAffected" value="mouse"> Mouse</label>
                    <label><input type="checkbox" name="componentsAffected" value="cpu"> CPU</label>
                </div>
            </div>

            <div class="field full">
                <label for="comentary">Descripcion de falla (minimo 10 caracteres)</label>
                <textarea id="comentary" name="comentary" minlength="10" maxlength="200" required></textarea>
            </div>

            <input class="submit" type="submit" value="Enviar">

        </form>

        <footer>
            <div class="login">
                <a href="../index.jsp">Regresar</a>
            </div>
            <div class="login">
                <a href="login.jsp">Iniciar sesion</a>
            </div>
        </footer>

    </body>
</html>