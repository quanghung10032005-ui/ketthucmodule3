package com.roomrental.dao;

import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

import com.roomrental.model.entity.RentalRoom;
import com.roomrental.util.DBConnection;

public class RentalRoomDAOImpl implements RentalRoomDAO {
    @Override
    public List<RentalRoom> searchRooms(String keyword) {
        List<RentalRoom> list = new ArrayList<>();
        boolean hasKeyword = (keyword != null && !keyword.trim().isEmpty());

        StringBuilder sql = new StringBuilder(
                "SELECT r.id, r.tenant_name, r.phone_number, r.start_date, " +
                        "r.payment_type_id, pt.name AS payment_type_name, r.note " +
                        "FROM rental_rooms r " +
                        "JOIN payment_types pt ON r.payment_type_id = pt.id ");

        if (hasKeyword) {
            sql.append("WHERE CONCAT('PT-', LPAD(r.id, 3, '0')) LIKE ? ")
                    .append("OR r.tenant_name LIKE ? ")
                    .append("OR r.phone_number LIKE ? ");
        }
        sql.append("ORDER BY r.id ASC");

        try (Connection conn = DBConnection.getConnection();
                PreparedStatement ps = conn.prepareStatement(sql.toString())) {

            if (hasKeyword) {
                String pattern = "%" + keyword + "%";
                ps.setString(1, pattern);
                ps.setString(2, pattern);
                ps.setString(3, pattern);
            }
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    RentalRoom room = new RentalRoom();
                    room.setId(rs.getInt("id"));
                    room.setTenantName(rs.getString("tenant_name"));
                    room.setPhoneNumber(rs.getString("phone_number"));
                    Date sqlDate = rs.getDate("start_date");
                    if (sqlDate != null) {
                        room.setStartDate(sqlDate.toLocalDate());
                    }
                    room.setPaymentTypeId(rs.getInt("payment_type_id"));
                    room.setPaymentTypeName(rs.getString("payment_type_name"));
                    room.setNote(rs.getString("note"));
                    list.add(room);
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }

    @Override
    public boolean insert(RentalRoom room) {
        String sql = "INSERT INTO rental_rooms (tenant_name, phone_number, start_date, payment_type_id, note) " +
                "VALUES (?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, room.getTenantName().trim());
            ps.setString(2, room.getPhoneNumber().trim());
            ps.setDate(3, Date.valueOf(room.getStartDate()));
            ps.setInt(4, room.getPaymentTypeId());
            ps.setString(5,
                    (room.getNote() != null && !room.getNote().trim().isEmpty()) ? room.getNote().trim() : null);

            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    @Override
    public boolean deleteByIds(List<Integer> ids) {
        if (ids == null || ids.isEmpty()) {
            return false;
        }

        String placeholders = String.join(",", Collections.nCopies(ids.size(), "?"));
        String sql = "DELETE FROM rental_rooms WHERE id IN (" + placeholders + ")";

        try (Connection conn = DBConnection.getConnection();
                PreparedStatement ps = conn.prepareStatement(sql)) {

            for (int i = 0; i < ids.size(); i++) {
                ps.setInt(i + 1, ids.get(i));
            }
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }

    }

    @Override
    public String getNextRoomCode() {
        String sql = "SELECT AUTO_INCREMENT FROM information_schema.TABLES " +
                "WHERE TABLE_SCHEMA = DATABASE() AND TABLE_NAME = 'rental_rooms'";
        try (Connection conn = DBConnection.getConnection();
                PreparedStatement ps = conn.prepareStatement(sql);
                ResultSet rs = ps.executeQuery()) {

            if (rs.next()) {
                int nextId = rs.getInt("AUTO_INCREMENT");
                if (nextId > 0) {
                    return String.format("PT-%03d", nextId);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return "PT-005";
    }
}
