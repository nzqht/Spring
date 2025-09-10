package com.travel.booking.flight;

import jakarta.persistence.*;
import lombok.Data;

import java.time.LocalDateTime;

@Entity @Table(name = "t_flight")
@Data
public class Flight {
    @Id @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    private String flightNo;
    private String departCity;
    private String arriveCity;
    private LocalDateTime departTime;
    private LocalDateTime arriveTime;
    private String cabin;
    private Integer stock;
    private Integer price;
}
