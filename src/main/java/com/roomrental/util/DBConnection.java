package com.roomrental.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {
    private static final String Url = "jdbc:mysql://localhost:3306/room_rental_db";
    private static final String name = "root";
    private static final String pass = "Quanghung1003@";

    public static Connection getConnection() throws SQLException {
        return DriverManager.getConnection(Url, name, pass);
    }

}
