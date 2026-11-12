-- DEV ONLY. Safe to re-run on an empty database (after migrations).
-- Purpose: give B1, B2 and F something to build against before real content exists.
--   * 3 users (user, scholar, admin)         password for all: Password123!
--   * a small SAMPLE sub-problem list and decision tree (replace with the T007 taxonomy)
--   * 5 SAMPLE content items with random vectors (NOT real religious text)
-- Never run this against the pilot / production database.

CREATE EXTENSION IF NOT EXISTS pgcrypto;   -- only used here, to create BCrypt hashes

-- ---------- users ----------
INSERT INTO users (email, password_hash, display_name, role, consent_at) VALUES
  ('user@uswah.local',    crypt('Password123!', gen_salt('bf', 10)), 'Test User',    'USER',    now()),
  ('scholar@uswah.local', crypt('Password123!', gen_salt('bf', 10)), 'Test Scholar', 'SCHOLAR', now()),
  ('admin@uswah.local',   crypt('Password123!', gen_salt('bf', 10)), 'Test Admin',   'ADMIN',   now())
ON CONFLICT DO NOTHING;

-- ---------- sample sub-problems (placeholders: replace with the real taxonomy) ----------
INSERT INTO sub_problems (issue_id, dimension, code, label) VALUES
  (1, 'trigger',    'family',    'Family conflict'),
  (1, 'trigger',    'criticism', 'Criticism or mockery'),
  (1, 'trigger',    'online',    'Online arguments'),
  (1, 'expression', 'shouting',  'Shouting or arguing'),
  (1, 'expression', 'silent',    'Going silent and holding it in'),
  (2, 'context',    'daily',     'Daily hassles'),
  (2, 'context',    'hardship',  'Long hardship or waiting'),
  (3, 'source',     'academic',  'Academic pressure'),
  (3, 'source',     'isolation', 'Loneliness or isolation'),
  (4, 'source', 'uncertainty', 'Uncertainty about the future'),
  (4, 'source', 'overload',    'Feeling overwhelmed by demands')
ON CONFLICT DO NOTHING;

-- ---------- sample decision tree ----------
INSERT INTO assessment_nodes (code, question_text, is_root, scale_source) VALUES
  ('ROOT',   'Which of these feels most like your struggle right now?',            true,  NULL),
  ('ANG_Q1', 'When someone criticises you, what do you usually do?',               false, 'Adapted from Buss-Perry (verbal aggression)'),
  ('ANG_Q2', 'Where does this happen most often?',                                 false, NULL),
  ('PAT_Q1', 'When things take longer than expected, how do you usually react?',   false, 'Adapted from Schnitker patience measures'),
  ('STR_Q1', 'Over the last two weeks, how have you been feeling most days?',      false, 'Adapted from PSS / DASS-21 (screening only)'),
  ('ANX_Q1', 'What tends to worry you most?', false, NULL)
ON CONFLICT DO NOTHING;

-- helper CTE-free inserts using codes
INSERT INTO assessment_options (node_id, option_text, sort_order, next_node_id, issue_id, weight, sub_problem_id, distress_weight)
SELECT n.id, o.text, o.ord,
       (SELECT id FROM assessment_nodes WHERE code = o.next_code),
       o.issue, o.weight,
       (SELECT id FROM sub_problems WHERE issue_id = o.issue AND dimension = o.dim AND code = o.sp),
       o.distress
