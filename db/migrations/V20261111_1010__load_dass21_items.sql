-- DASS-21 items (Lovibond & Lovibond, 1995) as assessment nodes and options.
-- Stress items -> issue 3. Anxiety items -> issue 4. Depression items -> no issue
-- (not a trait); they feed distress_weight (scholar to confirm the risk rule).
-- Items are unapproved until the approval column exists and the scholar signs off.
-- Licence: DASS official site allows copying. Record the confirmation in D15.
DROP TABLE IF EXISTS draft_items;
CREATE TEMP TABLE draft_items (
    seq       int,
    code      text,
    qtext     text,
    src       text,
    issue     smallint,
    maxv      int,
    is_dep    boolean
);

INSERT INTO draft_items VALUES
  (1,  'DASS_01', 'I found it hard to wind down', 'DASS-21 (Lovibond & Lovibond, 1995)', 3, 3, false),
  (2,  'DASS_02', 'I was aware of dryness of my mouth', 'DASS-21 (Lovibond & Lovibond, 1995)', 4, 3, false),
  (3,  'DASS_03', 'I couldn''t seem to experience any positive feeling at all', 'DASS-21 (Lovibond & Lovibond, 1995)', NULL, 3, true),
  (4,  'DASS_04', 'I experienced breathing difficulty (e.g. excessively rapid breathing, breathlessness in the absence of physical exertion)', 'DASS-21 (Lovibond & Lovibond, 1995)', 4, 3, false),
  (5,  'DASS_05', 'I found it difficult to work up the initiative to do things', 'DASS-21 (Lovibond & Lovibond, 1995)', NULL, 3, true),
  (6,  'DASS_06', 'I tended to over-react to situations', 'DASS-21 (Lovibond & Lovibond, 1995)', 3, 3, false),
  (7,  'DASS_07', 'I experienced trembling (e.g. in the hands)', 'DASS-21 (Lovibond & Lovibond, 1995)', 4, 3, false),
  (8,  'DASS_08', 'I felt that I was using a lot of nervous energy', 'DASS-21 (Lovibond & Lovibond, 1995)', 3, 3, false),
  (9,  'DASS_09', 'I was worried about situations in which I might panic and make a fool of myself', 'DASS-21 (Lovibond & Lovibond, 1995)', 4, 3, false),
  (10, 'DASS_10', 'I felt that I had nothing to look forward to', 'DASS-21 (Lovibond & Lovibond, 1995)', NULL, 3, true),
  (11, 'DASS_11', 'I found myself getting agitated', 'DASS-21 (Lovibond & Lovibond, 1995)', 3, 3, false),
  (12, 'DASS_12', 'I found it difficult to relax', 'DASS-21 (Lovibond & Lovibond, 1995)', 3, 3, false),
  (13, 'DASS_13', 'I felt down-hearted and blue', 'DASS-21 (Lovibond & Lovibond, 1995)', NULL, 3, true),
  (14, 'DASS_14', 'I was intolerant of anything that kept me from getting on with what I was doing', 'DASS-21 (Lovibond & Lovibond, 1995)', 3, 3, false),
  (15, 'DASS_15', 'I felt I was close to panic', 'DASS-21 (Lovibond & Lovibond, 1995)', 4, 3, false),
  (16, 'DASS_16', 'I was unable to become enthusiastic about anything', 'DASS-21 (Lovibond & Lovibond, 1995)', NULL, 3, true),
  (17, 'DASS_17', 'I felt I wasn''t worth much as a person', 'DASS-21 (Lovibond & Lovibond, 1995)', NULL, 3, true),
  (18, 'DASS_18', 'I felt that I was rather touchy', 'DASS-21 (Lovibond & Lovibond, 1995)', 3, 3, false),
  (19, 'DASS_19', 'I was aware of the action of my heart in the absence of physical exertion (e.g. sense of heart rate increase, heart missing a beat)', 'DASS-21 (Lovibond & Lovibond, 1995)', 4, 3, false),
  (20, 'DASS_20', 'I felt scared without any good reason', 'DASS-21 (Lovibond & Lovibond, 1995)', 4, 3, false),
  (21, 'DASS_21', 'I felt that life was meaningless', 'DASS-21 (Lovibond & Lovibond, 1995)', NULL, 3, true);

INSERT INTO assessment_nodes (code, question_text, is_root, scale_source)
SELECT code, qtext, false, src
FROM draft_items
ON CONFLICT (code) DO NOTHING;

INSERT INTO assessment_options
    (node_id, option_text, sort_order, next_node_id, issue_id, weight, sub_problem_id, distress_weight)
SELECT
    n.id,
    (ARRAY['Did not apply to me at all',
           'Applied to me to some degree, or some of the time',
           'Applied to me to a considerable degree or a good part of time',
           'Applied to me very much or most of the time'])[g.v + 1],
    g.v,
    nx.id,
    d.issue,
    CASE WHEN d.issue IS NULL THEN 0 ELSE g.v END,   -- weight > 0 needs an issue (table check)
    NULL,                                             -- sub-problems pending T007
    CASE WHEN d.is_dep THEN g.v ELSE 0 END            -- depression answers feed risk score
FROM draft_items d
JOIN assessment_nodes n ON n.code = d.code
LEFT JOIN draft_items nd ON nd.seq = d.seq + 1
LEFT JOIN assessment_nodes nx ON nx.code = nd.code
CROSS JOIN generate_series(0, d.maxv) AS g(v)
WHERE NOT EXISTS (SELECT 1 FROM assessment_options o WHERE o.node_id = n.id);
DROP TABLE IF EXISTS draft_items;