package com.uswah.backend.auth;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertNotNull;
import static org.junit.jupiter.api.Assertions.assertThrows;

import java.nio.charset.StandardCharsets;
import java.time.Instant;
import java.util.UUID;

import javax.crypto.SecretKey;
import javax.crypto.spec.SecretKeySpec;

import org.junit.jupiter.api.Test;
import org.springframework.security.oauth2.jose.jws.MacAlgorithm;
import org.springframework.security.oauth2.jwt.Jwt;
import org.springframework.security.oauth2.jwt.JwtDecoder;
import org.springframework.security.oauth2.jwt.JwtException;
import org.springframework.security.oauth2.jwt.NimbusJwtDecoder;
import org.springframework.security.oauth2.jwt.NimbusJwtEncoder;
import org.springframework.test.util.ReflectionTestUtils;

import com.nimbusds.jose.jwk.source.ImmutableSecret;
import com.uswah.backend.user.User;

class JwtServiceTest {

    private static final String SECRET = "unit-test-secret-that-is-at-least-32-bytes-long";

    private static SecretKey key(String secret) {
        return new SecretKeySpec(secret.getBytes(StandardCharsets.UTF_8), "HmacSHA256");
    }

    private static JwtDecoder decoder(String secret) {
        return NimbusJwtDecoder.withSecretKey(key(secret)).macAlgorithm(MacAlgorithm.HS256).build();
    }

    private JwtService service() {
        return new JwtService(new NimbusJwtEncoder(new ImmutableSecret<>(key(SECRET))),
                new JwtProperties(SECRET, 15, 30));
    }

    private User userWithId(UUID id) {
        User user = new User("ali@example.com", "hash", "Ali", Instant.now());
        ReflectionTestUtils.setField(user, "id", id);
        return user;
    }

    @Test
    void tokenCarriesSubjectRoleAndExpiry() {
        UUID id = UUID.randomUUID();
        String token = service().createAccessToken(userWithId(id));

        Jwt jwt = decoder(SECRET).decode(token);
        assertEquals(id.toString(), jwt.getSubject());
        assertEquals("USER", jwt.getClaimAsString("role"));
        assertNotNull(jwt.getExpiresAt());
    }

    @Test
    void tokenSignedWithAnotherKeyIsRejected() {
        String token = service().createAccessToken(userWithId(UUID.randomUUID()));
        JwtDecoder other = decoder("a-completely-different-secret-of-32-bytes-or-more");
        assertThrows(JwtException.class, () -> other.decode(token));
    }

    @Test
    void accessTtlIsReportedInSeconds() {
        assertEquals(900L, service().accessTtlSeconds());
    }
}
