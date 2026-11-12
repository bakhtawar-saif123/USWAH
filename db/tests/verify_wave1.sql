-- Wave-1 verification. Run with:  psql -v ON_ERROR_STOP=1 -f db/tests/verify_wave1.sql
-- Requires migrations + dev_seed.sql. Everything runs inside one transaction that is
-- rolled back at the end, so it leaves no data behind.
-- Output: one NOTICE "PASS: ..." per check. Any failure stops the script with an error.

BEGIN;

-- 1. structure ---------------------------------------------------------------
DO $$
DECLARE n int;
BEGIN
    IF NOT EXISTS (SELECT 1 FROM pg_extension WHERE extname = 'vector') THEN
        RAISE EXCEPTION 'FAIL: pgvector extension missing';
    END IF;
    SELECT count(*) INTO n FROM information_schema.tables
     WHERE table_schema = 'public' AND table_name IN
      ('users','refresh_tokens','issues','sub_problems','assessment_nodes','assessment_options',
       'assessments','assessment_responses','assessment_scores','assessment_sub_problems',
       'content_items','content_item_sub_problems');
    IF n <> 12 THEN RAISE EXCEPTION 'FAIL: expected 12 wave-1 tables, found %', n; END IF;
    IF (SELECT count(*) FROM issues) <> 4 THEN
    RAISE EXCEPTION 'FAIL: expected 4 issues';
END IF;

IF NOT EXISTS (
    SELECT 1 FROM issues WHERE id = 1 AND code = 'anger' AND name = 'Anger'
) OR NOT EXISTS (
    SELECT 1 FROM issues WHERE id = 2 AND code = 'patience'
) OR NOT EXISTS (
    SELECT 1 FROM issues WHERE id = 3 AND code = 'stress' AND name = 'Stress'
) OR NOT EXISTS (
    SELECT 1 FROM issues WHERE id = 4 AND code = 'anxiety' AND name = 'Anxiety'
) THEN
    RAISE EXCEPTION 'FAIL: trait categories are incorrect';
END IF;

RAISE NOTICE 'PASS: extension, 12 tables, 4 distinct traits';
    IF (SELECT count(*) FROM issues) <> 4 THEN RAISE EXCEPTION 'FAIL: expected 4 issues'; END IF;
    RAISE NOTICE 'PASS: extension, 12 tables, 4 issues';
END $$;

-- 2. users -------------------------------------------------------------------
DO $$
DECLARE ok boolean := false;
BEGIN
    BEGIN
        INSERT INTO users (email, password_hash, role, consent_at)
        VALUES ('USER@uswah.local', 'x', 'USER', now());   -- same email, different case
    EXCEPTION WHEN unique_violation THEN ok := true;
    END;
    IF NOT ok THEN RAISE EXCEPTION 'FAIL: duplicate email (case-insensitive) was accepted'; END IF;

    ok := false;
    BEGIN
        INSERT INTO users (email, password_hash, role, consent_at)
        VALUES ('bad-role@uswah.local', 'x', 'HACKER', now());
    EXCEPTION WHEN check_violation THEN ok := true;
    END;
    IF NOT ok THEN RAISE EXCEPTION 'FAIL: invalid role was accepted'; END IF;
    RAISE NOTICE 'PASS: email uniqueness is case-insensitive; roles are restricted';
END $$;

-- 3. decision tree -----------------------------------------------------------
DO $$
DECLARE
    node uuid; opt uuid; hops int := 0; ok boolean := false;
