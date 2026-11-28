-- Owner: B2. DRAFT. Runs after the trait files, so every node in the chain exists.
-- Relinks the opening chain (SAF-1, SAF-2, DASS, 28 screening), marks safety/DASS/follow-ups is_core = false,
-- and adds the follow_up stage to v_questionnaire_items.

-- 5. Relink the fixed opening chain -----------------------------------------------------------------
-- Replaces the 1070 chain for these nodes. Root-cause and tie-break nodes keep next_node_id = NULL.
-- AX-G7 ends the fixed part. The app picks the deep-dive question after it.
UPDATE assessment_options o
   SET next_node_id = (SELECT id FROM assessment_nodes WHERE code = v.next_code)
  FROM assessment_nodes n,
       (VALUES
        ('SAF-1', 'SAF-2'),
        ('SAF-2', 'DASS_03'),
        ('DASS_03', 'DASS_05'),
        ('DASS_05', 'DASS_10'),
        ('DASS_10', 'DASS_13'),
        ('DASS_13', 'DASS_16'),
        ('DASS_16', 'DASS_17'),
        ('DASS_17', 'DASS_21'),
        ('DASS_21', 'AN-G1'),
        ('AN-G1', 'IM-G1'), ('IM-G1', 'ST-G1'), ('ST-G1', 'AX-G1'), ('AX-G1', 'AN-G2'),
        ('AN-G2', 'IM-G2'), ('IM-G2', 'ST-G2'), ('ST-G2', 'AX-G2'), ('AX-G2', 'AN-G3'),
        ('AN-G3', 'IM-G3'), ('IM-G3', 'ST-G3'), ('ST-G3', 'AX-G3'), ('AX-G3', 'AN-G4'),
        ('AN-G4', 'IM-G4'), ('IM-G4', 'ST-G4'), ('ST-G4', 'AX-G4'), ('AX-G4', 'AN-G5'),
        ('AN-G5', 'IM-G5'), ('IM-G5', 'ST-G5'), ('ST-G5', 'AX-G5'), ('AX-G5', 'AN-G6'),
        ('AN-G6', 'IM-G6'), ('IM-G6', 'ST-G6'), ('ST-G6', 'AX-G6'), ('AX-G6', 'AN-G7'),
        ('AN-G7', 'IM-G7'), ('IM-G7', 'ST-G7'), ('ST-G7', 'AX-G7'),
        ('AX-G7', NULL)
       ) AS v(code, next_code)
 WHERE o.node_id = n.id AND n.code = v.code;

-- 6. Scoring flags: safety, DASS and follow-ups are not scored for the root cause ---------------------
UPDATE assessment_nodes
   SET is_core = false
 WHERE code LIKE 'SAF-%' OR code LIKE 'DASS\_%' OR code LIKE 'FU-%';

-- 7. Questionnaire view: follow-ups get their own stage ---------------------------------------------
CREATE OR REPLACE VIEW v_questionnaire_items AS
SELECT i.code  AS trait,
       CASE WHEN sp.dimension = 'root_cause' THEN sp.label END AS sub_topic,
       CASE WHEN n.code LIKE 'SAF-%'                         THEN 'safety'
            WHEN n.code ~ '^(AN|IM|ST|AX)-G[0-9]+$'          THEN 'screening'
            WHEN n.code ~ '^(AN|IM|ST|AX)-T[0-9]+$'          THEN 'tie_break'
            WHEN n.code ~ '^(DASS|NAS|PAT3F)_'               THEN 'published_scale'
            WHEN n.code LIKE 'FU-%'                          THEN 'follow_up'
            ELSE 'root_cause' END AS stage,
       n.code, n.is_core, n.status, n.question_text AS scenario, n.scale_source AS source
FROM assessment_nodes n
LEFT JOIN assessment_options o ON o.node_id = n.id AND o.sort_order = (SELECT min(sort_order) FROM assessment_options WHERE node_id = n.id)
LEFT JOIN issues i        ON i.id  = o.issue_id
LEFT JOIN sub_problems sp ON sp.id = o.sub_problem_id;
