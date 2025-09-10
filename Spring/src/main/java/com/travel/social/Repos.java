package com.travel.social;

import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.Optional;

public interface PostRepository extends JpaRepository<Post, Long> {}
public interface CommentRepository extends JpaRepository<Comment, Long> {
    List<Comment> findByPostIdOrderByIdAsc(Long postId);
}
public interface LikeRepository extends JpaRepository<LikeRecord, Long> {
    Optional<LikeRecord> findByPostIdAndUserId(Long postId, Long userId);
    long countByPostId(Long postId);
}
