package config;

import java.sql.*;


public class con {

    public static Connection getConnection() throws SQLException {

        String url = "jdbc:mysql://localhost:3306/schoolreportsdb";
        String user = "root";
        String pass = "pas3or";
        
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            throw new SQLException("MySQL driver not found", e);
        }
        return DriverManager.getConnection(url, user, pass);
    }

}
