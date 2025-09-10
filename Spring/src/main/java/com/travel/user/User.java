package com.travel.user;

import jakarta.persistence.*;
import lombok.Data;

@Entity @Table(name = "t_user")
@Data
public class User {
    @Id @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    @Column(unique = true, nullable = false)
    private String username;
    private String password;
    private String nickname;
    private String avatar;
    private String role;
}
