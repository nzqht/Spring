package com.travel.user;

import com.travel.common.ApiResponse;
import com.travel.security.JwtService;
import com.travel.user.dto.AuthRequest;
import com.travel.user.dto.AuthResponse;
import com.travel.user.dto.RegisterRequest;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.web.bind.annotation.*;

import java.util.Map;

@RestController
@RequestMapping("/api/auth")
@RequiredArgsConstructor
public class AuthController {

    private final UserRepository userRepository;
    private final PasswordEncoder passwordEncoder;
    private final JwtService jwtService;

    @PostMapping("/register")
    public ApiResponse<Long> register(@Valid @RequestBody RegisterRequest req) {
        userRepository.findByUsername(req.getUsername()).ifPresent(u -> { throw new RuntimeException("用户名已存在"); });
        User u = new User();
        u.setUsername(req.getUsername());
        u.setPassword(passwordEncoder.encode(req.getPassword()));
        u.setNickname(req.getNickname());
        u.setRole("USER");
        userRepository.save(u);
        return ApiResponse.ok(u.getId());
    }

    @PostMapping("/login")
    public ApiResponse<AuthResponse> login(@Valid @RequestBody AuthRequest req) {
        User u = userRepository.findByUsername(req.getUsername()).orElseThrow(() -> new RuntimeException("用户不存在"));
        if (!passwordEncoder.matches(req.getPassword(), u.getPassword())) throw new RuntimeException("密码错误");
        String token = jwtService.generate(String.valueOf(u.getId()), Map.of("role", u.getRole(), "username", u.getUsername()));
        AuthResponse r = new AuthResponse();
        r.setToken(token);
        return ApiResponse.ok(r);
    }
}
