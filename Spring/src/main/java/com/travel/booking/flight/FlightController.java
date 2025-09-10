package com.travel.booking.flight;

import com.travel.common.ApiResponse;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.PageRequest;
import org.springframework.web.bind.annotation.*;

import java.util.Map;

@RestController
@RequestMapping("/api/flights")
@RequiredArgsConstructor
public class FlightController {

    private final FlightRepository flightRepository;

    @GetMapping
    public ApiResponse<Object> search(@RequestParam(required = false) String departCity,
                                      @RequestParam(required = false) String arriveCity,
                                      @RequestParam(defaultValue = "0") int page,
                                      @RequestParam(defaultValue = "10") int size) {
        return ApiResponse.ok(Map.of("items", flightRepository.findAll(PageRequest.of(page, size)).getContent()));
    }

    @GetMapping("/{id}")
    public ApiResponse<Flight> detail(@PathVariable Long id) {
        return ApiResponse.ok(flightRepository.findById(id).orElseThrow(() -> new RuntimeException("航班不存在")));
    }
}