FROM (VALUES
  -- node, text, order, next node, issue, weight, dimension, sub-problem code, distress
  ('ROOT',   'I lose my temper quickly',                         1, 'ANG_Q1', 1::smallint, 2, NULL,         NULL,        0),
  ('ROOT',   'I get frustrated when things are slow or unfair',  2, 'PAT_Q1', 2::smallint, 2, NULL,         NULL,        0),
  ('ROOT',   'I feel pressured and overwhelmed',                 3, 'STR_Q1', 3::smallint, 2, NULL,         NULL,        0),
  ('ROOT',   'I worry about uncertain outcomes',                 4, 'ANX_Q1', 4::smallint, 2, NULL,         NULL,        0),
  ('ANX_Q1', 'I worry about what might happen',                  1,  NULL,    4::smallint, 2, 'source',     'uncertainty', 0),
  ('ANX_Q1', 'I feel overwhelmed by many demands',               2,  NULL,    4::smallint, 2, 'source',     'overload',    0),
  ('ANG_Q1', 'I shout or argue back straight away',              1, 'ANG_Q2', 1::smallint, 3, 'expression', 'shouting',  0),
  ('ANG_Q1', 'I go silent and keep it inside',                   2, 'ANG_Q2', 1::smallint, 2, 'expression', 'silent',    0),
  ('ANG_Q1', 'I stay calm most of the time',                     3, 'ANG_Q2', NULL,        0, NULL,         NULL,        0),
  ('ANG_Q2', 'With family',                                      1, NULL,     1::smallint, 1, 'trigger',    'family',    0),
  ('ANG_Q2', 'When I am criticised or mocked',                   2, NULL,     1::smallint, 1, 'trigger',    'criticism', 0),
  ('ANG_Q2', 'Online',                                           3, NULL,     1::smallint, 1, 'trigger',    'online',    0),
  ('PAT_Q1', 'I get irritated in daily hassles (queues, traffic)', 1, NULL,   2::smallint, 2, 'context',    'daily',     0),
  ('PAT_Q1', 'I struggle when hardship lasts a long time',       2, NULL,     2::smallint, 3, 'context',    'hardship',  0),
  ('STR_Q1', 'Worried about studies or work',                    1, NULL,     3::smallint, 3, 'source',     'academic',  0),
  ('STR_Q1', 'Lonely or cut off from people',                    2, NULL,     3::smallint, 2, 'source',     'isolation', 2),
  ('STR_Q1', 'Hopeless most days',                               3, NULL,     3::smallint, 1, NULL,         NULL,        5)
) AS o(node_code, text, ord, next_code, issue, weight, dim, sp, distress)
JOIN assessment_nodes n ON n.code = o.node_code
WHERE NOT EXISTS (SELECT 1 FROM assessment_options x WHERE x.node_id = n.id AND x.option_text = o.text);

-- ---------- sample content (clearly marked; NOT real scripture or hadith) ----------
DO $$
DECLARE
    scholar_id uuid := (SELECT id FROM users WHERE email = 'scholar@uswah.local');
    rec record;
BEGIN
    FOR rec IN
        SELECT * FROM (VALUES
            ('sample:anger:01',    1::smallint, 'SAMPLE: a short seerah case about staying calm under criticism. Replace with verified text.'),
            ('sample:anger:02',    1::smallint, 'SAMPLE: a short seerah case about choosing silence over argument. Replace with verified text.'),
            ('sample:patience:01', 2::smallint, 'SAMPLE: a short case about patience during a long wait. Replace with verified text.'),
            ('sample:patience:02', 2::smallint, 'SAMPLE: a short case about patience with family. Replace with verified text.'),
            ('sample:stress:01',   3::smallint, 'SAMPLE: a short case about relying on others during pressure. Replace with verified text.')
        ) AS v(ref, issue, txt)
    LOOP
        INSERT INTO content_items (type, reference, source_name, translation, translation_source,
                                   modern_translation, action_step, issue_id, status, approved_by)
        VALUES ('seerah', rec.ref, 'SAMPLE', rec.txt, 'SAMPLE',
                'SAMPLE modern behavioural translation.', 'SAMPLE: take one slow breath before replying.',
                rec.issue, 'candidate', NULL)
        ON CONFLICT (reference) DO NOTHING;

        -- random vector, only so retrieval code can be tested before real embeddings exist
        UPDATE content_items
           SET embedding = (SELECT array_agg(random()::real) FROM generate_series(1, 1024))::vector(1024),
               embedding_model = 'random-test-vector',
               embedded_at = now()
         WHERE reference = rec.ref AND embedding IS NULL;
    END LOOP;
END $$;
