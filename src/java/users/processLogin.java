package users;

import config.DAO;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/processLogin")
public class processLogin extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String base = request.getContextPath();

        if (email == null || email.trim().isEmpty() || password == null || password.isEmpty()) {
            response.sendRedirect(base + "/pages/login.jsp?error=1");
            return;
        }

        email = email.trim();

        if (DAO.login(email, password)) {
            request.getSession();
            request.changeSessionId();
            request.getSession().setAttribute("user", email);
            response.sendRedirect(base + "/pages/manageReports.jsp");
        } else {
            response.sendRedirect(base + "/pages/login.jsp?error=1");
        }
    }
}