package com.travel.booking.hotel;

import org.springframework.data.jpa.repository.JpaRepository;

import java.util.Optional;

public interface HotelRepository extends JpaRepository<Hotel, Long> {}
public interface RoomRepository extends JpaRepository<Room, Long> {}
public interface HotelBookingRepository extends JpaRepository<HotelBooking, Long> {
    Optional<HotelBooking> findByOrderNo(String orderNo);
}
