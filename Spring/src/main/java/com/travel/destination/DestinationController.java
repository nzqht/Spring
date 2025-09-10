package com.travel.destination;

import com.travel.common.ApiResponse;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.PageRequest;
import org.springframework.web.bind.annotation.*;

import java.util.Map;

@RestController
@RequestMapping("/api/destinations")
@RequiredArgsConstructor
public class DestinationController {

    private final DestinationRepository repository;

    @GetMapping
    public ApiResponse<Object> list(@RequestParam(defaultValue = "0") int page, @RequestParam(defaultValue = "10") int size) {
        return ApiResponse.ok(Map.of("items", repository.findAll(PageRequest.of(page, size)).getContent()));
    }

    @GetMapping("/{id}")
    public ApiResponse<Destination> detail(@PathVariable Long id) {
        return ApiResponse.ok(repository.findById(id).orElseThrow(() -> new RuntimeException("目的地不存在")));
    }
}
