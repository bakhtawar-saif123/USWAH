-- Owner: B1. Read-only view: the question bank as separate questionnaires per trait and sub-topic.
--   SELECT * FROM v_questionnaire_items WHERE trait = 'anger' AND sub_topic = 'Family conflicts';
-- stage: safety | screening | tie_break | published_scale (DASS_/NAS_/PAT3F_) | root_cause
CREATE VIEW v_questionnaire_items AS
SELECT i.code  AS trait,
       CASE WHEN sp.dimension = 'root_cause' THEN sp.label END AS sub_topic,
       CASE WHEN n.code LIKE 'SAF-%'                         THEN 'safety'
            WHEN n.code ~ '^(AN|IM|ST|AX)-G[0-9]+$'          THEN 'screening'
            WHEN n.code ~ '^(AN|IM|ST|AX)-T[0-9]+$'          THEN 'tie_break'
            WHEN n.code ~ '^(DASS|NAS|PAT3F)_'               THEN 'published_scale'
            ELSE 'root_cause' END AS stage,
       n.code, n.is_core, n.status, n.question_text AS scenario, n.scale_source AS source
FROM assessment_nodes n
LEFT JOIN assessment_options o ON o.node_id = n.id AND o.sort_order = (SELECT min(sort_order) FROM assessment_options WHERE node_id = n.id)
LEFT JOIN issues i        ON i.id  = o.issue_id
LEFT JOIN sub_problems sp ON sp.id = o.sub_problem_id;
