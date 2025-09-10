package com.travel.social.dto;

import jakarta.validation.constraints.NotBlank;
import lombok.Data;

@Data
public class PostCreateRequest {
    @NotBlank
    private String content;
    private String images;
}

@Data
public class CommentCreateRequest {
    @NotBlank
    private String content;
}
