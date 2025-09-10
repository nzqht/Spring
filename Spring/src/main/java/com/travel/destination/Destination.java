package com.travel.destination;

import jakarta.persistence.*;
import lombok.Data;

@Entity @Table(name = "t_destination")
@Data
public class Destination {
    @Id @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    private String name;
    private String country;
    private String type;
    private String cover;
    private String description;
}
