package com.uswah.backend.auth;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertFalse;
import static org.junit.jupiter.api.Assertions.assertNotEquals;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.ArgumentMatchers.eq;
import static org.mockito.Mockito.mock;
import static org.mockito.Mockito.never;
import static org.mockito.Mockito.verify;
import static org.mockito.Mockito.when;

import java.time.Instant;
import java.util.Optional;
import java.util.UUID;

import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import org.mockito.ArgumentCaptor;
import org.springframework.http.HttpStatus;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.security.crypto.password.PasswordEncoder;

import com.uswah.backend.auth.AuthDtos.AuthResponse;
import com.uswah.backend.auth.AuthDtos.LoginRequest;
import com.uswah.backend.auth.AuthDtos.RegisterRequest;
import com.uswah.backend.common.ApiException;
import com.uswah.backend.user.User;
import com.uswah.backend.user.UserRepository;

/** Pure unit tests: repositories are mocked, so no database is needed. */
class AuthServiceTest {

    private final UserRepository users = mock(UserRepository.class);
    private final RefreshTokenRepository tokens = mock(RefreshTokenRepository.class);
    private final PasswordEncoder encoder = new BCryptPasswordEncoder(4); // low cost keeps tests fast
    private final JwtService jwt = mock(JwtService.class);
    private AuthService service;

    @BeforeEach
    void setUp() {
        when(jwt.createAccessToken(any())).thenReturn("access-token");
        when(jwt.accessTtlSeconds()).thenReturn(900L);
        when(users.save(any(User.class))).thenAnswer(i -> i.getArgument(0));
        when(tokens.save(any(RefreshToken.class))).thenAnswer(i -> i.getArgument(0));
        service = new AuthService(users, tokens, encoder, jwt, new JwtProperties("x".repeat(40), 15, 30));
    }

    private ApiException failure(Runnable action) {
        return assertThrows(ApiException.class, action::run);
    }

    // ---- register ----

    @Test
    void registerCreatesUserWithHashedPasswordAndLowercaseEmail() {
        when(users.findByEmail("ali@example.com")).thenReturn(Optional.empty());

        AuthResponse response = service.register(new RegisterRequest("  Ali@Example.com ", "password123", "Ali", true));

        assertEquals("ali@example.com", response.user().email());
        assertEquals("access-token", response.accessToken());
        assertFalse(response.refreshToken().isBlank());

        ArgumentCaptor<User> saved = ArgumentCaptor.forClass(User.class);
        verify(users).save(saved.capture());
        assertNotEquals("password123", saved.getValue().getPasswordHash());
        assertTrue(encoder.matches("password123", saved.getValue().getPasswordHash()));
    }

    @Test
    void registerRejectsDuplicateEmail() {
        User existing = new User("ali@example.com", "hash", null, Instant.now());
        when(users.findByEmail("ali@example.com")).thenReturn(Optional.of(existing));

        ApiException ex = failure(() ->
                service.register(new RegisterRequest("ali@example.com", "password123", null, true)));

        assertEquals(HttpStatus.CONFLICT, ex.getStatus());
        assertEquals("email_taken", ex.getCode());
        verify(users, never()).save(any());
    }

    @Test
    void registerRequiresConsent() {
        ApiException ex = failure(() ->
                service.register(new RegisterRequest("ali@example.com", "password123", null, false)));

        assertEquals(HttpStatus.BAD_REQUEST, ex.getStatus());
        assertEquals("consent_required", ex.getCode());
        verify(users, never()).save(any());
    }

    // ---- login ----

    @Test
    void loginSucceedsWithCorrectPassword() {
        User user = new User("ali@example.com", encoder.encode("password123"), "Ali", Instant.now());
        when(users.findByEmail("ali@example.com")).thenReturn(Optional.of(user));

        AuthResponse response = service.login(new LoginRequest("Ali@Example.com", "password123"));

        assertEquals("access-token", response.accessToken());
        assertNotNull(response.refreshToken());
    }

    @Test
    void loginWithWrongPasswordAndUnknownEmailGiveTheSameError() {
        User user = new User("ali@example.com", encoder.encode("password123"), null, Instant.now());
        when(users.findByEmail("ali@example.com")).thenReturn(Optional.of(user));
        when(users.findByEmail("nobody@example.com")).thenReturn(Optional.empty());

        ApiException wrongPassword = failure(() -> service.login(new LoginRequest("ali@example.com", "wrong-pass")));
        ApiException unknownEmail = failure(() -> service.login(new LoginRequest("nobody@example.com", "password123")));

        assertEquals(HttpStatus.UNAUTHORIZED, wrongPassword.getStatus());
        assertEquals("invalid_credentials", wrongPassword.getCode());
        assertEquals(wrongPassword.getCode(), unknownEmail.getCode());
        assertEquals(wrongPassword.getMessage(), unknownEmail.getMessage());
    }

    // ---- refresh ----

    private RefreshToken storedToken(UUID userId, String raw, Instant expiresAt) {
        RefreshToken token = new RefreshToken(userId, AuthService.sha256Hex(raw), expiresAt);
        when(tokens.findByTokenHash(AuthService.sha256Hex(raw))).thenReturn(Optional.of(token));
        return token;
    }

    @Test
    void refreshRotatesTheToken() {
        UUID userId = UUID.randomUUID();
        RefreshToken stored = storedToken(userId, "raw-token", Instant.now().plusSeconds(3600));
        when(users.findById(userId)).thenReturn(Optional.of(new User("ali@example.com", "hash", null, Instant.now())));

        AuthResponse response = service.refresh("raw-token");

        assertNotNull(stored.getRevokedAt());                     // old token is now revoked
        assertNotEquals("raw-token", response.refreshToken());    // and a new one was issued
        verify(tokens).save(any(RefreshToken.class));
    }

    @Test
    void reusingARevokedTokenEndsAllSessionsOfThatUser() {
        UUID userId = UUID.randomUUID();
        RefreshToken stored = storedToken(userId, "stolen-token", Instant.now().plusSeconds(3600));
        stored.setRevokedAt(Instant.now().minusSeconds(60));

        ApiException ex = failure(() -> service.refresh("stolen-token"));

        assertEquals(HttpStatus.UNAUTHORIZED, ex.getStatus());
        verify(tokens).revokeAllForUser(eq(userId), any(Instant.class));
    }

    @Test
    void expiredRefreshTokenIsRejected() {
        storedToken(UUID.randomUUID(), "old-token", Instant.now().minusSeconds(1));

        ApiException ex = failure(() -> service.refresh("old-token"));

        assertEquals("invalid_refresh_token", ex.getCode());
    }

    @Test
    void unknownRefreshTokenIsRejected() {
        when(tokens.findByTokenHash(any())).thenReturn(Optional.empty());

        ApiException ex = failure(() -> service.refresh("never-issued"));

        assertEquals(HttpStatus.UNAUTHORIZED, ex.getStatus());
    }

    // ---- logout ----

    @Test
    void logoutRevokesTheToken() {
        RefreshToken stored = storedToken(UUID.randomUUID(), "raw-token", Instant.now().plusSeconds(3600));

        service.logout("raw-token");

        assertNotNull(stored.getRevokedAt());
    }
}
