-- Owner: B1 (content). Reviewed by B2. Part of T007.
-- STRESS (issue 3): EVERYTHING for this trait in one file. STATUS: draft (default), NOT clinically approved.
--   * 3 screening scenarios ST-G1..G3 (stage 1, no sub-topic)
--   * 16 root-cause scenarios from Uswah_Final_Assessment_Questionnaire.pdf (4 per sub-topic, tagged)
--   * 6 tie-break pairs ST-T1..T6 (weights 2/1/0/1/2 on the two sub-topics)
--   * the published-scale items for this trait (below)
-- Weight = the rating, higher = stronger reaction. No next_node_id: the app picks the next question.
-- DASS-21 STRESS items (0-3): DASS_01, 06, 08, 11, 12, 14, 18. Verbatim from the repo.
--   Mapped: DASS_14 (clear) and DASS_01 -> Academic & work pressure. DASS_06, 08, 11, 12, 18 are general
--   tension and fit no single sub-topic, so they have no sub-topic (trait-level only).
--   Weight is the raw 0-3 answer (concern on a 0-3 range; x 4/3 to compare with 0-4 items).
--   Not core (is_core = false): not part of the sub-topic ranking, so every stress sub-topic keeps 4.
-- Replaces the earlier loaders V20261111_1010/1020/1030 for these items; those three files can be deleted.

-- Replaces any earlier load of these published-scale items (V20261111_1010/1020/1030, which chained them one
-- after another). Items that already have user answers are left alone.
UPDATE assessment_options o SET next_node_id = NULL
 WHERE o.next_node_id IN (SELECT n.id FROM assessment_nodes n WHERE n.code IN ('DASS_01', 'DASS_06', 'DASS_08', 'DASS_11', 'DASS_12', 'DASS_14', 'DASS_18')
   AND NOT EXISTS (SELECT 1 FROM assessment_responses r WHERE r.node_id = n.id)
   AND NOT EXISTS (SELECT 1 FROM assessments a WHERE a.current_node_id = n.id));
DELETE FROM assessment_nodes n
 WHERE n.code IN ('DASS_01', 'DASS_06', 'DASS_08', 'DASS_11', 'DASS_12', 'DASS_14', 'DASS_18')
   AND NOT EXISTS (SELECT 1 FROM assessment_responses r WHERE r.node_id = n.id)
   AND NOT EXISTS (SELECT 1 FROM assessments a WHERE a.current_node_id = n.id);

