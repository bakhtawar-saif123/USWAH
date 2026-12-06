package com.uswah.backend.auth;

import java.util.UUID;

import com.uswah.backend.user.User;

import jakarta.validation.constraints.Email;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Size;

/** Request and response bodies for the auth endpoints (see docs/openapi.yaml). */
public final class AuthDtos {

    private AuthDtos() {
    }

    public record RegisterRequest(
            @NotBlank @Email @Size(max = 254) String email,
            // BCrypt only looks at the first 72 bytes, so longer passwords are refused.
            @NotBlank @Size(min = 8, max = 72) String password,
            @Size(max = 80) String displayName,
            @NotNull Boolean consent) {
    }

    public record LoginRequest(@NotBlank String email, @NotBlank String password) {
    }

    public record RefreshRequest(@NotBlank String refreshToken) {
    }

    public record UserDto(UUID id, String email, String displayName, String role) {
        public static UserDto from(User user) {
            return new UserDto(user.getId(), user.getEmail(), user.getDisplayName(), user.getRole());
        }
    }

    public record AuthResponse(String accessToken, String refreshToken, long expiresIn, UserDto user) {
    }
}
