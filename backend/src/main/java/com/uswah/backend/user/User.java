package com.uswah.backend.user;

import java.time.Instant;
import java.util.UUID;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

/** Maps the users table (db/migrations/V20261102_0910__create_users.sql). */
@Entity
@Table(name = "users")
public class User {

    @Id
    @GeneratedValue(strategy = GenerationType.UUID)
    private UUID id;

    @Column(nullable = false, length = 254)
    private String email;

    @Column(name = "password_hash", nullable = false, length = 100)
    private String passwordHash;

    @Column(name = "display_name", length = 80)
    private String displayName;

    @Column(nullable = false, length = 10)
    private String role = "USER";

    @Column(name = "consent_at", nullable = false)
    private Instant consentAt;

    @Column(name = "is_active", nullable = false)
    private boolean active = true;

    // Filled by database defaults and the updated_at trigger, so Hibernate never writes them.
    @Column(name = "created_at", insertable = false, updatable = false)
    private Instant createdAt;

    @Column(name = "updated_at", insertable = false, updatable = false)
    private Instant updatedAt;

    protected User() {
        // required by JPA
    }

    public User(String email, String passwordHash, String displayName, Instant consentAt) {
        this.email = email;
        this.passwordHash = passwordHash;
        this.displayName = displayName;
        this.consentAt = consentAt;
    }

    public UUID getId() {
        return id;
    }

    public String getEmail() {
        return email;
    }

    public String getPasswordHash() {
        return passwordHash;
    }

    public String getDisplayName() {
        return displayName;
    }

    public String getRole() {
        return role;
    }

    public Instant getConsentAt() {
        return consentAt;
    }

    public boolean isActive() {
        return active;
    }

    public Instant getCreatedAt() {
        return createdAt;
    }

    public Instant getUpdatedAt() {
        return updatedAt;
    }
}