INSERT INTO assessment_nodes (code, question_text, is_root, scale_source) VALUES
  ('ST-G1', 'Something completely unexpected happens and disturbs your plans.

How stressed would you feel?', false, 'Adapted from PSS #1'),
  ('ST-G2', 'At the end of a busy week you notice that you feel tense and stressed, even though no single thing explains it.

How stressed would you feel?', false, 'Adapted from PSS #3'),
  ('ST-G3', 'Many things are going on at once in different parts of your life.

How stressed would you feel?', false, 'Team-written'),
  ('ST-AW-1', 'You realise that you cannot manage everything you have to do this week.

How stressed would you feel?', false, 'Adapted from PSS #6'),
  ('ST-AW-2', 'Problems keep adding up, one after another, and none gets solved before the next one arrives.

How stressed would you feel?', false, 'Adapted from PSS #10'),
  ('ST-AW-3', 'A deadline is moved earlier without warning.

How stressed would you feel?', false, 'Adapted from PSQ #30'),
  ('ST-AW-4', 'You notice that stress from daily life is making even your normal tasks go worse than usual.

How stressed would you feel?', false, 'Adapted from SP #2'),
  ('ST-FR-1', 'Several people in your family ask something from you at the same time.

How stressed would you feel?', false, 'Adapted from PSQ #2'),
  ('ST-FR-2', 'People around you keep telling you what you should do with your life.

How stressed would you feel?', false, 'Adapted from PSQ #19'),
  ('ST-FR-3', 'You are expected to look after household duties or relatives while you also have studies or work.

How stressed would you feel?', false, 'Adapted from PSQ #28'),
  ('ST-FR-4', 'At a family gathering you cannot relax or enjoy it because of everything on your mind.

How stressed would you feel?', false, 'Adapted from SP #20'),
  ('ST-FN-1', 'You check how much money you have left and realise it is less than you hoped.

How stressed would you feel?', false, 'Adapted from IFDFW #1'),
  ('ST-FN-2', 'The month is only half over and you are already wondering whether the money will last until the end.

How stressed would you feel?', false, 'Adapted from IFDFW #5'),
  ('ST-FN-3', 'A fee deadline is coming and you are not sure the money will be there.

How stressed would you feel?', false, 'Team-written'),
  ('ST-FN-4', 'An unexpected expense appears that your family had not planned for.

How stressed would you feel?', false, 'Team-written'),
  ('ST-FC-1', 'You feel that the important things in your life are not something you can steer.

How stressed would you feel?', false, 'Adapted from PSS #2'),
  ('ST-FC-2', 'For weeks nothing seems to go the way you planned.

How stressed would you feel?', false, 'Adapted from PSS #5 (reversed)'),
  ('ST-FC-3', 'You look at your goals and doubt that you will manage to reach them.

How stressed would you feel?', false, 'Adapted from PSQ #9'),
  ('ST-FC-4', 'You feel that people around you are judging how well you are doing in life.

How stressed would you feel?', false, 'Adapted from PSQ #24'),
  ('ST-T1', 'Which situation would make you feel stressed more?

A: pressure from studies or work
B: what your family expects of you', false, 'Team-written'),
  ('ST-T2', 'Which situation would make you feel stressed more?

A: pressure from studies or work
B: worries about money', false, 'Team-written'),
  ('ST-T3', 'Which situation would make you feel stressed more?

A: pressure from studies or work
B: pressure about your future and your own high standards', false, 'Team-written'),
  ('ST-T4', 'Which situation would make you feel stressed more?

A: what your family expects of you
B: worries about money', false, 'Team-written'),
  ('ST-T5', 'Which situation would make you feel stressed more?

A: what your family expects of you
B: pressure about your future and your own high standards', false, 'Team-written'),
  ('ST-T6', 'Which situation would make you feel stressed more?

A: worries about money
B: pressure about your future and your own high standards', false, 'Team-written'),
  ('DASS_01', 'I found it hard to wind down', false, 'DASS-21 (Lovibond & Lovibond, 1995)'),
  ('DASS_06', 'I tended to over-react to situations', false, 'DASS-21 (Lovibond & Lovibond, 1995)'),
  ('DASS_08', 'I felt that I was using a lot of nervous energy', false, 'DASS-21 (Lovibond & Lovibond, 1995)'),
  ('DASS_11', 'I found myself getting agitated', false, 'DASS-21 (Lovibond & Lovibond, 1995)'),
  ('DASS_12', 'I found it difficult to relax', false, 'DASS-21 (Lovibond & Lovibond, 1995)'),
  ('DASS_14', 'I was intolerant of anything that kept me from getting on with what I was doing', false, 'DASS-21 (Lovibond & Lovibond, 1995)'),
  ('DASS_18', 'I felt that I was rather touchy', false, 'DASS-21 (Lovibond & Lovibond, 1995)')
ON CONFLICT (code) DO NOTHING;

-- columns: node, text, sort_order, weight, sub-problem code, issue_id, distress_weight
INSERT INTO assessment_options (node_id, option_text, sort_order, next_node_id, issue_id, weight, sub_problem_id, distress_weight)
SELECT n.id, o.text, o.ord, NULL, o.issue, o.weight,
       (SELECT id FROM sub_problems WHERE issue_id = o.issue AND dimension = 'root_cause' AND code = o.sp), o.distress
FROM (VALUES
  ('ST-G1', 'Not at all', 0::smallint, 0::smallint, NULL::varchar, 3::smallint, 0::smallint),
  ('ST-G1', 'Slightly tense', 1::smallint, 1::smallint, NULL::varchar, 3::smallint, 0::smallint),
  ('ST-G1', 'Moderately stressed', 2::smallint, 2::smallint, NULL::varchar, 3::smallint, 0::smallint),
  ('ST-G1', 'Quite stressed', 3::smallint, 3::smallint, NULL::varchar, 3::smallint, 0::smallint),
  ('ST-G1', 'Extremely stressed', 4::smallint, 4::smallint, NULL::varchar, 3::smallint, 0::smallint),
  ('ST-G2', 'Not at all', 0::smallint, 0::smallint, NULL::varchar, 3::smallint, 0::smallint),
  ('ST-G2', 'Slightly tense', 1::smallint, 1::smallint, NULL::varchar, 3::smallint, 0::smallint),
  ('ST-G2', 'Moderately stressed', 2::smallint, 2::smallint, NULL::varchar, 3::smallint, 0::smallint),
  ('ST-G2', 'Quite stressed', 3::smallint, 3::smallint, NULL::varchar, 3::smallint, 0::smallint),
  ('ST-G2', 'Extremely stressed', 4::smallint, 4::smallint, NULL::varchar, 3::smallint, 0::smallint),
  ('ST-G3', 'Not at all', 0::smallint, 0::smallint, NULL::varchar, 3::smallint, 0::smallint),
  ('ST-G3', 'Slightly tense', 1::smallint, 1::smallint, NULL::varchar, 3::smallint, 0::smallint),
  ('ST-G3', 'Moderately stressed', 2::smallint, 2::smallint, NULL::varchar, 3::smallint, 0::smallint),
  ('ST-G3', 'Quite stressed', 3::smallint, 3::smallint, NULL::varchar, 3::smallint, 0::smallint),
  ('ST-G3', 'Extremely stressed', 4::smallint, 4::smallint, NULL::varchar, 3::smallint, 0::smallint),
  ('ST-AW-1', 'Not at all', 0::smallint, 0::smallint, 'academic_work', 3::smallint, 0::smallint),
  ('ST-AW-1', 'Slightly tense', 1::smallint, 1::smallint, 'academic_work', 3::smallint, 0::smallint),
  ('ST-AW-1', 'Moderately stressed', 2::smallint, 2::smallint, 'academic_work', 3::smallint, 0::smallint),
  ('ST-AW-1', 'Quite stressed', 3::smallint, 3::smallint, 'academic_work', 3::smallint, 0::smallint),
  ('ST-AW-1', 'Extremely stressed', 4::smallint, 4::smallint, 'academic_work', 3::smallint, 0::smallint),
  ('ST-AW-2', 'Not at all', 0::smallint, 0::smallint, 'academic_work', 3::smallint, 0::smallint),
  ('ST-AW-2', 'Slightly tense', 1::smallint, 1::smallint, 'academic_work', 3::smallint, 0::smallint),
  ('ST-AW-2', 'Moderately stressed', 2::smallint, 2::smallint, 'academic_work', 3::smallint, 0::smallint),
  ('ST-AW-2', 'Quite stressed', 3::smallint, 3::smallint, 'academic_work', 3::smallint, 0::smallint),
  ('ST-AW-2', 'Extremely stressed', 4::smallint, 4::smallint, 'academic_work', 3::smallint, 0::smallint),
  ('ST-AW-3', 'Not at all', 0::smallint, 0::smallint, 'academic_work', 3::smallint, 0::smallint),
  ('ST-AW-3', 'Slightly tense', 1::smallint, 1::smallint, 'academic_work', 3::smallint, 0::smallint),
  ('ST-AW-3', 'Moderately stressed', 2::smallint, 2::smallint, 'academic_work', 3::smallint, 0::smallint),
  ('ST-AW-3', 'Quite stressed', 3::smallint, 3::smallint, 'academic_work', 3::smallint, 0::smallint),
  ('ST-AW-3', 'Extremely stressed', 4::smallint, 4::smallint, 'academic_work', 3::smallint, 0::smallint),
  ('ST-AW-4', 'Not at all', 0::smallint, 0::smallint, 'academic_work', 3::smallint, 0::smallint),
  ('ST-AW-4', 'Slightly tense', 1::smallint, 1::smallint, 'academic_work', 3::smallint, 0::smallint),
  ('ST-AW-4', 'Moderately stressed', 2::smallint, 2::smallint, 'academic_work', 3::smallint, 0::smallint),
  ('ST-AW-4', 'Quite stressed', 3::smallint, 3::smallint, 'academic_work', 3::smallint, 0::smallint),
  ('ST-AW-4', 'Extremely stressed', 4::smallint, 4::smallint, 'academic_work', 3::smallint, 0::smallint),
  ('ST-FR-1', 'Not at all', 0::smallint, 0::smallint, 'family_responsibilities', 3::smallint, 0::smallint),
  ('ST-FR-1', 'Slightly tense', 1::smallint, 1::smallint, 'family_responsibilities', 3::smallint, 0::smallint),
  ('ST-FR-1', 'Moderately stressed', 2::smallint, 2::smallint, 'family_responsibilities', 3::smallint, 0::smallint),
  ('ST-FR-1', 'Quite stressed', 3::smallint, 3::smallint, 'family_responsibilities', 3::smallint, 0::smallint),
  ('ST-FR-1', 'Extremely stressed', 4::smallint, 4::smallint, 'family_responsibilities', 3::smallint, 0::smallint),
  ('ST-FR-2', 'Not at all', 0::smallint, 0::smallint, 'family_responsibilities', 3::smallint, 0::smallint),
  ('ST-FR-2', 'Slightly tense', 1::smallint, 1::smallint, 'family_responsibilities', 3::smallint, 0::smallint),
  ('ST-FR-2', 'Moderately stressed', 2::smallint, 2::smallint, 'family_responsibilities', 3::smallint, 0::smallint),
  ('ST-FR-2', 'Quite stressed', 3::smallint, 3::smallint, 'family_responsibilities', 3::smallint, 0::smallint),
  ('ST-FR-2', 'Extremely stressed', 4::smallint, 4::smallint, 'family_responsibilities', 3::smallint, 0::smallint),
  ('ST-FR-3', 'Not at all', 0::smallint, 0::smallint, 'family_responsibilities', 3::smallint, 0::smallint),
  ('ST-FR-3', 'Slightly tense', 1::smallint, 1::smallint, 'family_responsibilities', 3::smallint, 0::smallint),
  ('ST-FR-3', 'Moderately stressed', 2::smallint, 2::smallint, 'family_responsibilities', 3::smallint, 0::smallint),
  ('ST-FR-3', 'Quite stressed', 3::smallint, 3::smallint, 'family_responsibilities', 3::smallint, 0::smallint),
  ('ST-FR-3', 'Extremely stressed', 4::smallint, 4::smallint, 'family_responsibilities', 3::smallint, 0::smallint),
  ('ST-FR-4', 'Not at all', 0::smallint, 0::smallint, 'family_responsibilities', 3::smallint, 0::smallint),
  ('ST-FR-4', 'Slightly tense', 1::smallint, 1::smallint, 'family_responsibilities', 3::smallint, 0::smallint),
  ('ST-FR-4', 'Moderately stressed', 2::smallint, 2::smallint, 'family_responsibilities', 3::smallint, 0::smallint),
  ('ST-FR-4', 'Quite stressed', 3::smallint, 3::smallint, 'family_responsibilities', 3::smallint, 0::smallint),
  ('ST-FR-4', 'Extremely stressed', 4::smallint, 4::smallint, 'family_responsibilities', 3::smallint, 0::smallint),
  ('ST-FN-1', 'Not at all', 0::smallint, 0::smallint, 'financial', 3::smallint, 0::smallint),
  ('ST-FN-1', 'Slightly tense', 1::smallint, 1::smallint, 'financial', 3::smallint, 0::smallint),
  ('ST-FN-1', 'Moderately stressed', 2::smallint, 2::smallint, 'financial', 3::smallint, 0::smallint),
  ('ST-FN-1', 'Quite stressed', 3::smallint, 3::smallint, 'financial', 3::smallint, 0::smallint),
  ('ST-FN-1', 'Extremely stressed', 4::smallint, 4::smallint, 'financial', 3::smallint, 0::smallint),
  ('ST-FN-2', 'Not at all', 0::smallint, 0::smallint, 'financial', 3::smallint, 0::smallint),
  ('ST-FN-2', 'Slightly tense', 1::smallint, 1::smallint, 'financial', 3::smallint, 0::smallint),
  ('ST-FN-2', 'Moderately stressed', 2::smallint, 2::smallint, 'financial', 3::smallint, 0::smallint),
  ('ST-FN-2', 'Quite stressed', 3::smallint, 3::smallint, 'financial', 3::smallint, 0::smallint),
  ('ST-FN-2', 'Extremely stressed', 4::smallint, 4::smallint, 'financial', 3::smallint, 0::smallint),
  ('ST-FN-3', 'Not at all', 0::smallint, 0::smallint, 'financial', 3::smallint, 0::smallint),
  ('ST-FN-3', 'Slightly tense', 1::smallint, 1::smallint, 'financial', 3::smallint, 0::smallint),
  ('ST-FN-3', 'Moderately stressed', 2::smallint, 2::smallint, 'financial', 3::smallint, 0::smallint),
  ('ST-FN-3', 'Quite stressed', 3::smallint, 3::smallint, 'financial', 3::smallint, 0::smallint),
  ('ST-FN-3', 'Extremely stressed', 4::smallint, 4::smallint, 'financial', 3::smallint, 0::smallint),
  ('ST-FN-4', 'Not at all', 0::smallint, 0::smallint, 'financial', 3::smallint, 0::smallint),
  ('ST-FN-4', 'Slightly tense', 1::smallint, 1::smallint, 'financial', 3::smallint, 0::smallint),
  ('ST-FN-4', 'Moderately stressed', 2::smallint, 2::smallint, 'financial', 3::smallint, 0::smallint),
  ('ST-FN-4', 'Quite stressed', 3::smallint, 3::smallint, 'financial', 3::smallint, 0::smallint),
  ('ST-FN-4', 'Extremely stressed', 4::smallint, 4::smallint, 'financial', 3::smallint, 0::smallint),
  ('ST-FC-1', 'Not at all', 0::smallint, 0::smallint, 'future_career', 3::smallint, 0::smallint),
  ('ST-FC-1', 'Slightly tense', 1::smallint, 1::smallint, 'future_career', 3::smallint, 0::smallint),
  ('ST-FC-1', 'Moderately stressed', 2::smallint, 2::smallint, 'future_career', 3::smallint, 0::smallint),
  ('ST-FC-1', 'Quite stressed', 3::smallint, 3::smallint, 'future_career', 3::smallint, 0::smallint),
  ('ST-FC-1', 'Extremely stressed', 4::smallint, 4::smallint, 'future_career', 3::smallint, 0::smallint),
  ('ST-FC-2', 'Not at all', 0::smallint, 0::smallint, 'future_career', 3::smallint, 0::smallint),
  ('ST-FC-2', 'Slightly tense', 1::smallint, 1::smallint, 'future_career', 3::smallint, 0::smallint),
  ('ST-FC-2', 'Moderately stressed', 2::smallint, 2::smallint, 'future_career', 3::smallint, 0::smallint),
  ('ST-FC-2', 'Quite stressed', 3::smallint, 3::smallint, 'future_career', 3::smallint, 0::smallint),
  ('ST-FC-2', 'Extremely stressed', 4::smallint, 4::smallint, 'future_career', 3::smallint, 0::smallint),
  ('ST-FC-3', 'Not at all', 0::smallint, 0::smallint, 'future_career', 3::smallint, 0::smallint),
  ('ST-FC-3', 'Slightly tense', 1::smallint, 1::smallint, 'future_career', 3::smallint, 0::smallint),
  ('ST-FC-3', 'Moderately stressed', 2::smallint, 2::smallint, 'future_career', 3::smallint, 0::smallint),
  ('ST-FC-3', 'Quite stressed', 3::smallint, 3::smallint, 'future_career', 3::smallint, 0::smallint),
  ('ST-FC-3', 'Extremely stressed', 4::smallint, 4::smallint, 'future_career', 3::smallint, 0::smallint),
  ('ST-FC-4', 'Not at all', 0::smallint, 0::smallint, 'future_career', 3::smallint, 0::smallint),
  ('ST-FC-4', 'Slightly tense', 1::smallint, 1::smallint, 'future_career', 3::smallint, 0::smallint),
  ('ST-FC-4', 'Moderately stressed', 2::smallint, 2::smallint, 'future_career', 3::smallint, 0::smallint),
  ('ST-FC-4', 'Quite stressed', 3::smallint, 3::smallint, 'future_career', 3::smallint, 0::smallint),
  ('ST-FC-4', 'Extremely stressed', 4::smallint, 4::smallint, 'future_career', 3::smallint, 0::smallint),
  ('ST-T1', 'A much more', 0::smallint, 2::smallint, 'academic_work', 3::smallint, 0::smallint),
  ('ST-T1', 'A a little more', 1::smallint, 1::smallint, 'academic_work', 3::smallint, 0::smallint),
  ('ST-T1', 'About the same', 2::smallint, 0::smallint, NULL::varchar, 3::smallint, 0::smallint),
  ('ST-T1', 'B a little more', 3::smallint, 1::smallint, 'family_responsibilities', 3::smallint, 0::smallint),
  ('ST-T1', 'B much more', 4::smallint, 2::smallint, 'family_responsibilities', 3::smallint, 0::smallint),
  ('ST-T2', 'A much more', 0::smallint, 2::smallint, 'academic_work', 3::smallint, 0::smallint),
  ('ST-T2', 'A a little more', 1::smallint, 1::smallint, 'academic_work', 3::smallint, 0::smallint),
  ('ST-T2', 'About the same', 2::smallint, 0::smallint, NULL::varchar, 3::smallint, 0::smallint),
  ('ST-T2', 'B a little more', 3::smallint, 1::smallint, 'financial', 3::smallint, 0::smallint),
  ('ST-T2', 'B much more', 4::smallint, 2::smallint, 'financial', 3::smallint, 0::smallint),
  ('ST-T3', 'A much more', 0::smallint, 2::smallint, 'academic_work', 3::smallint, 0::smallint),
  ('ST-T3', 'A a little more', 1::smallint, 1::smallint, 'academic_work', 3::smallint, 0::smallint),
  ('ST-T3', 'About the same', 2::smallint, 0::smallint, NULL::varchar, 3::smallint, 0::smallint),
  ('ST-T3', 'B a little more', 3::smallint, 1::smallint, 'future_career', 3::smallint, 0::smallint),
  ('ST-T3', 'B much more', 4::smallint, 2::smallint, 'future_career', 3::smallint, 0::smallint),
  ('ST-T4', 'A much more', 0::smallint, 2::smallint, 'family_responsibilities', 3::smallint, 0::smallint),
  ('ST-T4', 'A a little more', 1::smallint, 1::smallint, 'family_responsibilities', 3::smallint, 0::smallint),
  ('ST-T4', 'About the same', 2::smallint, 0::smallint, NULL::varchar, 3::smallint, 0::smallint),
  ('ST-T4', 'B a little more', 3::smallint, 1::smallint, 'financial', 3::smallint, 0::smallint),
  ('ST-T4', 'B much more', 4::smallint, 2::smallint, 'financial', 3::smallint, 0::smallint),
  ('ST-T5', 'A much more', 0::smallint, 2::smallint, 'family_responsibilities', 3::smallint, 0::smallint),
  ('ST-T5', 'A a little more', 1::smallint, 1::smallint, 'family_responsibilities', 3::smallint, 0::smallint),
  ('ST-T5', 'About the same', 2::smallint, 0::smallint, NULL::varchar, 3::smallint, 0::smallint),
  ('ST-T5', 'B a little more', 3::smallint, 1::smallint, 'future_career', 3::smallint, 0::smallint),
  ('ST-T5', 'B much more', 4::smallint, 2::smallint, 'future_career', 3::smallint, 0::smallint),
  ('ST-T6', 'A much more', 0::smallint, 2::smallint, 'financial', 3::smallint, 0::smallint),
  ('ST-T6', 'A a little more', 1::smallint, 1::smallint, 'financial', 3::smallint, 0::smallint),
  ('ST-T6', 'About the same', 2::smallint, 0::smallint, NULL::varchar, 3::smallint, 0::smallint),
  ('ST-T6', 'B a little more', 3::smallint, 1::smallint, 'future_career', 3::smallint, 0::smallint),
  ('ST-T6', 'B much more', 4::smallint, 2::smallint, 'future_career', 3::smallint, 0::smallint),
  ('DASS_01', 'Did not apply to me at all', 0::smallint, 0::smallint, 'academic_work', 3::smallint, 0::smallint),
  ('DASS_01', 'Applied to me to some degree, or some of the time', 1::smallint, 1::smallint, 'academic_work', 3::smallint, 0::smallint),
  ('DASS_01', 'Applied to me to a considerable degree or a good part of time', 2::smallint, 2::smallint, 'academic_work', 3::smallint, 0::smallint),
  ('DASS_01', 'Applied to me very much or most of the time', 3::smallint, 3::smallint, 'academic_work', 3::smallint, 0::smallint),
  ('DASS_06', 'Did not apply to me at all', 0::smallint, 0::smallint, NULL::varchar, 3::smallint, 0::smallint),
  ('DASS_06', 'Applied to me to some degree, or some of the time', 1::smallint, 1::smallint, NULL::varchar, 3::smallint, 0::smallint),
  ('DASS_06', 'Applied to me to a considerable degree or a good part of time', 2::smallint, 2::smallint, NULL::varchar, 3::smallint, 0::smallint),
  ('DASS_06', 'Applied to me very much or most of the time', 3::smallint, 3::smallint, NULL::varchar, 3::smallint, 0::smallint),
  ('DASS_08', 'Did not apply to me at all', 0::smallint, 0::smallint, NULL::varchar, 3::smallint, 0::smallint),
  ('DASS_08', 'Applied to me to some degree, or some of the time', 1::smallint, 1::smallint, NULL::varchar, 3::smallint, 0::smallint),
  ('DASS_08', 'Applied to me to a considerable degree or a good part of time', 2::smallint, 2::smallint, NULL::varchar, 3::smallint, 0::smallint),
  ('DASS_08', 'Applied to me very much or most of the time', 3::smallint, 3::smallint, NULL::varchar, 3::smallint, 0::smallint),
  ('DASS_11', 'Did not apply to me at all', 0::smallint, 0::smallint, NULL::varchar, 3::smallint, 0::smallint),
  ('DASS_11', 'Applied to me to some degree, or some of the time', 1::smallint, 1::smallint, NULL::varchar, 3::smallint, 0::smallint),
  ('DASS_11', 'Applied to me to a considerable degree or a good part of time', 2::smallint, 2::smallint, NULL::varchar, 3::smallint, 0::smallint),
  ('DASS_11', 'Applied to me very much or most of the time', 3::smallint, 3::smallint, NULL::varchar, 3::smallint, 0::smallint),
  ('DASS_12', 'Did not apply to me at all', 0::smallint, 0::smallint, NULL::varchar, 3::smallint, 0::smallint),
  ('DASS_12', 'Applied to me to some degree, or some of the time', 1::smallint, 1::smallint, NULL::varchar, 3::smallint, 0::smallint),
  ('DASS_12', 'Applied to me to a considerable degree or a good part of time', 2::smallint, 2::smallint, NULL::varchar, 3::smallint, 0::smallint),
  ('DASS_12', 'Applied to me very much or most of the time', 3::smallint, 3::smallint, NULL::varchar, 3::smallint, 0::smallint),
  ('DASS_14', 'Did not apply to me at all', 0::smallint, 0::smallint, 'academic_work', 3::smallint, 0::smallint),
  ('DASS_14', 'Applied to me to some degree, or some of the time', 1::smallint, 1::smallint, 'academic_work', 3::smallint, 0::smallint),
  ('DASS_14', 'Applied to me to a considerable degree or a good part of time', 2::smallint, 2::smallint, 'academic_work', 3::smallint, 0::smallint),
  ('DASS_14', 'Applied to me very much or most of the time', 3::smallint, 3::smallint, 'academic_work', 3::smallint, 0::smallint),
  ('DASS_18', 'Did not apply to me at all', 0::smallint, 0::smallint, NULL::varchar, 3::smallint, 0::smallint),
  ('DASS_18', 'Applied to me to some degree, or some of the time', 1::smallint, 1::smallint, NULL::varchar, 3::smallint, 0::smallint),
  ('DASS_18', 'Applied to me to a considerable degree or a good part of time', 2::smallint, 2::smallint, NULL::varchar, 3::smallint, 0::smallint),
  ('DASS_18', 'Applied to me very much or most of the time', 3::smallint, 3::smallint, NULL::varchar, 3::smallint, 0::smallint)
) AS o(node_code, text, ord, weight, sp, issue, distress)
JOIN assessment_nodes n ON n.code = o.node_code
WHERE NOT EXISTS (SELECT 1 FROM assessment_options x WHERE x.node_id = n.id AND x.sort_order = o.ord);

-- Reserve / not-scored items (everything else in this file is core):
UPDATE assessment_nodes SET is_core = false
 WHERE code IN ('DASS_01', 'DASS_06', 'DASS_08', 'DASS_11', 'DASS_12', 'DASS_14', 'DASS_18');
