package com.travel.search;

import com.travel.booking.flight.FlightRepository;
import com.travel.booking.hotel.HotelRepository;
import com.travel.booking.ticket.AttractionRepository;
import com.travel.guide.GuideRepository;
import com.travel.common.ApiResponse;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

import java.util.Map;

@RestController
@RequestMapping("/api/search")
@RequiredArgsConstructor
public class SearchController {

    private final GuideRepository guideRepository;
    private final HotelRepository hotelRepository;
    private final FlightRepository flightRepository;
    private final AttractionRepository attractionRepository;

    @GetMapping
    public ApiResponse<Object> search(@RequestParam String q) {
        return ApiResponse.ok(Map.of(
                "guides", guideRepository.findAll().stream().limit(10).toList(),
                "hotels", hotelRepository.findAll().stream().limit(10).toList(),
                "flights", flightRepository.findAll().stream().limit(10).toList(),
                "attractions", attractionRepository.findAll().stream().limit(10).toList()
        ));
    }
}
