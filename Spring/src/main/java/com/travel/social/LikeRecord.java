package com.travel.social;

import jakarta.persistence.*;
import lombok.Data;

@Entity @Table(name = "t_like_record", uniqueConstraints = @UniqueConstraint(columnNames = {"postId","userId"}))
@Data
public class LikeRecord {
    @Id @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    private Long postId;
    private Long userId;
}
