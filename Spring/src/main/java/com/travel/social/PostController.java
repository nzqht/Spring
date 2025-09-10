package com.travel.social;

import com.travel.common.ApiResponse;
import com.travel.social.dto.CommentCreateRequest;
import com.travel.social.dto.PostCreateRequest;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.data.domain.PageRequest;
import org.springframework.web.bind.annotation.*;

import java.time.LocalDateTime;
import java.util.Map;

@RestController
@RequestMapping("/api/posts")
@RequiredArgsConstructor
public class PostController {

    private final PostRepository postRepository;
    private final CommentRepository commentRepository;
    private final LikeRepository likeRepository;

    @GetMapping
    public ApiResponse<Object> list(@RequestParam(defaultValue = "0") int page, @RequestParam(defaultValue = "10") int size) {
        return ApiResponse.ok(Map.of("items", postRepository.findAll(PageRequest.of(page, size)).getContent()));
    }

    @GetMapping("/{id}")
    public ApiResponse<Post> detail(@PathVariable Long id) {
        return ApiResponse.ok(postRepository.findById(id).orElseThrow(() -> new RuntimeException("动态不存在")));
    }

    @PostMapping
    public ApiResponse<Long> create(@Valid @RequestBody PostCreateRequest req) {
        var p = new Post();
        p.setAuthorId(0L);
        p.setContent(req.getContent());
        p.setImages(req.getImages());
        p.setLikeCount(0);
        p.setCommentCount(0);
        p.setCreatedAt(LocalDateTime.now());
        postRepository.save(p);
        return ApiResponse.ok(p.getId());
    }

    @DeleteMapping("/{id}")
    public ApiResponse<Boolean> delete(@PathVariable Long id) {
        postRepository.deleteById(id);
        return ApiResponse.ok(true);
    }

    @PostMapping("/{id}/like")
    public ApiResponse<Boolean> like(@PathVariable Long id, @RequestParam(defaultValue = "0") Long userId) {
        var post = postRepository.findById(id).orElseThrow(() -> new RuntimeException("动态不存在"));
        var exist = likeRepository.findByPostIdAndUserId(id, userId);
        if (exist.isPresent()) {
            likeRepository.delete(exist.get());
        } else {
            var rec = new LikeRecord();
            rec.setPostId(id);
            rec.setUserId(userId);
            likeRepository.save(rec);
        }
        post.setLikeCount((int) likeRepository.countByPostId(id));
        postRepository.save(post);
        return ApiResponse.ok(true);
    }

    @GetMapping("/{id}/comments")
    public ApiResponse<Object> comments(@PathVariable Long id) {
        return ApiResponse.ok(Map.of("items", commentRepository.findByPostIdOrderByIdAsc(id)));
    }

    @PostMapping("/{id}/comments")
    public ApiResponse<Long> addComment(@PathVariable Long id, @Valid @RequestBody CommentCreateRequest req) {
        postRepository.findById(id).orElseThrow(() -> new RuntimeException("动态不存在"));
        var c = new Comment();
        c.setPostId(id);
        c.setAuthorId(0L);
        c.setContent(req.getContent());
        c.setCreatedAt(LocalDateTime.now());
        commentRepository.save(c);
        return ApiResponse.ok(c.getId());
    }
}
