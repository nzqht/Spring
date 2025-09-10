package com.travel.payment;

import com.travel.booking.flight.FlightBookingRepository;
import com.travel.booking.hotel.HotelBookingRepository;
import com.travel.booking.ticket.TicketBookingRepository;
import com.travel.common.ApiResponse;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

import java.util.Map;

@RestController
@RequestMapping("/api/payments")
@RequiredArgsConstructor
public class PaymentController {

    private final HotelBookingRepository hotelRepo;
    private final FlightBookingRepository flightRepo;
    private final TicketBookingRepository ticketRepo;

    @PostMapping("/{orderNo}/prepare")
    public ApiResponse<Map<String, Object>> prepare(@PathVariable String orderNo) {
        return ApiResponse.ok(Map.of("orderNo", orderNo, "paySign", "mock-sign", "channel", "MOCK"));
    }

    @GetMapping("/{orderNo}")
    public ApiResponse<Map<String, Object>> status(@PathVariable String orderNo) {
        var st = findStatus(orderNo);
        return ApiResponse.ok(Map.of("orderNo", orderNo, "status", st));
    }

    @PostMapping("/notify")
    public ApiResponse<Boolean> notifyPaid(@RequestParam String orderNo) {
        if (hotelRepo.findByOrderNo(orderNo).map(o -> { o.setStatus(1); hotelRepo.save(o); return true; }).orElse(false)) return ApiResponse.ok(true);
        if (flightRepo.findByOrderNo(orderNo).map(o -> { o.setStatus(1); flightRepo.save(o); return true; }).orElse(false)) return ApiResponse.ok(true);
        if (ticketRepo.findByOrderNo(orderNo).map(o -> { o.setStatus(1); ticketRepo.save(o); return true; }).orElse(false)) return ApiResponse.ok(true);
        throw new RuntimeException("订单不存在");
    }

    private int findStatus(String orderNo) {
        var h = hotelRepo.findByOrderNo(orderNo); if (h.isPresent()) return h.get().getStatus();
        var f = flightRepo.findByOrderNo(orderNo); if (f.isPresent()) return f.get().getStatus();
        var t = ticketRepo.findByOrderNo(orderNo); if (t.isPresent()) return t.get().getStatus();
        throw new RuntimeException("订单不存在");
    }
}
