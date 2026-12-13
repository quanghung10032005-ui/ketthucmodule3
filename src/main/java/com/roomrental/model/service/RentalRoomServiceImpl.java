package com.roomrental.model.service;

import com.roomrental.dao.RentalRoomDAO;
import com.roomrental.dao.RentalRoomDAOImpl;
import com.roomrental.model.entity.RentalRoom;

import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.time.format.DateTimeParseException;
import java.time.format.ResolverStyle;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

public class RentalRoomServiceImpl implements RentalRoomService {

    private final RentalRoomDAO rentalRoomDAO = new RentalRoomDAOImpl();

    @Override
    public List<RentalRoom> searchRooms(String keyword) {
        return rentalRoomDAO.searchRooms(keyword);
    }

    @Override
    public Map<String, String> createRoom(RentalRoom room, String rawStartDate) {
        Map<String, String> errors = new LinkedHashMap<>();

        // 1. Validate Tên người thuê: bắt buộc, 5-50 ký tự, không số, không ký tự đặc
        // biệt
        String name = (room.getTenantName() != null) ? room.getTenantName().trim() : "";
        if (name.isEmpty()) {
            errors.put("tenantName", "Tên người thuê trọ không được để trống.");
        } else if (name.length() < 5 || name.length() > 50) {
            errors.put("tenantName", "Tên người thuê trọ phải có độ dài từ 5 đến 50 ký tự.");
        } else if (!name.matches("^[\\p{L}\\s]+$")) {
            errors.put("tenantName", "Tên người thuê trọ không được chứa ký tự số hoặc ký tự đặc biệt.");
        }

        // 2. Validate Số điện thoại: bắt buộc, chỉ gồm số, đúng 10 ký tự số
        String phone = (room.getPhoneNumber() != null) ? room.getPhoneNumber().trim() : "";
        if (phone.isEmpty()) {
            errors.put("phoneNumber", "Số điện thoại không được để trống.");
        } else if (!phone.matches("^[0-9]{10}$")) {
            errors.put("phoneNumber", "Số điện thoại phải là các ký tự số và có đúng 10 chữ số.");
        }

        // 3. Validate Ngày bắt đầu thuê: bắt buộc, định dạng dd-MM-yyyy (hoặc
        // yyyy-MM-dd từ input date), không nhận ngày quá khứ
        if (rawStartDate == null || rawStartDate.trim().isEmpty()) {
            errors.put("startDate", "Ngày bắt đầu thuê không được để trống.");
        } else {
            LocalDate parsedDate = parseFlexibleDate(rawStartDate.trim());
            if (parsedDate == null) {
                errors.put("startDate", "Ngày bắt đầu thuê không đúng định dạng dd-mm-yyyy.");
            } else if (parsedDate.isBefore(LocalDate.now())) {
                errors.put("startDate", "Ngày bắt đầu thuê không được nhỏ hơn ngày hiện tại.");
            } else {
                room.setStartDate(parsedDate);
            }
        }

        // 4. Validate Hình thức thanh toán: bắt buộc chọn 1 trong 3 lựa chọn
        if (room.getPaymentTypeId() < 1 || room.getPaymentTypeId() > 3) {
            errors.put("paymentTypeId", "Vui lòng chọn hình thức thanh toán hợp lệ.");
        }

        // 5. Validate Ghi chú: không bắt buộc, tối đa 200 ký tự
        String note = room.getNote();
        if (note != null && note.trim().length() > 200) {
            errors.put("note", "Ghi chú không được vượt quá 200 ký tự.");
        }

        if (errors.isEmpty()) {
            boolean inserted = rentalRoomDAO.insert(room);
            if (!inserted) {
                errors.put("system", "Không thể lưu thông tin thuê trọ vào cơ sở dữ liệu. Vui lòng thử lại!");
            }
        }

        return errors;
    }

    @Override
    public boolean deleteRooms(List<Integer> ids) {
        return rentalRoomDAO.deleteByIds(ids);
    }

    @Override
    public String getNextRoomCode() {
        return rentalRoomDAO.getNextRoomCode();
    }

    private LocalDate parseFlexibleDate(String input) {
        // Hỗ trợ định dạng dd-MM-uuuu (strict) theo đề bài
        try {
            DateTimeFormatter dmy = DateTimeFormatter.ofPattern("dd-MM-uuuu").withResolverStyle(ResolverStyle.STRICT);
            return LocalDate.parse(input, dmy);
        } catch (DateTimeParseException ignored) {
        }
        // Hỗ trợ định dạng chuẩn ISO yyyy-MM-dd từ <input type="date">
        try {
            return LocalDate.parse(input, DateTimeFormatter.ISO_LOCAL_DATE);
        } catch (DateTimeParseException ignored) {
        }
        return null;
    }
}