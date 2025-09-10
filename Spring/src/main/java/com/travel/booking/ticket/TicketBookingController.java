package com.travel.booking.ticket;

import com.travel.booking.ticket.dto.CreateTicketBookingRequest;
import com.travel.booking.ticket.dto.TicketBookingResponse;
import com.travel.common.ApiResponse;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

import java.util.UUID;

@RestController
@RequestMapping("/api/ticket-bookings")
@RequiredArgsConstructor
public class TicketBookingController {

    private final TicketTypeRepository typeRepository;
    private final TicketBookingRepository bookingRepository;

    @PostMapping
    public ApiResponse<TicketBookingResponse> create(@Valid @RequestBody CreateTicketBookingRequest req) {
        var type = typeRepository.findById(req.getTicketTypeId()).orElseThrow(() -> new RuntimeException("票种不存在"));
        if (!type.getAttractionId().equals(req.getAttractionId())) throw new RuntimeException("票种与景点不匹配");
        if (type.getStock() < req.getQuantity()) throw new RuntimeException("库存不足");
        type.setStock(type.getStock() - req.getQuantity());
        typeRepository.save(type);

        var order = new TicketBooking();
        order.setOrderNo(UUID.randomUUID().toString().replace("-", ""));
        order.setAttractionId(req.getAttractionId());
        order.setTicketTypeId(req.getTicketTypeId());
        order.setQuantity(req.getQuantity());
        order.setTotalAmount(type.getPrice() * req.getQuantity());
        order.setStatus(0);
        bookingRepository.save(order);

        var resp = new TicketBookingResponse();
        resp.setOrderNo(order.getOrderNo());
        resp.setStatus(order.getStatus());
        resp.setTotalAmount(order.getTotalAmount());
        return ApiResponse.ok(resp);
    }

    @GetMapping("/{orderNo}")
    public ApiResponse<TicketBookingResponse> detail(@PathVariable String orderNo) {
        var order = bookingRepository.findByOrderNo(orderNo).orElseThrow(() -> new RuntimeException("订单不存在"));
        var resp = new TicketBookingResponse();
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
