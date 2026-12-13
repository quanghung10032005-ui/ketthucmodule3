package com.roomrental.model.entity;

import java.time.LocalDate;
import java.time.format.DateTimeFormatter;

public class RentalRoom {

    private static final DateTimeFormatter DISPLAY_DATE_FORMATTER = DateTimeFormatter.ofPattern("dd-MM-yyyy");

    private int id;
    private String tenantName;
    private String phoneNumber;
    private LocalDate startDate;
    private int paymentTypeId;
    private String paymentTypeName;
    private String note;

    public RentalRoom() {
    }

    public RentalRoom(int id, String tenantName, String phoneNumber, LocalDate startDate,
            int paymentTypeId, String paymentTypeName, String note) {
        this.id = id;
        this.tenantName = tenantName;
        this.phoneNumber = phoneNumber;
        this.startDate = startDate;
        this.paymentTypeId = paymentTypeId;
        this.paymentTypeName = paymentTypeName;
        this.note = note;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getTenantName() {
        return tenantName;
    }

    public void setTenantName(String tenantName) {
        this.tenantName = tenantName;
    }

    public String getPhoneNumber() {
        return phoneNumber;
    }

    public void setPhoneNumber(String phoneNumber) {
        this.phoneNumber = phoneNumber;
    }

    public LocalDate getStartDate() {
        return startDate;
    }

    public void setStartDate(LocalDate startDate) {
        this.startDate = startDate;
    }

    public int getPaymentTypeId() {
        return paymentTypeId;
    }

    public void setPaymentTypeId(int paymentTypeId) {
        this.paymentTypeId = paymentTypeId;
    }

    public String getPaymentTypeName() {
        return paymentTypeName;
    }

    public void setPaymentTypeName(String paymentTypeName) {
        this.paymentTypeName = paymentTypeName;
    }

    public String getNote() {
        return note;
    }

    public void setNote(String note) {
        this.note = note;
    }

    public String getRoomCode() {
        return String.format("PT-%03d", id);
    }

    public String getFormattedStartDate() {
        if (this.startDate == null) {
            return "";
        }
        return this.startDate.format(DISPLAY_DATE_FORMATTER);

    }

}
