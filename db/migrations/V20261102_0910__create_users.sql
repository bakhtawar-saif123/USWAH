-- Owner: B1 (reviewed by B2)
-- Wave 1 / file 2: users and refresh tokens.
-- Rule: deleting a user must remove all of that user's data (privacy promise),
--       so every user-owned table uses ON DELETE CASCADE.

CREATE TABLE users (
    id             uuid         PRIMARY KEY DEFAULT gen_random_uuid(),
    email          varchar(254) NOT NULL,
    password_hash  varchar(100) NOT NULL,              -- BCrypt hash (60 chars), never plain text
    display_name   varchar(80),
    role           varchar(10)  NOT NULL DEFAULT 'USER',
    consent_at     timestamptz  NOT NULL,              -- when the user accepted the consent text
    is_active      boolean      NOT NULL DEFAULT true,
    created_at     timestamptz  NOT NULL DEFAULT now(),
    updated_at     timestamptz  NOT NULL DEFAULT now(),
    CONSTRAINT users_role_chk  CHECK (role IN ('USER', 'ADMIN', 'SCHOLAR')),
    CONSTRAINT users_email_chk CHECK (position('@' IN email) > 1)
);

-- Case-insensitive uniqueness: Ali@x.com and ali@x.com are the same account.
CREATE UNIQUE INDEX users_email_lower_uq ON users (lower(email));

CREATE TRIGGER users_set_updated_at
    BEFORE UPDATE ON users
    FOR EACH ROW EXECUTE FUNCTION set_updated_at();

CREATE TABLE refresh_tokens (
    id          uuid        PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id     uuid        NOT NULL REFERENCES users (id) ON DELETE CASCADE,
    token_hash  char(64)    NOT NULL UNIQUE,           -- SHA-256 hex of the token; store the hash, not the token
    expires_at  timestamptz NOT NULL,
    revoked_at  timestamptz,
    created_at  timestamptz NOT NULL DEFAULT now()
);

CREATE INDEX refresh_tokens_user_idx ON refresh_tokens (user_id);
