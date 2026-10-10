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
