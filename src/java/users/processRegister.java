package users;

import config.DAO;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/processRegister")
public class processRegister extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String base = request.getContextPath();

        // basic validation (email column is 255 chars)
        if (email == null || email.trim().isEmpty() || email.length() > 255
                || !email.contains("@")
                || password == null || password.length() < 6 || password.length() > 100) {
            response.sendRedirect(base + "/pages/sign.jsp?error=1");
            return;
        }

        email = email.trim();

        if (DAO.registerUser(email, password)) {
            request.getSession();
            request.changeSessionId();
            request.getSession().setAttribute("user", email);
            response.sendRedirect(base + "/pages/manageReports.jsp");
        } else {
            // email already exists or database error
            response.sendRedirect(base + "/pages/sign.jsp?error=1");
        }
    }
}