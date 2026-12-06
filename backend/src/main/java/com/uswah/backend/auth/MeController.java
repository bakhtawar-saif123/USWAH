package com.uswah.backend.auth;

import java.util.UUID;

import org.springframework.security.core.annotation.AuthenticationPrincipal;
import org.springframework.security.oauth2.jwt.Jwt;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RestController;

import com.uswah.backend.auth.AuthDtos.UserDto;
import com.uswah.backend.common.ApiException;
import com.uswah.backend.user.User;
import com.uswah.backend.user.UserRepository;

@RestController
public class MeController {

    private final UserRepository users;

    public MeController(UserRepository users) {
        this.users = users;
    }

    /** Returns the signed-in user. The Flutter app can call this to check a stored token still works. */
    @GetMapping("/me")
    public UserDto me(@AuthenticationPrincipal Jwt jwt) {
        return users.findById(UUID.fromString(jwt.getSubject()))
                .filter(User::isActive)
                .map(UserDto::from)
                .orElseThrow(() -> ApiException.unauthorized("unauthorized", "Account not found"));
    }
}
