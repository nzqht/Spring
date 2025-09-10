package com.travel.booking.flight.dto;

import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import lombok.Data;

@Data
public class CreateFlightBookingRequest {
    @NotNull
    private Long flightId;
    @NotBlank
    private String passengerName;
    @NotBlank
    private String idCard;
}

@Data
public class FlightBookingResponse {
    private String orderNo;
    private Integer status;
    private Integer totalAmount;
}
