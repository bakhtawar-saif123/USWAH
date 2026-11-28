-- Owner: B1 (reviewed by B2). Part of T007 (sub-problem mapping).
-- Each sub-topic of a trait must be scored on the same number of questions, or the one with more
-- questions wins by size. is_core = true means "scored"; false means "reserve, not scored".
ALTER TABLE assessment_nodes ADD COLUMN is_core boolean NOT NULL DEFAULT true;
