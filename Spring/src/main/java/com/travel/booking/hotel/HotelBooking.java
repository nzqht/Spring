package com.travel.booking.hotel;

import jakarta.persistence.*;
import lombok.Data;

import java.time.LocalDate;

@Entity @Table(name = "t_hotel_booking")
@Data
public class HotelBooking {
    @Id @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    @Column(unique = true)
    private String orderNo;
    private Long userId;
    private Long hotelId;
    private Long roomId;
    private LocalDate checkinDate;
    private LocalDate checkoutDate;
    private Integer totalAmount;
    private Integer status;
}
