package com.travel.admin;

import com.travel.destination.Destination;
import com.travel.destination.DestinationRepository;
import com.travel.guide.GuideRepository;
import com.travel.booking.hotel.Hotel;
import com.travel.booking.hotel.HotelRepository;
import com.travel.common.ApiResponse;
import lombok.RequiredArgsConstructor;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/admin")
@RequiredArgsConstructor
public class AdminController {

    private final DestinationRepository destinationRepository;
    private final GuideRepository guideRepository;
    private final HotelRepository hotelRepository;

    @PostMapping("/destinations")
    public ApiResponse<Long> addDestination(@RequestBody Destination d) {
        destinationRepository.save(d);
        return ApiResponse.ok(d.getId());
    }

    @PutMapping("/destinations/{id}")
    public ApiResponse<Boolean> updateDestination(@PathVariable Long id, @RequestBody Destination d) {
        var exist = destinationRepository.findById(id).orElseThrow(() -> new RuntimeException("目的地不存在"));
        exist.setName(d.getName());
        exist.setCountry(d.getCountry());
        exist.setType(d.getType());
        exist.setCover(d.getCover());
        exist.setDescription(d.getDescription());
        destinationRepository.save(exist);
        return ApiResponse.ok(true);
    }

    @PostMapping("/guides/{id}/audit")
    public ApiResponse<Boolean> auditGuide(@PathVariable Long id, @RequestParam Integer status) {
        var g = guideRepository.findById(id).orElseThrow(() -> new RuntimeException("攻略不存在"));
        g.setStatus(status);
        guideRepository.save(g);
        return ApiResponse.ok(true);
    }

    @PostMapping("/hotels")
    public ApiResponse<Long> addHotel(@RequestBody Hotel h) {
        hotelRepository.save(h);
        return ApiResponse.ok(h.getId());
    }
}
