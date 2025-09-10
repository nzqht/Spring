package com.travel.booking.ticket;

import jakarta.persistence.*;
import lombok.Data;

@Entity @Table(name = "t_ticket_booking")
@Data
public class TicketBooking {
    @Id @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    @Column(unique = true)
    private String orderNo;
    private Long userId;
    private Long attractionId;
    private Long ticketTypeId;
    private Integer quantity;
    private Integer totalAmount;
    private Integer status;
}
