package com.uswah.backend.auth;

import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.security.SecureRandom;
import java.time.Instant;
import java.time.temporal.ChronoUnit;
import java.util.Base64;
import java.util.HexFormat;
import java.util.Optional;

import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.uswah.backend.auth.AuthDtos.AuthResponse;
import com.uswah.backend.auth.AuthDtos.LoginRequest;
import com.uswah.backend.auth.AuthDtos.RegisterRequest;
import com.uswah.backend.auth.AuthDtos.UserDto;
import com.uswah.backend.common.ApiException;
import com.uswah.backend.user.User;
import com.uswah.backend.user.UserRepository;

@Service
public class AuthService {

    private static final SecureRandom RANDOM = new SecureRandom();

    private final UserRepository users;
    private final RefreshTokenRepository refreshTokens;
    private final PasswordEncoder encoder;
    private final JwtService jwt;
    private final JwtProperties props;
    /** Compared against when the email is unknown, so login takes the same time either way. */
    private final String dummyHash;

    public AuthService(UserRepository users, RefreshTokenRepository refreshTokens, PasswordEncoder encoder,
                       JwtService jwt, JwtProperties props) {
        this.users = users;
        this.refreshTokens = refreshTokens;
        this.encoder = encoder;
        this.jwt = jwt;
        this.props = props;
        this.dummyHash = encoder.encode("not-a-real-password");
    }

    @Transactional
    public AuthResponse register(RegisterRequest req) {
        if (!Boolean.TRUE.equals(req.consent())) {
            throw ApiException.badRequest("consent_required", "You must accept the consent text to create an account");
        }
        String email = normalise(req.email());
        if (users.findByEmail(email).isPresent()) {
            throw ApiException.conflict("email_taken", "An account with this email already exists");
        }
        String displayName = (req.displayName() == null || req.displayName().isBlank())
                ? null : req.displayName().trim();
        User user = users.save(new User(email, encoder.encode(req.password()), displayName, Instant.now()));
        return issueTokens(user);
    }

    @Transactional
    public AuthResponse login(LoginRequest req) {
        Optional<User> found = users.findByEmail(normalise(req.email()));
        String hash = found.map(User::getPasswordHash).orElse(dummyHash);
        boolean passwordOk = encoder.matches(req.password(), hash);
        if (found.isEmpty() || !passwordOk || !found.get().isActive()) {
            // Same message for every failure, so the API does not reveal which emails have accounts.
            throw ApiException.unauthorized("invalid_credentials", "Invalid email or password");
        }
        return issueTokens(found.get());
    }

    /** Rotates the refresh token: the old one is revoked and a new pair is issued. */
    @Transactional(noRollbackFor = ApiException.class)
    public AuthResponse refresh(String rawToken) {
        Instant now = Instant.now();
        RefreshToken stored = refreshTokens.findByTokenHash(sha256Hex(rawToken))
                .orElseThrow(() -> ApiException.unauthorized("invalid_refresh_token", "Invalid refresh token"));
        if (stored.getRevokedAt() != null) {
            // A revoked token came back: it may have been stolen, so end every session of that user.
            refreshTokens.revokeAllForUser(stored.getUserId(), now);
            throw ApiException.unauthorized("invalid_refresh_token", "Invalid refresh token");
        }
        if (stored.getExpiresAt().isBefore(now)) {
            throw ApiException.unauthorized("invalid_refresh_token", "Refresh token expired");
        }
        User user = users.findById(stored.getUserId())
                .filter(User::isActive)
                .orElseThrow(() -> ApiException.unauthorized("invalid_refresh_token", "Invalid refresh token"));
        stored.setRevokedAt(now);
        return issueTokens(user);
    }

    @Transactional
    public void logout(String rawToken) {
        refreshTokens.findByTokenHash(sha256Hex(rawToken)).ifPresent(token -> {
            if (token.getRevokedAt() == null) {
                token.setRevokedAt(Instant.now());
            }
        });
    }

    private AuthResponse issueTokens(User user) {
        String rawRefresh = newRefreshToken();
        Instant expiresAt = Instant.now().plus(props.refreshTtlDays(), ChronoUnit.DAYS);
        refreshTokens.save(new RefreshToken(user.getId(), sha256Hex(rawRefresh), expiresAt));
        return new AuthResponse(jwt.createAccessToken(user), rawRefresh, jwt.accessTtlSeconds(), UserDto.from(user));
    }

    private static String normalise(String email) {
        return email.trim().toLowerCase();
    }

    private static String newRefreshToken() {
        byte[] bytes = new byte[32];
        RANDOM.nextBytes(bytes);
        return Base64.getUrlEncoder().withoutPadding().encodeToString(bytes);
    }

    static String sha256Hex(String value) {
        try {
            byte[] digest = MessageDigest.getInstance("SHA-256").digest(value.getBytes(StandardCharsets.UTF_8));
            return HexFormat.of().formatHex(digest);
        } catch (NoSuchAlgorithmException e) {
            throw new IllegalStateException("SHA-256 is not available", e);
        }
    }
}
