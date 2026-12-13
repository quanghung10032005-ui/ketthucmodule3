package com.roomrental.dao;

import com.roomrental.model.entity.PaymentType;
import java.util.List;

public interface PaymentTypeDAO {

    List<PaymentType> findAll();

}