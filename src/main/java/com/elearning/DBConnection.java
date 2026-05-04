package com.elearning;

import java.sql.Connection;
import java.sql.DriverManager;

public class DBConnection {
    public static Connection getConnection() {
        Connection con = null;

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");

            con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/elearning_db",
                "root",
                "devroot"   // 👈 your password
            );

            System.out.println("Database connected successfully"); // debug

        } catch (Exception e) {
            e.printStackTrace(); // 👈 VERY IMPORTANT
        }

        return con;
    }
}