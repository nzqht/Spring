package com.travel.booking.ticket;

import jakarta.persistence.*;
import lombok.Data;

@Entity @Table(name = "t_attraction")
@Data
public class Attraction {
    @Id @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    private String name;
    private String city;
    private String address;
    private String cover;
    private Double rating;
}
