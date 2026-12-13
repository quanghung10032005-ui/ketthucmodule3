package com.roomrental.dao;

import com.roomrental.model.entity.PaymentType;
import com.roomrental.util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class PaymentTypeDAOImpl implements PaymentTypeDAO {
    @Override
    public List<PaymentType> findAll() {
        List<PaymentType> list = new ArrayList<>();
        String sql = "SELECT id,name FROM payment_types ORDER BY id ASC";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement ps = conn.prepareStatement(sql);
                ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                int id = rs.getInt("id");
                String name = rs.getString("name");
                list.add(new PaymentType(id, name));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }
}
