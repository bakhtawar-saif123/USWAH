package com.uswah.backend.auth;

import org.springframework.boot.context.properties.ConfigurationProperties;

/** Settings under app.jwt in application.yml. */
@ConfigurationProperties(prefix = "app.jwt")
public record JwtProperties(String secret, long accessTtlMinutes, long refreshTtlDays) {
}
