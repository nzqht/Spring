package com.travel.booking.flight;

import com.travel.booking.flight.dto.CreateFlightBookingRequest;
import com.travel.booking.flight.dto.FlightBookingResponse;
import com.travel.common.ApiResponse;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

import java.util.UUID;

@RestController
@RequestMapping("/api/flight-bookings")
@RequiredArgsConstructor
public class FlightBookingController {

    private final FlightRepository flightRepository;
    private final FlightBookingRepository bookingRepository;

    @PostMapping
    public ApiResponse<FlightBookingResponse> create(@Valid @RequestBody CreateFlightBookingRequest req) {
        var flight = flightRepository.findById(req.getFlightId()).orElseThrow(() -> new RuntimeException("航班不存在"));
        if (flight.getStock() <= 0) throw new RuntimeException("库存不足");

        flight.setStock(flight.getStock() - 1);
        flightRepository.save(flight);

        var order = new FlightBooking();
        order.setOrderNo(UUID.randomUUID().toString().replace("-", ""));
        order.setFlightId(req.getFlightId());
        order.setPassengerName(req.getPassengerName());
        order.setIdCard(req.getIdCard());
        order.setTotalAmount(flight.getPrice());
        order.setStatus(0);
        bookingRepository.save(order);

        var resp = new FlightBookingResponse();
        resp.setOrderNo(order.getOrderNo());
        resp.setStatus(order.getStatus());
        resp.setTotalAmount(order.getTotalAmount());
        return ApiResponse.ok(resp);
    }

    @GetMapping("/{orderNo}")
    public ApiResponse<FlightBookingResponse> detail(@PathVariable String orderNo) {
        var order = bookingRepository.findByOrderNo(orderNo).orElseThrow(() -> new RuntimeException("订单不存在"));
        var resp = new FlightBookingResponse();
        resp.setOrderNo(order.getOrderNo());
        resp.setStatus(order.getStatus());
        resp.setTotalAmount(order.getTotalAmount());
        return ApiResponse.ok(resp);
    }

    @PostMapping("/{orderNo}/cancel")
    public ApiResponse<Boolean> cancel(@PathVariable String orderNo) {
        var order = bookingRepository.findByOrderNo(orderNo).orElseThrow(() -> new RuntimeException("订单不存在"));
        if (order.getStatus() == 1) throw new RuntimeException("已支付不可直接取消");
        order.setStatus(2);
        bookingRepository.save(order);
        return ApiResponse.ok(true);
    }
}
