package com.travel.booking.hotel;

import com.travel.common.ApiResponse;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.PageRequest;
import org.springframework.web.bind.annotation.*;

import java.util.Map;

@RestController
@RequestMapping("/api/hotels")
@RequiredArgsConstructor
public class HotelController {

    private final HotelRepository hotelRepository;
    private final RoomRepository roomRepository;

    @GetMapping
    public ApiResponse<Object> list(@RequestParam(defaultValue = "0") int page, @RequestParam(defaultValue = "10") int size) {
        return ApiResponse.ok(Map.of("items", hotelRepository.findAll(PageRequest.of(page, size)).getContent()));
    }

    @GetMapping("/{id}")
    public ApiResponse<Hotel> detail(@PathVariable Long id) {
        return ApiResponse.ok(hotelRepository.findById(id).orElseThrow(() -> new RuntimeException("酒店不存在")));
    }

    @GetMapping("/{id}/rooms")
    public ApiResponse<Object> rooms(@PathVariable Long id) {
        return ApiResponse.ok(Map.of("items", roomRepository.findAll().stream().filter(r -> r.getHotelId().equals(id)).toList()));
    }
}
