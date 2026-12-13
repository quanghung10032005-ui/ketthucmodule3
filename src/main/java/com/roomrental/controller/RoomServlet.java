package com.roomrental.controller;

import com.roomrental.dao.PaymentTypeDAO;
import com.roomrental.dao.PaymentTypeDAOImpl;
import com.roomrental.model.entity.PaymentType;
import com.roomrental.model.entity.RentalRoom;
import com.roomrental.model.service.RentalRoomService;
import com.roomrental.model.service.RentalRoomServiceImpl;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

@WebServlet(name = "RoomServlet", urlPatterns = { "/rooms", "" })
public class RoomServlet extends HttpServlet {

    private final RentalRoomService roomService = new RentalRoomServiceImpl();
    private final PaymentTypeDAO paymentTypeDAO = new PaymentTypeDAOImpl();

    private void loadPageData(HttpServletRequest req, String keyword) {
        req.setAttribute("rooms", roomService.searchRooms(keyword));
        req.setAttribute("paymentTypes", paymentTypeDAO.findAll());
        req.setAttribute("nextRoomCode", roomService.getNextRoomCode());
        req.setAttribute("today", LocalDate.now().toString());
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String keyword = req.getParameter("keyword");
        loadPageData(req, keyword);
        RequestDispatcher dispatcher = req.getRequestDispatcher("/WEB-INF/views/room/list.jsp");
        dispatcher.forward(req, resp);

    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String action = req.getParameter("action");

        if ("create".equals(action)) {
            handleCreate(req, resp);
        } else if ("delete".equals(action)) {
            handleDelete(req, resp);
        } else {
            resp.sendRedirect(req.getContextPath() + "/rooms");
        }
    }

    private void handleCreate(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        RentalRoom room = new RentalRoom();
        room.setTenantName(req.getParameter("tenantName"));
        room.setPhoneNumber(req.getParameter("phoneNumber"));
        room.setNote(req.getParameter("note"));

        String rawStartDate = req.getParameter("startDate");
        int paymentTypeId = 0;
        try {
            paymentTypeId = Integer.parseInt(req.getParameter("paymentTypeId"));
        } catch (NumberFormatException ignored) {
        }
        room.setPaymentTypeId(paymentTypeId);

        Map<String, String> errors = roomService.createRoom(room, rawStartDate);

        if (errors.isEmpty()) {
            resp.sendRedirect(req.getContextPath() + "/rooms?success=create");
        } else {
            // Giữ lại dữ liệu đã nhập và bật cờ tự mở lại Modal Tạo mới
            loadPageData(req, null);
            req.setAttribute("errors", errors);
            req.setAttribute("oldRoom", room);
            req.setAttribute("oldStartDate", rawStartDate);
            req.setAttribute("openCreateModal", true);
            req.getRequestDispatcher("/WEB-INF/views/room/list.jsp").forward(req, resp);
        }
    }

    private void handleDelete(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        String[] rawIds = req.getParameterValues("roomIds");
        List<Integer> ids = new ArrayList<>();

        if (rawIds != null) {
            for (String rawId : rawIds) {
                try {
                    ids.add(Integer.parseInt(rawId));
                } catch (NumberFormatException ignored) {
                }
            }
        }

        if (!ids.isEmpty() && roomService.deleteRooms(ids)) {
            resp.sendRedirect(req.getContextPath() + "/rooms?success=delete");
        } else {
            resp.sendRedirect(req.getContextPath() + "/rooms?error=delete");
        }
    }
}
