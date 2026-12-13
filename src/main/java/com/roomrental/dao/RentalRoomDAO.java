package com.roomrental.dao;

import com.roomrental.model.entity.RentalRoom;
import java.util.List;

public interface RentalRoomDAO {
    List<RentalRoom> searchRooms(String keyword);

    boolean insert(RentalRoom room);

    boolean deleteByIds(List<Integer> ids);

    String getNextRoomCode();
}