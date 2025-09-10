package com.travel.booking.hotel;

import jakarta.persistence.*;
import lombok.Data;

@Entity @Table(name = "t_hotel")
@Data
public class Hotel {
    @Id @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    private String name;
    private String city;
    private String address;
    private Double rating;
}
