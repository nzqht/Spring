package com.travel.booking.ticket;

import jakarta.persistence.*;
import lombok.Data;

@Entity @Table(name = "t_ticket_type")
@Data
public class TicketType {
    @Id @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    private Long attractionId;
    private String name;
    private Integer stock;
    private Integer price;
}
