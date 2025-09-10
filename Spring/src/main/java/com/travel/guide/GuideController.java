package com.travel.guide;

import com.travel.common.ApiResponse;
import com.travel.guide.dto.GuideCreateRequest;
import com.travel.guide.dto.GuideResponse;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.beans.BeanUtils;
import org.springframework.data.domain.PageRequest;
import org.springframework.web.bind.annotation.*;

import java.time.LocalDateTime;
import java.util.Map;

@RestController
@RequestMapping("/api/guides")
@RequiredArgsConstructor
public class GuideController {

    private final GuideRepository guideRepository;

    @GetMapping
    public ApiResponse<Object> list(@RequestParam(defaultValue = "0") int page, @RequestParam(defaultValue = "10") int size) {
        return ApiResponse.ok(Map.of("items", guideRepository.findAll(PageRequest.of(page, size)).getContent()));
    }

    @GetMapping("/{id}")
    public ApiResponse<GuideResponse> detail(@PathVariable Long id) {
        Guide g = guideRepository.findById(id).orElseThrow(() -> new RuntimeException("攻略不存在"));
        GuideResponse vo = new GuideResponse();
        BeanUtils.copyProperties(g, vo);
        return ApiResponse.ok(vo);
    }

    @PostMapping
    public ApiResponse<Long> create(@Valid @RequestBody GuideCreateRequest req) {
        Guide g = new Guide();
        g.setTitle(req.getTitle());
        g.setContent(req.getContent());
        g.setDestinationId(req.getDestinationId());
        g.setTags(req.getTags());
        g.setStatus(1);
        g.setCreatedAt(LocalDateTime.now());
        g.setUpdatedAt(LocalDateTime.now());
        guideRepository.save(g);
        return ApiResponse.ok(g.getId());
    }

    @PutMapping("/{id}")
    public ApiResponse<Boolean> update(@PathVariable Long id, @Valid @RequestBody GuideCreateRequest req) {
        var g = guideRepository.findById(id).orElseThrow(() -> new RuntimeException("攻略不存在"));
        g.setTitle(req.getTitle());
        g.setContent(req.getContent());
        g.setDestinationId(req.getDestinationId());
        g.setTags(req.getTags());
        g.setUpdatedAt(LocalDateTime.now());
        guideRepository.save(g);
        return ApiResponse.ok(true);
    }

    @DeleteMapping("/{id}")
    public ApiResponse<Boolean> delete(@PathVariable Long id) {
        guideRepository.deleteById(id);
        return ApiResponse.ok(true);
    }
}