BEGIN
    BEGIN
        INSERT INTO assessment_nodes (code, question_text, is_root) VALUES ('SECOND_ROOT', 'x', true);
    EXCEPTION WHEN unique_violation THEN ok := true;
    END;
    IF NOT ok THEN RAISE EXCEPTION 'FAIL: a second root node was accepted'; END IF;

    -- walk: always take the first option until an option has no next node
    SELECT id INTO node FROM assessment_nodes WHERE is_root;
    LOOP
        SELECT id, next_node_id INTO opt, node FROM assessment_options
         WHERE node_id = node ORDER BY sort_order LIMIT 1;
        hops := hops + 1;
        EXIT WHEN node IS NULL;
        IF hops > 20 THEN RAISE EXCEPTION 'FAIL: decision tree did not terminate (cycle?)'; END IF;
    END LOOP;
    IF hops < 2 THEN RAISE EXCEPTION 'FAIL: tree too short (hops=%)', hops; END IF;
    RAISE NOTICE 'PASS: one root node; sample tree terminates after % questions', hops;
END $$;

-- 4. assessments: integrity rules -------------------------------------------
DO $$
DECLARE
    uid uuid := (SELECT id FROM users WHERE email = 'user@uswah.local');
    aid uuid; root_id uuid; foreign_opt uuid; ok boolean := false;
BEGIN
    INSERT INTO assessments (user_id) VALUES (uid) RETURNING id INTO aid;
    SELECT id INTO root_id FROM assessment_nodes WHERE is_root;

    -- an option that belongs to a DIFFERENT node must be rejected
    SELECT o.id INTO foreign_opt FROM assessment_options o
     WHERE o.node_id <> root_id LIMIT 1;
    BEGIN
        INSERT INTO assessment_responses (assessment_id, node_id, option_id)
        VALUES (aid, root_id, foreign_opt);
    EXCEPTION WHEN foreign_key_violation THEN ok := true;
    END;
    IF NOT ok THEN RAISE EXCEPTION 'FAIL: option from another question was accepted'; END IF;

    -- a second open assessment for the same user must be rejected
    ok := false;
    BEGIN
        INSERT INTO assessments (user_id) VALUES (uid);
    EXCEPTION WHEN unique_violation THEN ok := true;
    END;
    IF NOT ok THEN RAISE EXCEPTION 'FAIL: two open assessments for one user were accepted'; END IF;

    -- completing without a result must be rejected
    ok := false;
    BEGIN
        UPDATE assessments SET status = 'completed' WHERE id = aid;
    EXCEPTION WHEN check_violation THEN ok := true;
    END;
    IF NOT ok THEN RAISE EXCEPTION 'FAIL: completed assessment without result was accepted'; END IF;

    -- a correct answer, then a correct completion
    INSERT INTO assessment_responses (assessment_id, node_id, option_id)
    SELECT aid, root_id, id FROM assessment_options WHERE node_id = root_id ORDER BY sort_order LIMIT 1;
    UPDATE assessments SET status = 'completed', primary_issue_id = 1, completed_at = now() WHERE id = aid;
    RAISE NOTICE 'PASS: option/question match, one open assessment per user, completion needs a result';
END $$;

-- 5. content approval rules --------------------------------------------------
DO $$
DECLARE
    uid     uuid := (SELECT id FROM users WHERE email = 'user@uswah.local');
    scholar uuid := (SELECT id FROM users WHERE email = 'scholar@uswah.local');
    cid uuid; ok boolean := false; st text;
