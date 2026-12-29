package db;
import java.sql.*;

public class DBConnection {
    public static Connection getConn() {
        Connection con = null;
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            con = DriverManager.getConnection("jdbc:mysql://localhost:3306/donation_db", "root", "root75");
            System.out.println("Database Connected Successfully on Port 3306!");
        } catch (Exception e) {
            System.out.println("Connection Failed: " + e.getMessage());
            e.printStackTrace();
        }
        return con;
    }
}