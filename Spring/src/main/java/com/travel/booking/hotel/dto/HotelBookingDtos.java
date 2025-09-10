package com.travel.booking.hotel.dto;

import jakarta.validation.constraints.Future;
import jakarta.validation.constraints.NotNull;
import lombok.Data;

import java.time.LocalDate;

@Data
public class CreateHotelBookingRequest {
    @NotNull
    private Long hotelId;
    @NotNull
    private Long roomId;
    @NotNull @Future
    private LocalDate checkinDate;
    @NotNull @Future
    private LocalDate checkoutDate;
}

@Data
public class HotelBookingResponse {
    private String orderNo;
    private Integer status;
    private Integer totalAmount;
}
