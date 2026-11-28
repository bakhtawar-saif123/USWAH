-- Owner: B1. SAFETY (stage 0, shown first) + the 7 DASS-21 depression items.
-- STATUS: draft (default). NOT clinically approved.
-- SAF-1, SAF-2: scale 0-3 (Not at all / Several days / More than half the days / Nearly every day), scored into
--   distress_weight. Any answer above 0 must stop the flow and show support guidance (backend checks distress_weight
--   > 0 on SAF-% nodes). Helpline details for Pakistan must be verified and the protocol approved by a clinician.
-- DASS_03, 05, 10, 13, 16, 17, 21: DASS-21 depression items. Depression is not one of the four traits, so they have
--   no issue; their answers feed distress_weight (scholar to confirm the risk rule). Items verbatim from the repo.
-- SAF-1 is NOT marked is_root yet: the dev sample tree uses the single root slot. When it is retired, run:
--   UPDATE assessment_nodes SET is_root = true WHERE code = 'SAF-1';
-- Replaces any earlier load of these published-scale items (V20261111_1010/1020/1030, which chained them one
-- after another). Items that already have user answers are left alone.
UPDATE assessment_options o SET next_node_id = NULL
 WHERE o.next_node_id IN (SELECT n.id FROM assessment_nodes n WHERE n.code IN ('DASS_03', 'DASS_05', 'DASS_10', 'DASS_13', 'DASS_16', 'DASS_17', 'DASS_21')
   AND NOT EXISTS (SELECT 1 FROM assessment_responses r WHERE r.node_id = n.id)
   AND NOT EXISTS (SELECT 1 FROM assessments a WHERE a.current_node_id = n.id));
DELETE FROM assessment_nodes n
 WHERE n.code IN ('DASS_03', 'DASS_05', 'DASS_10', 'DASS_13', 'DASS_16', 'DASS_17', 'DASS_21')
   AND NOT EXISTS (SELECT 1 FROM assessment_responses r WHERE r.node_id = n.id)
   AND NOT EXISTS (SELECT 1 FROM assessments a WHERE a.current_node_id = n.id);

INSERT INTO assessment_nodes (code, question_text, is_root, scale_source) VALUES
  ('SAF-1', 'Sometimes, when life feels very heavy, people have thoughts like it would be better if I were not here, or of hurting themselves. In the last 2 weeks, how often have you had thoughts like this?', false, 'PHQ-9 #9 (reworded)'),
  ('SAF-2', 'Sometimes, when someone is very angry or hurt, they have thoughts of seriously harming another person. In the last 2 weeks, how often have you had thoughts like this?', false, 'Team'),
  ('DASS_03', 'I couldn''t seem to experience any positive feeling at all', false, 'DASS-21 (Lovibond & Lovibond, 1995)'),
  ('DASS_05', 'I found it difficult to work up the initiative to do things', false, 'DASS-21 (Lovibond & Lovibond, 1995)'),
  ('DASS_10', 'I felt that I had nothing to look forward to', false, 'DASS-21 (Lovibond & Lovibond, 1995)'),
  ('DASS_13', 'I felt down-hearted and blue', false, 'DASS-21 (Lovibond & Lovibond, 1995)'),
  ('DASS_16', 'I was unable to become enthusiastic about anything', false, 'DASS-21 (Lovibond & Lovibond, 1995)'),
  ('DASS_17', 'I felt I wasn''t worth much as a person', false, 'DASS-21 (Lovibond & Lovibond, 1995)'),
  ('DASS_21', 'I felt that life was meaningless', false, 'DASS-21 (Lovibond & Lovibond, 1995)')
ON CONFLICT (code) DO NOTHING;

-- columns: node, text, sort_order, weight, sub-problem code, issue_id, distress_weight
INSERT INTO assessment_options (node_id, option_text, sort_order, next_node_id, issue_id, weight, sub_problem_id, distress_weight)
SELECT n.id, o.text, o.ord, NULL, o.issue, o.weight,
       (SELECT id FROM sub_problems WHERE issue_id = o.issue AND dimension = 'root_cause' AND code = o.sp), o.distress
