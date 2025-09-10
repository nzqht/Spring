package com.travel.booking.hotel;

import jakarta.persistence.*;
import lombok.Data;

@Entity @Table(name = "t_room")
@Data
public class Room {
    @Id @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    private Long hotelId;
    private String roomType;
    private Integer capacity;
    private Integer stock;
    private Integer price;
}
