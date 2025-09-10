package com.travel.guide.dto;

import jakarta.validation.constraints.NotBlank;
import lombok.Data;

@Data
public class GuideCreateRequest {
    @NotBlank
    private String title;
    @NotBlank
    private String content;
    private Long destinationId;
    private String tags;
}

@Data
public class GuideResponse {
    private Long id;
    private String title;
    private String content;
    private String tags;
    private Long destinationId;
    private Long authorId;
}
