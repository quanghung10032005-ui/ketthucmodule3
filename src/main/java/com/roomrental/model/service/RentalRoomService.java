package com.roomrental.model.service;

import com.roomrental.model.entity.RentalRoom;
import java.util.List;
import java.util.Map;

public interface RentalRoomService {
    List<RentalRoom> searchRooms(String keyword);

    Map<String, String> createRoom(RentalRoom room, String rawStartDate);

    boolean deleteRooms(List<Integer> ids);

    String getNextRoomCode();
}