-- Owner: B2 (content). Reviewed by B1.
-- 3-Factor Patience Questionnaire (Schnitker, 2012), 11 items, 1-5 scale. Issue 2 = Patience (Sabr).
-- Source: J Positive Psychology 7(4), 263-280, doi:10.1080/17439760.2012.697185, appendix p. 280.
-- Permission: confirmed by the team. Record the reference and date in D16 (docs/DECISIONS.md).
-- Reverse-scored items (7 and 10) use weight = 6 - answer, per the paper.
-- Items are unapproved until the approval column exists and the scholar signs off.

-- 1. Factors as sub-problems (dimension 'factor' agreed with B1)
INSERT INTO sub_problems (issue_id, dimension, code, label) VALUES
    (2, 'factor', 'interpersonal', 'Interpersonal patience'),
    (2, 'factor', 'life_hardship', 'Life hardship patience'),
    (2, 'factor', 'daily_hassles', 'Daily hassles patience')
ON CONFLICT (issue_id, dimension, code) DO NOTHING;
DROP TABLE IF EXISTS draft_items;
CREATE TEMP TABLE draft_items (
    seq    int,
    code   text,
    qtext  text,
    is_rev boolean,
    factor text
);

INSERT INTO draft_items VALUES
  (1,  'PAT3F_01', 'My friends would say I''m a very patient friend.', false, 'interpersonal'),
  (2,  'PAT3F_02', 'I am able to wait-out tough times.', false, 'life_hardship'),
  (3,  'PAT3F_03', 'Although they''re annoying, I don''t get too upset when stuck in traffic jams.', false, 'daily_hassles'),
  (4,  'PAT3F_04', 'I am patient with other people.', false, 'interpersonal'),
  (5,  'PAT3F_05', 'I find it pretty easy to be patient with a difficult life problem or illness.', false, 'life_hardship'),
  (6,  'PAT3F_06', 'In general waiting in lines does not bother me.', false, 'daily_hassles'),
  (7,  'PAT3F_07', 'I have trouble being patient with my close friends and family.', true, 'interpersonal'),
  (8,  'PAT3F_08', 'I am patient during life hardships.', false, 'life_hardship'),
  (9,  'PAT3F_09', 'When someone is having difficulty learning something new, I will be able to help them without getting frustrated or annoyed.', false, 'interpersonal'),
  (10, 'PAT3F_10', 'I get very annoyed at red lights.', true, 'daily_hassles'),
  (11, 'PAT3F_11', 'I find it easy to be patient with people.', false, 'interpersonal');

-- 2. Question nodes. scale_source is limited to 60 characters by the table.
INSERT INTO assessment_nodes (code, question_text, is_root, scale_source)
SELECT code, qtext, false, 'Schnitker (2012), 3-Factor Patience Questionnaire'
FROM draft_items
ON CONFLICT (code) DO NOTHING;

-- 3. Answer options: raw answer 1..5 in sort_order, weight reversed for items 7 and 10
INSERT INTO assessment_options
    (node_id, option_text, sort_order, next_node_id, issue_id, weight, sub_problem_id, distress_weight)
SELECT
    n.id,
    (ARRAY['Not like me at all', 'Unlike me', 'Neutral', 'Like me', 'Very much like me'])[g.v],
    g.v,
    nx.id,
    2,
    CASE WHEN d.is_rev THEN 6 - g.v ELSE g.v END,
    sp.id,
    0
FROM draft_items d
JOIN assessment_nodes n ON n.code = d.code
JOIN sub_problems sp ON sp.issue_id = 2 AND sp.dimension = 'factor' AND sp.code = d.factor
LEFT JOIN draft_items nd ON nd.seq = d.seq + 1
LEFT JOIN assessment_nodes nx ON nx.code = nd.code
CROSS JOIN generate_series(1, 5) AS g(v)
WHERE NOT EXISTS (SELECT 1 FROM assessment_options o WHERE o.node_id = n.id);
DROP TABLE IF EXISTS draft_items;