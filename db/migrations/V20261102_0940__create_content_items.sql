-- Owner: B2 (reviewed by B1)
-- Wave 1 / file 5: the verified corpus that retrieval searches.
--
-- Decisions recorded in docs/DECISIONS.md:
--   * Embedding size is vector(1024) because BGE-M3 produces 1024 dimensions.
--     If you choose another model, change the number BEFORE this migration is merged.
--   * 'status' is the approval flag. Retrieval and user-facing APIs must use status = 'approved'.
--   * Only a SCHOLAR user may approve; editing approved text sends the item back to 'verified'.

CREATE TABLE content_items (
    id                  uuid          PRIMARY KEY DEFAULT gen_random_uuid(),
    type                varchar(10)   NOT NULL,
    reference           varchar(80)   NOT NULL UNIQUE,          -- e.g. quran:3:134, or a hadith reference
    source_name         varchar(80)   NOT NULL,                 -- API or book the text was taken from
    source_item_id      varchar(80),                            -- id inside that source (so text is never retyped)
    source_note         varchar(200),                           -- licence / terms note
    arabic              text,
    translation         text          NOT NULL,
    translation_source  varchar(120)  NOT NULL,
    tafsir_snippet      text,
    tafsir_source       varchar(120),
    grading             varchar(40),                            -- hadith grading
    modern_translation  text,                                   -- "Modern Behavioral Translation" shown to the user
    action_step         text,                                   -- small practical step linked to the item
    issue_id            smallint      NOT NULL REFERENCES issues (id),
    difficulty          varchar(6)    NOT NULL DEFAULT 'easy',
    status              varchar(10)   NOT NULL DEFAULT 'candidate',
    approved_by         uuid          REFERENCES users (id),
    approved_at         timestamptz,
    embedding           vector(1024),
    embedding_model     varchar(60),
    embedded_at         timestamptz,
    created_at          timestamptz   NOT NULL DEFAULT now(),
    updated_at          timestamptz   NOT NULL DEFAULT now(),
    CONSTRAINT content_items_type_chk       CHECK (type IN ('quran', 'hadith', 'seerah', 'dua')),
    CONSTRAINT content_items_difficulty_chk CHECK (difficulty IN ('easy', 'medium', 'hard')),
    CONSTRAINT content_items_status_chk     CHECK (status IN ('candidate', 'verified', 'approved', 'rejected')),
    CONSTRAINT content_items_tafsir_src_chk CHECK (tafsir_snippet IS NULL OR tafsir_source IS NOT NULL),
    CONSTRAINT content_items_embedding_chk  CHECK (embedding IS NULL OR embedding_model IS NOT NULL),
    -- Rules that must hold before anything can be shown to users:
    CONSTRAINT content_items_approved_chk CHECK (
        status <> 'approved' OR (
            approved_by IS NOT NULL
            AND approved_at IS NOT NULL
            AND (type = 'seerah' OR arabic IS NOT NULL)          -- Quran, hadith, dua need Arabic text
            AND (type <> 'hadith' OR grading IS NOT NULL)        -- hadith need a grading
        )
    )
);

-- Many-to-many: which sub-problems an item helps with (drives tag filtering).
CREATE TABLE content_item_sub_problems (
    content_item_id  uuid    NOT NULL REFERENCES content_items (id) ON DELETE CASCADE,
    sub_problem_id   integer NOT NULL REFERENCES sub_problems (id),
    PRIMARY KEY (content_item_id, sub_problem_id)
);
CREATE INDEX content_item_sub_problems_sp_idx ON content_item_sub_problems (sub_problem_id);

-- Fast "approved items for this issue" lookups (the filter every retrieval call uses).
CREATE INDEX content_items_approved_issue_idx ON content_items (issue_id) WHERE status = 'approved';
CREATE INDEX content_items_status_idx ON content_items (status);

-- Vector index (cosine distance). At about 60 rows an exact scan is already instant,
-- but the index keeps the design ready for growth. Rows with NULL embedding are skipped.
CREATE INDEX content_items_embedding_hnsw
    ON content_items USING hnsw (embedding vector_cosine_ops)
    WITH (m = 16, ef_construction = 64);

-- Guard: approval rules enforced inside the database, so no code path can bypass them.
CREATE OR REPLACE FUNCTION content_items_guard() RETURNS trigger AS $$
BEGIN
    NEW.updated_at := now();

    IF NEW.status = 'approved' THEN
        IF NOT EXISTS (SELECT 1 FROM users u WHERE u.id = NEW.approved_by AND u.role = 'SCHOLAR') THEN
            RAISE EXCEPTION 'Only a SCHOLAR user can approve content (approved_by = %)', NEW.approved_by;
        END IF;
        IF NEW.approved_at IS NULL THEN
            NEW.approved_at := now();
        END IF;
    END IF;

    -- Editing the text of an approved item sends it back for review.
    IF TG_OP = 'UPDATE' AND OLD.status = 'approved' AND NEW.status = 'approved' THEN
        IF (NEW.type, NEW.reference, NEW.arabic, NEW.translation, NEW.translation_source,
            NEW.tafsir_snippet, NEW.tafsir_source, NEW.grading, NEW.modern_translation,
            NEW.action_step, NEW.issue_id)
           IS DISTINCT FROM
           (OLD.type, OLD.reference, OLD.arabic, OLD.translation, OLD.translation_source,
            OLD.tafsir_snippet, OLD.tafsir_source, OLD.grading, OLD.modern_translation,
            OLD.action_step, OLD.issue_id)
        THEN
            NEW.status      := 'verified';
            NEW.approved_by := NULL;
            NEW.approved_at := NULL;
        END IF;
    END IF;

    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER content_items_guard_trg
    BEFORE INSERT OR UPDATE ON content_items
    FOR EACH ROW EXECUTE FUNCTION content_items_guard();
