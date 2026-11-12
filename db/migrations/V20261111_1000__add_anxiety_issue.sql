-- Owner: B1 and B2 together (shared lookup table, agreed on the call).
-- Adds Anxiety as its own issue so the app has the four traits from the ERD:
-- Anger (1), Patience (2), Stress (3), Anxiety (4).
-- Decision D14 in docs/DECISIONS.md.

INSERT INTO issues (id, code, name) VALUES
    (4, 'anxiety', 'Anxiety')
ON CONFLICT (id) DO NOTHING;
