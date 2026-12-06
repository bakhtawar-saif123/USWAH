-- Safety stop ends an assessment as 'stopped' so the user can start a new one.
-- The one-open-per-user index only covers 'in_progress', so stopped rows no longer block.
ALTER TABLE assessments DROP CONSTRAINT assessments_status_chk;

ALTER TABLE assessments
    ADD CONSTRAINT assessments_status_chk
    CHECK (status IN ('in_progress', 'completed', 'stopped'));

ALTER TABLE assessments ADD COLUMN stopped_at timestamptz;

ALTER TABLE assessments
    ADD CONSTRAINT assessments_stopped_chk
    CHECK (status <> 'stopped' OR stopped_at IS NOT NULL);
    