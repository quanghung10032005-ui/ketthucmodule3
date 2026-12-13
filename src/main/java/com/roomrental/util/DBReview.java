package com.roomrental.util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

/**
 * FILE MẪU CẤU HÌNH DATABASE (Dùng để tham khảo cấu trúc trên GitHub)
 * Hướng dẫn khi clone dự án về máy:
 * 1. Tạo file DBConnection.java trong cùng package này (copy nội dung từ
 * DBReview.java).
 * 2. Đổi tên class thành DBConnection và điền thông số MySQL thực tế của bạn.
 */
public class DBReview {

    // Cấu hình MySQL Localhost
    private static final String URL = "jdbc:mysql://localhost:3306/YOUR_DATABASE_NAME?useSSL=false&allowPublicKeyRetrieval=true&useUnicode=true&characterEncoding=UTF-8&serverTimezone=Asia/Ho_Chi_Minh";

    // Hoặc cấu hình MySQL Cloud (Aiven):
    // private static final String URL =
    // "jdbc:mysql://YOUR_HOST:YOUR_PORT/YOUR_DATABASE_NAME?sslMode=REQUIRED&useUnicode=true&characterEncoding=UTF-8&serverTimezone=Asia/Ho_Chi_Minh";

    private static final String USER = "YOUR_USERNAME";
    private static final String PASSWORD = "YOUR_PASSWORD";

    public static Connection getConnection() throws SQLException {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            throw new SQLException("Không tìm thấy MySQL JDBC Driver", e);
        }
        return DriverManager.getConnection(URL, USER, PASSWORD);
    }
}
