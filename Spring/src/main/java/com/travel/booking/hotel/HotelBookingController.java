package com.travel.booking.hotel;

import com.travel.common.ApiResponse;
import com.travel.booking.hotel.dto.CreateHotelBookingRequest;
import com.travel.booking.hotel.dto.HotelBookingResponse;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

import java.util.UUID;

@RestController
@RequestMapping("/api/hotel-bookings")
@RequiredArgsConstructor
public class HotelBookingController {

    private final HotelBookingRepository bookingRepository;
    private final RoomRepository roomRepository;

    @PostMapping
    public ApiResponse<HotelBookingResponse> create(@Valid @RequestBody CreateHotelBookingRequest req) {
        var room = roomRepository.findById(req.getRoomId()).orElseThrow(() -> new RuntimeException("房型不存在"));
        if (room.getStock() <= 0) throw new RuntimeException("库存不足");
        room.setStock(room.getStock() - 1);
        roomRepository.save(room);

        var order = new HotelBooking();
        order.setOrderNo(UUID.randomUUID().toString().replace("-", ""));
        order.setHotelId(req.getHotelId());
        order.setRoomId(req.getRoomId());
        order.setCheckinDate(req.getCheckinDate());
        order.setCheckoutDate(req.getCheckoutDate());
        order.setTotalAmount(room.getPrice());
        order.setStatus(0);
        bookingRepository.save(order);

        var resp = new HotelBookingResponse();
        resp.setOrderNo(order.getOrderNo());
        resp.setStatus(order.getStatus());
        resp.setTotalAmount(order.getTotalAmount());
        return ApiResponse.ok(resp);
    }

    @GetMapping("/{orderNo}")
    public ApiResponse<HotelBookingResponse> detail(@PathVariable String orderNo) {
        var order = bookingRepository.findByOrderNo(orderNo).orElseThrow(() -> new RuntimeException("订单不存在"));
        var resp = new HotelBookingResponse();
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
