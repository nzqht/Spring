package com.travel.booking.flight;

import jakarta.persistence.*;
import lombok.Data;

@Entity @Table(name = "t_flight_booking")
@Data
public class FlightBooking {
    @Id @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    @Column(unique = true)
    private String orderNo;
    private Long userId;
    private Long flightId;
    private String passengerName;
    private String idCard;
    private Integer totalAmount;
    private Integer status;
}
