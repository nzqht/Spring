package com.travel.booking.ticket.dto;

import jakarta.validation.constraints.Min;
import jakarta.validation.constraints.NotNull;
import lombok.Data;

@Data
public class CreateTicketBookingRequest {
    @NotNull
    private Long attractionId;
    @NotNull
    private Long ticketTypeId;
    @Min(1)
    private Integer quantity;
}

@Data
public class TicketBookingResponse {
    private String orderNo;
    private Integer status;
    private Integer totalAmount;
}
