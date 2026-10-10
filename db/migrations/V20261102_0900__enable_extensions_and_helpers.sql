-- Owner: B2 (reviewed by B1)
-- Wave 1 / file 1: extensions and shared helper functions.
-- NOTE: CREATE EXTENSION needs a superuser (the Docker image user is one).
--       On a managed host, enable "vector" from the provider's dashboard first.

CREATE EXTENSION IF NOT EXISTS vector;

-- Keeps updated_at correct on any table that uses this trigger.
CREATE OR REPLACE FUNCTION set_updated_at() RETURNS trigger AS $$
BEGIN
    NEW.updated_at := now();
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;
