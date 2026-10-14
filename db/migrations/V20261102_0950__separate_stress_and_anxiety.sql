-- Separate Stress and Anxiety into independent traits.
-- Preserve existing issue IDs to maintain foreign-key references.

BEGIN;

-- Keep the existing Stress ID so assessment and content references remain valid.
UPDATE issues
SET name = 'Stress'
WHERE id = 3
  AND code = 'stress';

-- Add Anxiety as a new, independent trait.
INSERT INTO issues (id, code, name)
VALUES (4, 'anxiety', 'Anxiety');

COMMIT;