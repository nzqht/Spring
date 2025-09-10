package com.travel.recommend;

import com.travel.booking.hotel.HotelRepository;
import com.travel.booking.ticket.AttractionRepository;
import com.travel.guide.GuideRepository;
import com.travel.social.PostRepository;
import com.travel.common.ApiResponse;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

import java.util.Map;

@RestController
@RequestMapping("/api/recommend")
@RequiredArgsConstructor
public class RecommendController {

    private final GuideRepository guideRepository;
    private final HotelRepository hotelRepository;
    private final AttractionRepository attractionRepository;
    private final PostRepository postRepository;

    @GetMapping("/home")
    public ApiResponse<Object> home() {
        return ApiResponse.ok(Map.of(
                "hotGuides", guideRepository.findAll().stream().limit(6).toList(),
                "hotHotels", hotelRepository.findAll().stream().limit(6).toList(),
                "hotAttractions", attractionRepository.findAll().stream().limit(6).toList(),
                "hotPosts", postRepository.findAll().stream().limit(6).toList()
        ));
    }

    @GetMapping("/for-you")
    public ApiResponse<Object> forYou() {
        return home();
    }
}