BEGIN
    -- a normal USER cannot approve
    BEGIN
        INSERT INTO content_items (type, reference, source_name, translation, translation_source, issue_id, status, approved_by)
        VALUES ('seerah', 'test:user-approve', 't', 't', 't', 1, 'approved', uid);
    EXCEPTION WHEN raise_exception THEN ok := true;
    END;
    IF NOT ok THEN RAISE EXCEPTION 'FAIL: non-scholar approved content'; END IF;

    -- hadith without grading cannot be approved
    ok := false;
    BEGIN
        INSERT INTO content_items (type, reference, source_name, arabic, translation, translation_source, issue_id, status, approved_by)
        VALUES ('hadith', 'test:no-grading', 't', 'x', 't', 't', 1, 'approved', scholar);
    EXCEPTION WHEN check_violation THEN ok := true;
    END;
    IF NOT ok THEN RAISE EXCEPTION 'FAIL: ungraded hadith was approved'; END IF;

    -- quran item without Arabic cannot be approved
    ok := false;
    BEGIN
        INSERT INTO content_items (type, reference, source_name, translation, translation_source, issue_id, status, approved_by)
        VALUES ('quran', 'test:no-arabic', 't', 't', 't', 1, 'approved', scholar);
    EXCEPTION WHEN check_violation THEN ok := true;
    END;
    IF NOT ok THEN RAISE EXCEPTION 'FAIL: Quran item without Arabic was approved'; END IF;

    -- scholar approval works, approved_at is filled automatically
    INSERT INTO content_items (type, reference, source_name, translation, translation_source, issue_id, status, approved_by)
    VALUES ('seerah', 'test:ok', 't', 'original', 't', 1, 'approved', scholar) RETURNING id INTO cid;
    IF (SELECT approved_at FROM content_items WHERE id = cid) IS NULL THEN
        RAISE EXCEPTION 'FAIL: approved_at was not filled'; END IF;

    -- editing approved text sends it back to review
    UPDATE content_items SET translation = 'edited text' WHERE id = cid;
    SELECT status INTO st FROM content_items WHERE id = cid;
    IF st <> 'verified' THEN RAISE EXCEPTION 'FAIL: edited item stayed % (expected verified)', st; END IF;
    IF (SELECT approved_by FROM content_items WHERE id = cid) IS NOT NULL THEN
        RAISE EXCEPTION 'FAIL: approver not cleared after edit'; END IF;

    -- adding an embedding to an approved item must NOT reset approval
    UPDATE content_items SET status = 'approved', approved_by = scholar WHERE id = cid;
    UPDATE content_items SET embedding = (SELECT array_agg(random()::real) FROM generate_series(1,1024))::vector(1024),
                             embedding_model = 'test', embedded_at = now() WHERE id = cid;
    SELECT status INTO st FROM content_items WHERE id = cid;
    IF st <> 'approved' THEN RAISE EXCEPTION 'FAIL: embedding update reset approval (status=%)', st; END IF;
    RAISE NOTICE 'PASS: scholar-only approval, Arabic and grading required, edits reset approval, embeddings do not';
END $$;

-- 6. vector search -----------------------------------------------------------
DO $$
DECLARE q vector(1024); best text; n int;
BEGIN
    SELECT embedding INTO q FROM content_items WHERE reference = 'test:ok';
    SELECT reference INTO best FROM content_items
     WHERE status = 'approved' AND issue_id = 1 AND embedding IS NOT NULL
     ORDER BY embedding <=> q LIMIT 1;
    IF best IS DISTINCT FROM 'test:ok' THEN
        RAISE EXCEPTION 'FAIL: nearest neighbour of an item should be itself, got %', best; END IF;
    SELECT count(*) INTO n FROM content_items WHERE status = 'approved' AND embedding IS NOT NULL;
    RAISE NOTICE 'PASS: cosine search with approved + issue filter works (% searchable items)', n;
END $$;

-- 7. cascade deletion --------------------------------------------------------
DO $$
DECLARE uid uuid := (SELECT id FROM users WHERE email = 'user@uswah.local'); n int;
BEGIN
    INSERT INTO refresh_tokens (user_id, token_hash, expires_at)
    VALUES (uid, repeat('a', 64), now() + interval '7 days');
    DELETE FROM users WHERE id = uid;
    SELECT (SELECT count(*) FROM assessments WHERE user_id = uid)
         + (SELECT count(*) FROM refresh_tokens WHERE user_id = uid)
         + (SELECT count(*) FROM assessment_responses r
              WHERE NOT EXISTS (SELECT 1 FROM assessments a WHERE a.id = r.assessment_id)) INTO n;
    IF n <> 0 THEN RAISE EXCEPTION 'FAIL: % rows left after deleting the user', n; END IF;
    RAISE NOTICE 'PASS: deleting a user removes assessments, answers and tokens';
END $$;

ROLLBACK;
