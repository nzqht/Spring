package com.travel.booking.ticket;

import com.travel.common.ApiResponse;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.PageRequest;
import org.springframework.web.bind.annotation.*;

import java.util.Map;

@RestController
@RequestMapping("/api/attractions")
@RequiredArgsConstructor
public class AttractionController {

    private final AttractionRepository attractionRepository;
    private final TicketTypeRepository ticketTypeRepository;

    @GetMapping
    public ApiResponse<Object> list(@RequestParam(defaultValue = "0") int page, @RequestParam(defaultValue = "10") int size) {
        return ApiResponse.ok(Map.of("items", attractionRepository.findAll(PageRequest.of(page, size)).getContent()));
    }

    @GetMapping("/{id}")
    public ApiResponse<Attraction> detail(@PathVariable Long id) {
        return ApiResponse.ok(attractionRepository.findById(id).orElseThrow(() -> new RuntimeException("景点不存在")));
    }

    @GetMapping("/{id}/tickets")
    public ApiResponse<Object> tickets(@PathVariable Long id) {
        return ApiResponse.ok(Map.of("items", ticketTypeRepository.findByAttractionId(id)));
    }
}