FROM (VALUES
  ('SAF-1', 'Not at all', 0::smallint, 0::smallint, NULL::varchar, NULL::smallint, 0::smallint),
  ('SAF-1', 'Several days', 1::smallint, 0::smallint, NULL::varchar, NULL::smallint, 1::smallint),
  ('SAF-1', 'More than half the days', 2::smallint, 0::smallint, NULL::varchar, NULL::smallint, 2::smallint),
  ('SAF-1', 'Nearly every day', 3::smallint, 0::smallint, NULL::varchar, NULL::smallint, 3::smallint),
  ('SAF-2', 'Not at all', 0::smallint, 0::smallint, NULL::varchar, NULL::smallint, 0::smallint),
  ('SAF-2', 'Several days', 1::smallint, 0::smallint, NULL::varchar, NULL::smallint, 1::smallint),
  ('SAF-2', 'More than half the days', 2::smallint, 0::smallint, NULL::varchar, NULL::smallint, 2::smallint),
  ('SAF-2', 'Nearly every day', 3::smallint, 0::smallint, NULL::varchar, NULL::smallint, 3::smallint),
  ('DASS_03', 'Did not apply to me at all', 0::smallint, 0::smallint, NULL::varchar, NULL::smallint, 0::smallint),
  ('DASS_03', 'Applied to me to some degree, or some of the time', 1::smallint, 0::smallint, NULL::varchar, NULL::smallint, 1::smallint),
  ('DASS_03', 'Applied to me to a considerable degree or a good part of time', 2::smallint, 0::smallint, NULL::varchar, NULL::smallint, 2::smallint),
  ('DASS_03', 'Applied to me very much or most of the time', 3::smallint, 0::smallint, NULL::varchar, NULL::smallint, 3::smallint),
  ('DASS_05', 'Did not apply to me at all', 0::smallint, 0::smallint, NULL::varchar, NULL::smallint, 0::smallint),
  ('DASS_05', 'Applied to me to some degree, or some of the time', 1::smallint, 0::smallint, NULL::varchar, NULL::smallint, 1::smallint),
  ('DASS_05', 'Applied to me to a considerable degree or a good part of time', 2::smallint, 0::smallint, NULL::varchar, NULL::smallint, 2::smallint),
  ('DASS_05', 'Applied to me very much or most of the time', 3::smallint, 0::smallint, NULL::varchar, NULL::smallint, 3::smallint),
  ('DASS_10', 'Did not apply to me at all', 0::smallint, 0::smallint, NULL::varchar, NULL::smallint, 0::smallint),
  ('DASS_10', 'Applied to me to some degree, or some of the time', 1::smallint, 0::smallint, NULL::varchar, NULL::smallint, 1::smallint),
  ('DASS_10', 'Applied to me to a considerable degree or a good part of time', 2::smallint, 0::smallint, NULL::varchar, NULL::smallint, 2::smallint),
  ('DASS_10', 'Applied to me very much or most of the time', 3::smallint, 0::smallint, NULL::varchar, NULL::smallint, 3::smallint),
  ('DASS_13', 'Did not apply to me at all', 0::smallint, 0::smallint, NULL::varchar, NULL::smallint, 0::smallint),
  ('DASS_13', 'Applied to me to some degree, or some of the time', 1::smallint, 0::smallint, NULL::varchar, NULL::smallint, 1::smallint),
  ('DASS_13', 'Applied to me to a considerable degree or a good part of time', 2::smallint, 0::smallint, NULL::varchar, NULL::smallint, 2::smallint),
  ('DASS_13', 'Applied to me very much or most of the time', 3::smallint, 0::smallint, NULL::varchar, NULL::smallint, 3::smallint),
  ('DASS_16', 'Did not apply to me at all', 0::smallint, 0::smallint, NULL::varchar, NULL::smallint, 0::smallint),
  ('DASS_16', 'Applied to me to some degree, or some of the time', 1::smallint, 0::smallint, NULL::varchar, NULL::smallint, 1::smallint),
  ('DASS_16', 'Applied to me to a considerable degree or a good part of time', 2::smallint, 0::smallint, NULL::varchar, NULL::smallint, 2::smallint),
  ('DASS_16', 'Applied to me very much or most of the time', 3::smallint, 0::smallint, NULL::varchar, NULL::smallint, 3::smallint),
  ('DASS_17', 'Did not apply to me at all', 0::smallint, 0::smallint, NULL::varchar, NULL::smallint, 0::smallint),
  ('DASS_17', 'Applied to me to some degree, or some of the time', 1::smallint, 0::smallint, NULL::varchar, NULL::smallint, 1::smallint),
  ('DASS_17', 'Applied to me to a considerable degree or a good part of time', 2::smallint, 0::smallint, NULL::varchar, NULL::smallint, 2::smallint),
  ('DASS_17', 'Applied to me very much or most of the time', 3::smallint, 0::smallint, NULL::varchar, NULL::smallint, 3::smallint),
  ('DASS_21', 'Did not apply to me at all', 0::smallint, 0::smallint, NULL::varchar, NULL::smallint, 0::smallint),
  ('DASS_21', 'Applied to me to some degree, or some of the time', 1::smallint, 0::smallint, NULL::varchar, NULL::smallint, 1::smallint),
  ('DASS_21', 'Applied to me to a considerable degree or a good part of time', 2::smallint, 0::smallint, NULL::varchar, NULL::smallint, 2::smallint),
  ('DASS_21', 'Applied to me very much or most of the time', 3::smallint, 0::smallint, NULL::varchar, NULL::smallint, 3::smallint)
) AS o(node_code, text, ord, weight, sp, issue, distress)
JOIN assessment_nodes n ON n.code = o.node_code
WHERE NOT EXISTS (SELECT 1 FROM assessment_options x WHERE x.node_id = n.id AND x.sort_order = o.ord);
