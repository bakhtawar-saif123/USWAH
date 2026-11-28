-- Queries B1 and B2 will need. Run in psql / DBeaver after seeding.

-- 1. Next question for an assessment (B1): the options of one node, in order.
SELECT n.code AS node, n.question_text, o.id AS option_id, o.option_text, o.next_node_id
FROM assessment_nodes n
JOIN assessment_options o ON o.node_id = n.id
WHERE n.is_root
ORDER BY o.sort_order;

-- 2. Score a finished assessment (B1): total weight per issue, highest first.
--    Replace <assessment_id>.
-- SELECT o.issue_id, sum(o.weight) AS score
-- FROM assessment_responses r
-- JOIN assessment_options o ON o.id = r.option_id
-- WHERE r.assessment_id = '<assessment_id>' AND o.issue_id IS NOT NULL
-- GROUP BY o.issue_id
-- ORDER BY score DESC, o.issue_id;      -- tie-break: lowest issue id (decide your rule and test it)

-- 3. Risk score for an assessment (B1).
-- SELECT coalesce(sum(o.distress_weight), 0) AS risk_score
-- FROM assessment_responses r JOIN assessment_options o ON o.id = r.option_id
-- WHERE r.assessment_id = '<assessment_id>';

-- 4. THE retrieval query (B2): approved items for an issue, nearest first, with a score.
--    :query_vec comes from the embedding model. Here a stored vector stands in for it.
SELECT c.reference, c.issue_id,
       1 - (c.embedding <=> q.v) AS similarity
FROM content_items c,
     (SELECT embedding AS v FROM content_items WHERE reference = 'sample:anger:01') q
WHERE c.status = 'approved'
  AND c.issue_id = 1
  AND c.embedding IS NOT NULL
ORDER BY c.embedding <=> q.v
LIMIT 5;

-- 5. Re-embed list (B2): items whose text changed after their last embedding.
SELECT reference FROM content_items
WHERE status = 'approved' AND (embedded_at IS NULL OR updated_at > embedded_at);

-- 6. Approval progress (B2): feeds the Content Tracker sheet.
SELECT issue_id, status, count(*) FROM content_items GROUP BY issue_id, status ORDER BY issue_id, status;
-- 7. Questionnaire scoring (B1). These run as they are: they use the MOST RECENT assessment.
--    To score a specific one, replace the first line of the WITH (the subquery that picks `a`) with:
--      a AS (SELECT '<assessment_id>'::uuid AS id)
--    Query 2 above adds up ALL weights per issue. With the published scales loaded that is no longer right for
--    ranking (DASS answers go 0-3, the other items 0-4). Rank with 7b and 7c, which use only the core items.

-- 7a. Safety stop: true if any SAF answer is above 0 (stop the flow and show support guidance).
WITH a AS (SELECT id FROM assessments ORDER BY started_at DESC LIMIT 1)
SELECT coalesce(sum(o.distress_weight), 0) > 0 AS stop_and_show_help
FROM a
JOIN assessment_responses r ON r.assessment_id = a.id
JOIN assessment_options o   ON o.id = r.option_id
JOIN assessment_nodes n     ON n.id = r.node_id
WHERE n.code LIKE 'SAF-%';

-- 7b. Stage 1 trait score as a share of the 12-point maximum (flag at >= 5 of 12, as proposed).
WITH a AS (SELECT id FROM assessments ORDER BY started_at DESC LIMIT 1)
SELECT o.issue_id, sum(o.weight) AS score, round(sum(o.weight) / 12.0 * 100) AS pct
FROM a
JOIN assessment_responses r ON r.assessment_id = a.id
JOIN assessment_options o   ON o.id = r.option_id
JOIN assessment_nodes n     ON n.id = r.node_id
WHERE n.code ~ '^(AN|IM|ST|AX)-G[0-9]$'
GROUP BY o.issue_id
ORDER BY score DESC, o.issue_id;

-- 7c. Stage 2 sub-topic score as a percentage of the maximum (decision D21).
--     pct = points / (4 x core items answered) x 100, so anger (6 items, max 24) and the other traits
--     (4 items, max 16) use the same rules. Core items only; tie-break nodes and reserve items are excluded.
--     A sub-topic is ranked only after at least 3 of its items are answered (HAVING below).
--     no_clear_root_cause: best sub-topic is below 37.5% (6 of 16, as in the questionnaire).
--     needs_tie_break: the top two are within 12.5 percentage points (2 of 16, 3 of 24).
WITH a AS (SELECT id FROM assessments ORDER BY started_at DESC LIMIT 1),
sub AS (
    SELECT sp.issue_id, sp.label,
           sum(o.weight)                                    AS points,
           count(*)                                         AS items,
           round(sum(o.weight) / (4.0 * count(*)) * 100, 1) AS pct
    FROM a
    JOIN assessment_responses r ON r.assessment_id = a.id
    JOIN assessment_options o   ON o.id = r.option_id
    JOIN assessment_nodes n     ON n.id = r.node_id
    JOIN sub_problems sp        ON sp.id = o.sub_problem_id
    WHERE sp.dimension = 'root_cause' AND n.is_core
      AND n.code !~ '^(AN|IM|ST|AX)-T[0-9]+$'
    GROUP BY sp.issue_id, sp.label
    HAVING count(*) >= 3
),
ranked AS (
    SELECT *,
           row_number() OVER (PARTITION BY issue_id ORDER BY pct DESC, label) AS rn,
           lead(pct)    OVER (PARTITION BY issue_id ORDER BY pct DESC, label) AS next_pct
    FROM sub
)
SELECT issue_id, label, points, items, pct, rn AS rank,
       (rn = 1 AND pct < 37.5)                                     AS no_clear_root_cause,
       (rn = 1 AND next_pct IS NOT NULL AND pct - next_pct <= 12.5) AS needs_tie_break
FROM ranked
ORDER BY issue_id, rank;

-- 7d. Supporting evidence from the mapped DASS-21 and 3FPS items (not part of the ranking): average concern
--     per sub-topic on the common 0-4 scale (DASS answers go 0-3, so they are multiplied by 4/3).
WITH a AS (SELECT id FROM assessments ORDER BY started_at DESC LIMIT 1)
SELECT sp.label, count(*) AS items,
       round(avg(CASE WHEN n.code LIKE 'DASS_%' THEN o.weight * 4.0 / 3 ELSE o.weight END), 2) AS avg_concern_0_4
FROM a
JOIN assessment_responses r ON r.assessment_id = a.id
JOIN assessment_options o   ON o.id = r.option_id
JOIN assessment_nodes n     ON n.id = r.node_id
JOIN sub_problems sp        ON sp.id = o.sub_problem_id
WHERE sp.dimension = 'root_cause' AND NOT n.is_core AND n.code ~ '^(DASS|PAT3F)_'
GROUP BY sp.label
ORDER BY avg_concern_0_4 DESC, sp.label;