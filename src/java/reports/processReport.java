package reports;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/processReport")
public class processReport extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // 1. Atrapas el dato que viene del formulario
        String dato = request.getParameter("name");
        
        // 2. Haces lo que quieras con él (aquí solo lo imprimo en la consola de NetBeans)
        System.out.println("¡Dato recibido!: " + dato);
        
        // 3. (Opcional) Le dices al navegador que no muestre nada (pantalla en blanco)
        response.setStatus(HttpServletResponse.SC_NO_CONTENT);
    }
}