-- Owner: B1 (content). Reviewed by B2. Part of T007.
-- PATIENCE (impatience) (issue 2): EVERYTHING for this trait in one file. STATUS: draft (default), NOT clinically approved.
--   * 3 screening scenarios IM-G1..G3 (stage 1, no sub-topic)
--   * 16 root-cause scenarios from Uswah_Final_Assessment_Questionnaire.pdf (4 per sub-topic, tagged)
--   * 6 tie-break pairs IM-T1..T6 (weights 2/1/0/1/2 on the two sub-topics)
--   * the published-scale items for this trait (below)
-- Weight = the rating, higher = stronger reaction. No next_node_id: the app picks the next question.
-- 3FPS (Schnitker 2012), PAT3F_01..PAT3F_11: all 11 items are in this file, each mapped to a patience sub-topic by factor:
--   daily hassles -> Difficulty waiting & delays; life hardship -> Seeking instant results;
--   interpersonal -> Impulsive decisions & reactions (plausible fit, not a perfect one).
--   sort_order = the raw answer 1..5. weight = concern on the common 0-4 scale (higher = less patient):
--   5 - answer, or answer - 1 for the reverse-worded items 7 and 10 (PAT3F_07, PAT3F_10).
--   The paper's own patience score for an item is 5 - weight (or the raw answer, 6 - answer for reversed items).
--   Not core (is_core = false): they are not part of the sub-topic ranking, so every patience sub-topic keeps 4.
-- Replaces the earlier loaders V20261111_1010/1020/1030 for these items; those three files can be deleted.

-- Replaces any earlier load of these published-scale items (V20261111_1010/1020/1030, which chained them one
-- after another). Items that already have user answers are left alone.
UPDATE assessment_options o SET next_node_id = NULL
 WHERE o.next_node_id IN (SELECT n.id FROM assessment_nodes n WHERE n.code IN ('PAT3F_01', 'PAT3F_02', 'PAT3F_03', 'PAT3F_04', 'PAT3F_05', 'PAT3F_06', 'PAT3F_07', 'PAT3F_08', 'PAT3F_09', 'PAT3F_10', 'PAT3F_11')
   AND NOT EXISTS (SELECT 1 FROM assessment_responses r WHERE r.node_id = n.id)
   AND NOT EXISTS (SELECT 1 FROM assessments a WHERE a.current_node_id = n.id));
DELETE FROM assessment_nodes n
 WHERE n.code IN ('PAT3F_01', 'PAT3F_02', 'PAT3F_03', 'PAT3F_04', 'PAT3F_05', 'PAT3F_06', 'PAT3F_07', 'PAT3F_08', 'PAT3F_09', 'PAT3F_10', 'PAT3F_11')
   AND NOT EXISTS (SELECT 1 FROM assessment_responses r WHERE r.node_id = n.id)
   AND NOT EXISTS (SELECT 1 FROM assessments a WHERE a.current_node_id = n.id);

INSERT INTO assessment_nodes (code, question_text, is_root, scale_source) VALUES
  ('IM-G1', 'You have a task to finish and every little thing keeps slowing you down.

How strong would your urge be to rush, act or finish right away?', false, 'Team-written'),
  ('IM-G2', 'You are waiting for an answer that someone promised would come "very soon".

How strong would your urge be to rush, act or finish right away?', false, 'Team-written'),
  ('IM-G3', 'Someone is explaining something step by step and you already feel you understand it.

How strong would your urge be to rush, act or finish right away?', false, 'Team-written'),
  ('IM-IR-1', 'You are offered a small reward today or a much better one if you wait a few months, and waiting feels hard.

How strong would your urge be to rush, act or finish right away?', false, 'Adapted from BIS #27'),
  ('IM-IR-2', 'You see something you really want and cannot afford yet, but you could get it right now on credit or by borrowing.

How strong would your urge be to rush, act or finish right away?', false, 'Adapted from BIS #25'),
  ('IM-IR-3', 'Your teacher tells you that the effort you are making now will only pay off in a few years.

How strong would your urge be to rush, act or finish right away?', false, 'Adapted from BIS #30 (reversed)'),
  ('IM-IR-4', 'You have asked for something in du''a for a long time and it has not happened yet, while others around you seem to be getting what they wished for.

How strong would your urge be to rush, act or finish right away?', false, 'Team-written'),
  ('IM-IH-1', 'A quick opportunity comes up and you can act right away or think it over; thinking it over feels like a waste of time.

How strong would your urge be to rush, act or finish right away?', false, 'Adapted from BIS #2, EYS #4'),
  ('IM-IH-2', 'You are asked to choose between several options and everyone is waiting for your answer.

How strong would your urge be to rush, act or finish right away?', false, 'Adapted from BIS #3'),
  ('IM-IH-3', 'You read a message that annoys you and your fingers are ready to reply immediately.

How strong would your urge be to rush, act or finish right away?', false, 'Adapted from BIS #14'),
  ('IM-IH-4', 'You want to do something right now and you know it may have consequences later, but waiting feels unnecessary.

How strong would your urge be to rush, act or finish right away?', false, 'Adapted from EYS #10'),
  ('IM-DW-1', 'You are standing in a long queue at a bank, restaurant or post office and the line is hardly moving.

How strong would your urge be to rush, act or finish right away?', false, 'Adapted from JAS #1'),
  ('IM-DW-2', 'Someone takes a very long time to come to the point while talking to you.

How strong would your urge be to rush, act or finish right away?', false, 'Adapted from JAS #2'),
  ('IM-DW-3', 'You are in a long lecture or seminar and it is still far from over.

How strong would your urge be to rush, act or finish right away?', false, 'Adapted from BIS #28'),
  ('IM-DW-4', 'You have many things to do and everything feels like it must be finished faster than is possible.

How strong would your urge be to rush, act or finish right away?', false, 'Adapted from JAS #3'),
  ('IM-CG-1', 'You are working through a long, difficult problem set or reading task and it keeps feeling boring.

How strong would your urge be to rush, act or finish right away?', false, 'Adapted from BIS #18'),
  ('IM-CG-2', 'You have been learning a skill for a month and a new, more exciting hobby catches your eye.

How strong would your urge be to rush, act or finish right away?', false, 'Adapted from BIS #24'),
  ('IM-CG-3', 'You have a big project and must plan it step by step before you can start doing anything visible.

How strong would your urge be to rush, act or finish right away?', false, 'Adapted from BIS #1 (reversed)'),
  ('IM-CG-4', 'You miss two days of your routine and start to feel it is pointless to continue.

How strong would your urge be to rush, act or finish right away?', false, 'Team-written'),
  ('IM-T1', 'Which situation would make you feel impatient more?

A: wanting quick results from your effort or du''a
B: acting or speaking in a hurry', false, 'Team-written'),
  ('IM-T2', 'Which situation would make you feel impatient more?

A: wanting quick results from your effort or du''a
B: waiting and delays', false, 'Team-written'),
  ('IM-T3', 'Which situation would make you feel impatient more?

A: wanting quick results from your effort or du''a
B: losing consistency on long-term goals', false, 'Team-written'),
  ('IM-T4', 'Which situation would make you feel impatient more?

A: acting or speaking in a hurry
B: waiting and delays', false, 'Team-written'),
  ('IM-T5', 'Which situation would make you feel impatient more?

A: acting or speaking in a hurry
B: losing consistency on long-term goals', false, 'Team-written'),
  ('IM-T6', 'Which situation would make you feel impatient more?

A: waiting and delays
B: losing consistency on long-term goals', false, 'Team-written'),
  ('PAT3F_01', 'My friends would say I''m a very patient friend.', false, 'Schnitker 2012 3FPS (interpersonal)'),
  ('PAT3F_02', 'I am able to wait-out tough times.', false, 'Schnitker 2012 3FPS (life hardship)'),
  ('PAT3F_03', 'Although they''re annoying, I don''t get too upset when stuck in traffic jams.', false, 'Schnitker 2012 3FPS (daily hassles)'),
  ('PAT3F_04', 'I am patient with other people.', false, 'Schnitker 2012 3FPS (interpersonal)'),
  ('PAT3F_05', 'I find it pretty easy to be patient with a difficult life problem or illness.', false, 'Schnitker 2012 3FPS (life hardship)'),
  ('PAT3F_06', 'In general waiting in lines does not bother me.', false, 'Schnitker 2012 3FPS (daily hassles)'),
  ('PAT3F_07', 'I have trouble being patient with my close friends and family.', false, 'Schnitker 2012 3FPS (interpersonal)'),
  ('PAT3F_08', 'I am patient during life hardships.', false, 'Schnitker 2012 3FPS (life hardship)'),
  ('PAT3F_09', 'When someone is having difficulty learning something new, I will be able to help them without getting frustrated or annoyed.', false, 'Schnitker 2012 3FPS (interpersonal)'),
  ('PAT3F_10', 'I get very annoyed at red lights.', false, 'Schnitker 2012 3FPS (daily hassles)'),
  ('PAT3F_11', 'I find it easy to be patient with people.', false, 'Schnitker 2012 3FPS (interpersonal)')
ON CONFLICT (code) DO NOTHING;

-- columns: node, text, sort_order, weight, sub-problem code, issue_id, distress_weight
INSERT INTO assessment_options (node_id, option_text, sort_order, next_node_id, issue_id, weight, sub_problem_id, distress_weight)
SELECT n.id, o.text, o.ord, NULL, o.issue, o.weight,
       (SELECT id FROM sub_problems WHERE issue_id = o.issue AND dimension = 'root_cause' AND code = o.sp), o.distress
FROM (VALUES
  ('IM-G1', 'No urge', 0::smallint, 0::smallint, NULL::varchar, 2::smallint, 0::smallint),
  ('IM-G1', 'Slight urge', 1::smallint, 1::smallint, NULL::varchar, 2::smallint, 0::smallint),
  ('IM-G1', 'Moderate urge', 2::smallint, 2::smallint, NULL::varchar, 2::smallint, 0::smallint),
  ('IM-G1', 'Strong urge', 3::smallint, 3::smallint, NULL::varchar, 2::smallint, 0::smallint),
  ('IM-G1', 'Very strong urge', 4::smallint, 4::smallint, NULL::varchar, 2::smallint, 0::smallint),
  ('IM-G2', 'No urge', 0::smallint, 0::smallint, NULL::varchar, 2::smallint, 0::smallint),
  ('IM-G2', 'Slight urge', 1::smallint, 1::smallint, NULL::varchar, 2::smallint, 0::smallint),
  ('IM-G2', 'Moderate urge', 2::smallint, 2::smallint, NULL::varchar, 2::smallint, 0::smallint),
  ('IM-G2', 'Strong urge', 3::smallint, 3::smallint, NULL::varchar, 2::smallint, 0::smallint),
  ('IM-G2', 'Very strong urge', 4::smallint, 4::smallint, NULL::varchar, 2::smallint, 0::smallint),
  ('IM-G3', 'No urge', 0::smallint, 0::smallint, NULL::varchar, 2::smallint, 0::smallint),
  ('IM-G3', 'Slight urge', 1::smallint, 1::smallint, NULL::varchar, 2::smallint, 0::smallint),
  ('IM-G3', 'Moderate urge', 2::smallint, 2::smallint, NULL::varchar, 2::smallint, 0::smallint),
  ('IM-G3', 'Strong urge', 3::smallint, 3::smallint, NULL::varchar, 2::smallint, 0::smallint),
  ('IM-G3', 'Very strong urge', 4::smallint, 4::smallint, NULL::varchar, 2::smallint, 0::smallint),
  ('IM-IR-1', 'No urge', 0::smallint, 0::smallint, 'instant_results', 2::smallint, 0::smallint),
  ('IM-IR-1', 'Slight urge', 1::smallint, 1::smallint, 'instant_results', 2::smallint, 0::smallint),
  ('IM-IR-1', 'Moderate urge', 2::smallint, 2::smallint, 'instant_results', 2::smallint, 0::smallint),
  ('IM-IR-1', 'Strong urge', 3::smallint, 3::smallint, 'instant_results', 2::smallint, 0::smallint),
  ('IM-IR-1', 'Very strong urge', 4::smallint, 4::smallint, 'instant_results', 2::smallint, 0::smallint),
  ('IM-IR-2', 'No urge', 0::smallint, 0::smallint, 'instant_results', 2::smallint, 0::smallint),
  ('IM-IR-2', 'Slight urge', 1::smallint, 1::smallint, 'instant_results', 2::smallint, 0::smallint),
  ('IM-IR-2', 'Moderate urge', 2::smallint, 2::smallint, 'instant_results', 2::smallint, 0::smallint),
  ('IM-IR-2', 'Strong urge', 3::smallint, 3::smallint, 'instant_results', 2::smallint, 0::smallint),
  ('IM-IR-2', 'Very strong urge', 4::smallint, 4::smallint, 'instant_results', 2::smallint, 0::smallint),
  ('IM-IR-3', 'No urge', 0::smallint, 0::smallint, 'instant_results', 2::smallint, 0::smallint),
  ('IM-IR-3', 'Slight urge', 1::smallint, 1::smallint, 'instant_results', 2::smallint, 0::smallint),
  ('IM-IR-3', 'Moderate urge', 2::smallint, 2::smallint, 'instant_results', 2::smallint, 0::smallint),
  ('IM-IR-3', 'Strong urge', 3::smallint, 3::smallint, 'instant_results', 2::smallint, 0::smallint),
  ('IM-IR-3', 'Very strong urge', 4::smallint, 4::smallint, 'instant_results', 2::smallint, 0::smallint),
  ('IM-IR-4', 'No urge', 0::smallint, 0::smallint, 'instant_results', 2::smallint, 0::smallint),
  ('IM-IR-4', 'Slight urge', 1::smallint, 1::smallint, 'instant_results', 2::smallint, 0::smallint),
  ('IM-IR-4', 'Moderate urge', 2::smallint, 2::smallint, 'instant_results', 2::smallint, 0::smallint),
  ('IM-IR-4', 'Strong urge', 3::smallint, 3::smallint, 'instant_results', 2::smallint, 0::smallint),
  ('IM-IR-4', 'Very strong urge', 4::smallint, 4::smallint, 'instant_results', 2::smallint, 0::smallint),
  ('IM-IH-1', 'No urge', 0::smallint, 0::smallint, 'impulsive_reactions', 2::smallint, 0::smallint),
  ('IM-IH-1', 'Slight urge', 1::smallint, 1::smallint, 'impulsive_reactions', 2::smallint, 0::smallint),
  ('IM-IH-1', 'Moderate urge', 2::smallint, 2::smallint, 'impulsive_reactions', 2::smallint, 0::smallint),
  ('IM-IH-1', 'Strong urge', 3::smallint, 3::smallint, 'impulsive_reactions', 2::smallint, 0::smallint),
  ('IM-IH-1', 'Very strong urge', 4::smallint, 4::smallint, 'impulsive_reactions', 2::smallint, 0::smallint),
  ('IM-IH-2', 'No urge', 0::smallint, 0::smallint, 'impulsive_reactions', 2::smallint, 0::smallint),
  ('IM-IH-2', 'Slight urge', 1::smallint, 1::smallint, 'impulsive_reactions', 2::smallint, 0::smallint),
  ('IM-IH-2', 'Moderate urge', 2::smallint, 2::smallint, 'impulsive_reactions', 2::smallint, 0::smallint),
  ('IM-IH-2', 'Strong urge', 3::smallint, 3::smallint, 'impulsive_reactions', 2::smallint, 0::smallint),
  ('IM-IH-2', 'Very strong urge', 4::smallint, 4::smallint, 'impulsive_reactions', 2::smallint, 0::smallint),
  ('IM-IH-3', 'No urge', 0::smallint, 0::smallint, 'impulsive_reactions', 2::smallint, 0::smallint),
  ('IM-IH-3', 'Slight urge', 1::smallint, 1::smallint, 'impulsive_reactions', 2::smallint, 0::smallint),
  ('IM-IH-3', 'Moderate urge', 2::smallint, 2::smallint, 'impulsive_reactions', 2::smallint, 0::smallint),
  ('IM-IH-3', 'Strong urge', 3::smallint, 3::smallint, 'impulsive_reactions', 2::smallint, 0::smallint),
  ('IM-IH-3', 'Very strong urge', 4::smallint, 4::smallint, 'impulsive_reactions', 2::smallint, 0::smallint),
  ('IM-IH-4', 'No urge', 0::smallint, 0::smallint, 'impulsive_reactions', 2::smallint, 0::smallint),
  ('IM-IH-4', 'Slight urge', 1::smallint, 1::smallint, 'impulsive_reactions', 2::smallint, 0::smallint),
  ('IM-IH-4', 'Moderate urge', 2::smallint, 2::smallint, 'impulsive_reactions', 2::smallint, 0::smallint),
  ('IM-IH-4', 'Strong urge', 3::smallint, 3::smallint, 'impulsive_reactions', 2::smallint, 0::smallint),
  ('IM-IH-4', 'Very strong urge', 4::smallint, 4::smallint, 'impulsive_reactions', 2::smallint, 0::smallint),
  ('IM-DW-1', 'No urge', 0::smallint, 0::smallint, 'waiting_delays', 2::smallint, 0::smallint),
  ('IM-DW-1', 'Slight urge', 1::smallint, 1::smallint, 'waiting_delays', 2::smallint, 0::smallint),
  ('IM-DW-1', 'Moderate urge', 2::smallint, 2::smallint, 'waiting_delays', 2::smallint, 0::smallint),
  ('IM-DW-1', 'Strong urge', 3::smallint, 3::smallint, 'waiting_delays', 2::smallint, 0::smallint),
  ('IM-DW-1', 'Very strong urge', 4::smallint, 4::smallint, 'waiting_delays', 2::smallint, 0::smallint),
  ('IM-DW-2', 'No urge', 0::smallint, 0::smallint, 'waiting_delays', 2::smallint, 0::smallint),
  ('IM-DW-2', 'Slight urge', 1::smallint, 1::smallint, 'waiting_delays', 2::smallint, 0::smallint),
  ('IM-DW-2', 'Moderate urge', 2::smallint, 2::smallint, 'waiting_delays', 2::smallint, 0::smallint),
  ('IM-DW-2', 'Strong urge', 3::smallint, 3::smallint, 'waiting_delays', 2::smallint, 0::smallint),
  ('IM-DW-2', 'Very strong urge', 4::smallint, 4::smallint, 'waiting_delays', 2::smallint, 0::smallint),
  ('IM-DW-3', 'No urge', 0::smallint, 0::smallint, 'waiting_delays', 2::smallint, 0::smallint),
  ('IM-DW-3', 'Slight urge', 1::smallint, 1::smallint, 'waiting_delays', 2::smallint, 0::smallint),
  ('IM-DW-3', 'Moderate urge', 2::smallint, 2::smallint, 'waiting_delays', 2::smallint, 0::smallint),
  ('IM-DW-3', 'Strong urge', 3::smallint, 3::smallint, 'waiting_delays', 2::smallint, 0::smallint),
  ('IM-DW-3', 'Very strong urge', 4::smallint, 4::smallint, 'waiting_delays', 2::smallint, 0::smallint),
  ('IM-DW-4', 'No urge', 0::smallint, 0::smallint, 'waiting_delays', 2::smallint, 0::smallint),
  ('IM-DW-4', 'Slight urge', 1::smallint, 1::smallint, 'waiting_delays', 2::smallint, 0::smallint),
  ('IM-DW-4', 'Moderate urge', 2::smallint, 2::smallint, 'waiting_delays', 2::smallint, 0::smallint),
  ('IM-DW-4', 'Strong urge', 3::smallint, 3::smallint, 'waiting_delays', 2::smallint, 0::smallint),
  ('IM-DW-4', 'Very strong urge', 4::smallint, 4::smallint, 'waiting_delays', 2::smallint, 0::smallint),
  ('IM-CG-1', 'No urge', 0::smallint, 0::smallint, 'consistency_goals', 2::smallint, 0::smallint),
  ('IM-CG-1', 'Slight urge', 1::smallint, 1::smallint, 'consistency_goals', 2::smallint, 0::smallint),
  ('IM-CG-1', 'Moderate urge', 2::smallint, 2::smallint, 'consistency_goals', 2::smallint, 0::smallint),
  ('IM-CG-1', 'Strong urge', 3::smallint, 3::smallint, 'consistency_goals', 2::smallint, 0::smallint),
  ('IM-CG-1', 'Very strong urge', 4::smallint, 4::smallint, 'consistency_goals', 2::smallint, 0::smallint),
  ('IM-CG-2', 'No urge', 0::smallint, 0::smallint, 'consistency_goals', 2::smallint, 0::smallint),
  ('IM-CG-2', 'Slight urge', 1::smallint, 1::smallint, 'consistency_goals', 2::smallint, 0::smallint),
  ('IM-CG-2', 'Moderate urge', 2::smallint, 2::smallint, 'consistency_goals', 2::smallint, 0::smallint),
  ('IM-CG-2', 'Strong urge', 3::smallint, 3::smallint, 'consistency_goals', 2::smallint, 0::smallint),
  ('IM-CG-2', 'Very strong urge', 4::smallint, 4::smallint, 'consistency_goals', 2::smallint, 0::smallint),
  ('IM-CG-3', 'No urge', 0::smallint, 0::smallint, 'consistency_goals', 2::smallint, 0::smallint),
  ('IM-CG-3', 'Slight urge', 1::smallint, 1::smallint, 'consistency_goals', 2::smallint, 0::smallint),
  ('IM-CG-3', 'Moderate urge', 2::smallint, 2::smallint, 'consistency_goals', 2::smallint, 0::smallint),
  ('IM-CG-3', 'Strong urge', 3::smallint, 3::smallint, 'consistency_goals', 2::smallint, 0::smallint),
  ('IM-CG-3', 'Very strong urge', 4::smallint, 4::smallint, 'consistency_goals', 2::smallint, 0::smallint),
  ('IM-CG-4', 'No urge', 0::smallint, 0::smallint, 'consistency_goals', 2::smallint, 0::smallint),
  ('IM-CG-4', 'Slight urge', 1::smallint, 1::smallint, 'consistency_goals', 2::smallint, 0::smallint),
  ('IM-CG-4', 'Moderate urge', 2::smallint, 2::smallint, 'consistency_goals', 2::smallint, 0::smallint),
  ('IM-CG-4', 'Strong urge', 3::smallint, 3::smallint, 'consistency_goals', 2::smallint, 0::smallint),
  ('IM-CG-4', 'Very strong urge', 4::smallint, 4::smallint, 'consistency_goals', 2::smallint, 0::smallint),
  ('IM-T1', 'A much more', 0::smallint, 2::smallint, 'instant_results', 2::smallint, 0::smallint),
  ('IM-T1', 'A a little more', 1::smallint, 1::smallint, 'instant_results', 2::smallint, 0::smallint),
  ('IM-T1', 'About the same', 2::smallint, 0::smallint, NULL::varchar, 2::smallint, 0::smallint),
  ('IM-T1', 'B a little more', 3::smallint, 1::smallint, 'impulsive_reactions', 2::smallint, 0::smallint),
  ('IM-T1', 'B much more', 4::smallint, 2::smallint, 'impulsive_reactions', 2::smallint, 0::smallint),
  ('IM-T2', 'A much more', 0::smallint, 2::smallint, 'instant_results', 2::smallint, 0::smallint),
  ('IM-T2', 'A a little more', 1::smallint, 1::smallint, 'instant_results', 2::smallint, 0::smallint),
  ('IM-T2', 'About the same', 2::smallint, 0::smallint, NULL::varchar, 2::smallint, 0::smallint),
  ('IM-T2', 'B a little more', 3::smallint, 1::smallint, 'waiting_delays', 2::smallint, 0::smallint),
  ('IM-T2', 'B much more', 4::smallint, 2::smallint, 'waiting_delays', 2::smallint, 0::smallint),
  ('IM-T3', 'A much more', 0::smallint, 2::smallint, 'instant_results', 2::smallint, 0::smallint),
  ('IM-T3', 'A a little more', 1::smallint, 1::smallint, 'instant_results', 2::smallint, 0::smallint),
  ('IM-T3', 'About the same', 2::smallint, 0::smallint, NULL::varchar, 2::smallint, 0::smallint),
  ('IM-T3', 'B a little more', 3::smallint, 1::smallint, 'consistency_goals', 2::smallint, 0::smallint),
  ('IM-T3', 'B much more', 4::smallint, 2::smallint, 'consistency_goals', 2::smallint, 0::smallint),
  ('IM-T4', 'A much more', 0::smallint, 2::smallint, 'impulsive_reactions', 2::smallint, 0::smallint),
  ('IM-T4', 'A a little more', 1::smallint, 1::smallint, 'impulsive_reactions', 2::smallint, 0::smallint),
  ('IM-T4', 'About the same', 2::smallint, 0::smallint, NULL::varchar, 2::smallint, 0::smallint),
  ('IM-T4', 'B a little more', 3::smallint, 1::smallint, 'waiting_delays', 2::smallint, 0::smallint),
  ('IM-T4', 'B much more', 4::smallint, 2::smallint, 'waiting_delays', 2::smallint, 0::smallint),
  ('IM-T5', 'A much more', 0::smallint, 2::smallint, 'impulsive_reactions', 2::smallint, 0::smallint),
  ('IM-T5', 'A a little more', 1::smallint, 1::smallint, 'impulsive_reactions', 2::smallint, 0::smallint),
  ('IM-T5', 'About the same', 2::smallint, 0::smallint, NULL::varchar, 2::smallint, 0::smallint),
  ('IM-T5', 'B a little more', 3::smallint, 1::smallint, 'consistency_goals', 2::smallint, 0::smallint),
  ('IM-T5', 'B much more', 4::smallint, 2::smallint, 'consistency_goals', 2::smallint, 0::smallint),
  ('IM-T6', 'A much more', 0::smallint, 2::smallint, 'waiting_delays', 2::smallint, 0::smallint),
  ('IM-T6', 'A a little more', 1::smallint, 1::smallint, 'waiting_delays', 2::smallint, 0::smallint),
  ('IM-T6', 'About the same', 2::smallint, 0::smallint, NULL::varchar, 2::smallint, 0::smallint),
  ('IM-T6', 'B a little more', 3::smallint, 1::smallint, 'consistency_goals', 2::smallint, 0::smallint),
  ('IM-T6', 'B much more', 4::smallint, 2::smallint, 'consistency_goals', 2::smallint, 0::smallint),
  ('PAT3F_01', 'Not like me at all', 1::smallint, 4::smallint, 'impulsive_reactions', 2::smallint, 0::smallint),
  ('PAT3F_01', 'Unlike me', 2::smallint, 3::smallint, 'impulsive_reactions', 2::smallint, 0::smallint),
  ('PAT3F_01', 'Neutral', 3::smallint, 2::smallint, 'impulsive_reactions', 2::smallint, 0::smallint),
  ('PAT3F_01', 'Like me', 4::smallint, 1::smallint, 'impulsive_reactions', 2::smallint, 0::smallint),
  ('PAT3F_01', 'Very much like me', 5::smallint, 0::smallint, 'impulsive_reactions', 2::smallint, 0::smallint),
  ('PAT3F_02', 'Not like me at all', 1::smallint, 4::smallint, 'instant_results', 2::smallint, 0::smallint),
  ('PAT3F_02', 'Unlike me', 2::smallint, 3::smallint, 'instant_results', 2::smallint, 0::smallint),
  ('PAT3F_02', 'Neutral', 3::smallint, 2::smallint, 'instant_results', 2::smallint, 0::smallint),
  ('PAT3F_02', 'Like me', 4::smallint, 1::smallint, 'instant_results', 2::smallint, 0::smallint),
  ('PAT3F_02', 'Very much like me', 5::smallint, 0::smallint, 'instant_results', 2::smallint, 0::smallint),
  ('PAT3F_03', 'Not like me at all', 1::smallint, 4::smallint, 'waiting_delays', 2::smallint, 0::smallint),
  ('PAT3F_03', 'Unlike me', 2::smallint, 3::smallint, 'waiting_delays', 2::smallint, 0::smallint),
  ('PAT3F_03', 'Neutral', 3::smallint, 2::smallint, 'waiting_delays', 2::smallint, 0::smallint),
  ('PAT3F_03', 'Like me', 4::smallint, 1::smallint, 'waiting_delays', 2::smallint, 0::smallint),
  ('PAT3F_03', 'Very much like me', 5::smallint, 0::smallint, 'waiting_delays', 2::smallint, 0::smallint),
  ('PAT3F_04', 'Not like me at all', 1::smallint, 4::smallint, 'impulsive_reactions', 2::smallint, 0::smallint),
  ('PAT3F_04', 'Unlike me', 2::smallint, 3::smallint, 'impulsive_reactions', 2::smallint, 0::smallint),
  ('PAT3F_04', 'Neutral', 3::smallint, 2::smallint, 'impulsive_reactions', 2::smallint, 0::smallint),
  ('PAT3F_04', 'Like me', 4::smallint, 1::smallint, 'impulsive_reactions', 2::smallint, 0::smallint),
  ('PAT3F_04', 'Very much like me', 5::smallint, 0::smallint, 'impulsive_reactions', 2::smallint, 0::smallint),
  ('PAT3F_05', 'Not like me at all', 1::smallint, 4::smallint, 'instant_results', 2::smallint, 0::smallint),
  ('PAT3F_05', 'Unlike me', 2::smallint, 3::smallint, 'instant_results', 2::smallint, 0::smallint),
  ('PAT3F_05', 'Neutral', 3::smallint, 2::smallint, 'instant_results', 2::smallint, 0::smallint),
  ('PAT3F_05', 'Like me', 4::smallint, 1::smallint, 'instant_results', 2::smallint, 0::smallint),
  ('PAT3F_05', 'Very much like me', 5::smallint, 0::smallint, 'instant_results', 2::smallint, 0::smallint),
  ('PAT3F_06', 'Not like me at all', 1::smallint, 4::smallint, 'waiting_delays', 2::smallint, 0::smallint),
  ('PAT3F_06', 'Unlike me', 2::smallint, 3::smallint, 'waiting_delays', 2::smallint, 0::smallint),
  ('PAT3F_06', 'Neutral', 3::smallint, 2::smallint, 'waiting_delays', 2::smallint, 0::smallint),
  ('PAT3F_06', 'Like me', 4::smallint, 1::smallint, 'waiting_delays', 2::smallint, 0::smallint),
  ('PAT3F_06', 'Very much like me', 5::smallint, 0::smallint, 'waiting_delays', 2::smallint, 0::smallint),
  ('PAT3F_07', 'Not like me at all', 1::smallint, 0::smallint, 'impulsive_reactions', 2::smallint, 0::smallint),
  ('PAT3F_07', 'Unlike me', 2::smallint, 1::smallint, 'impulsive_reactions', 2::smallint, 0::smallint),
  ('PAT3F_07', 'Neutral', 3::smallint, 2::smallint, 'impulsive_reactions', 2::smallint, 0::smallint),
  ('PAT3F_07', 'Like me', 4::smallint, 3::smallint, 'impulsive_reactions', 2::smallint, 0::smallint),
  ('PAT3F_07', 'Very much like me', 5::smallint, 4::smallint, 'impulsive_reactions', 2::smallint, 0::smallint),
  ('PAT3F_08', 'Not like me at all', 1::smallint, 4::smallint, 'instant_results', 2::smallint, 0::smallint),
  ('PAT3F_08', 'Unlike me', 2::smallint, 3::smallint, 'instant_results', 2::smallint, 0::smallint),
  ('PAT3F_08', 'Neutral', 3::smallint, 2::smallint, 'instant_results', 2::smallint, 0::smallint),
  ('PAT3F_08', 'Like me', 4::smallint, 1::smallint, 'instant_results', 2::smallint, 0::smallint),
  ('PAT3F_08', 'Very much like me', 5::smallint, 0::smallint, 'instant_results', 2::smallint, 0::smallint),
  ('PAT3F_09', 'Not like me at all', 1::smallint, 4::smallint, 'impulsive_reactions', 2::smallint, 0::smallint),
  ('PAT3F_09', 'Unlike me', 2::smallint, 3::smallint, 'impulsive_reactions', 2::smallint, 0::smallint),
  ('PAT3F_09', 'Neutral', 3::smallint, 2::smallint, 'impulsive_reactions', 2::smallint, 0::smallint),
  ('PAT3F_09', 'Like me', 4::smallint, 1::smallint, 'impulsive_reactions', 2::smallint, 0::smallint),
  ('PAT3F_09', 'Very much like me', 5::smallint, 0::smallint, 'impulsive_reactions', 2::smallint, 0::smallint),
  ('PAT3F_10', 'Not like me at all', 1::smallint, 0::smallint, 'waiting_delays', 2::smallint, 0::smallint),
  ('PAT3F_10', 'Unlike me', 2::smallint, 1::smallint, 'waiting_delays', 2::smallint, 0::smallint),
  ('PAT3F_10', 'Neutral', 3::smallint, 2::smallint, 'waiting_delays', 2::smallint, 0::smallint),
  ('PAT3F_10', 'Like me', 4::smallint, 3::smallint, 'waiting_delays', 2::smallint, 0::smallint),
  ('PAT3F_10', 'Very much like me', 5::smallint, 4::smallint, 'waiting_delays', 2::smallint, 0::smallint),
  ('PAT3F_11', 'Not like me at all', 1::smallint, 4::smallint, 'impulsive_reactions', 2::smallint, 0::smallint),
  ('PAT3F_11', 'Unlike me', 2::smallint, 3::smallint, 'impulsive_reactions', 2::smallint, 0::smallint),
  ('PAT3F_11', 'Neutral', 3::smallint, 2::smallint, 'impulsive_reactions', 2::smallint, 0::smallint),
  ('PAT3F_11', 'Like me', 4::smallint, 1::smallint, 'impulsive_reactions', 2::smallint, 0::smallint),
  ('PAT3F_11', 'Very much like me', 5::smallint, 0::smallint, 'impulsive_reactions', 2::smallint, 0::smallint)
) AS o(node_code, text, ord, weight, sp, issue, distress)
JOIN assessment_nodes n ON n.code = o.node_code
WHERE NOT EXISTS (SELECT 1 FROM assessment_options x WHERE x.node_id = n.id AND x.sort_order = o.ord);

-- Reserve / not-scored items (everything else in this file is core):
UPDATE assessment_nodes SET is_core = false
 WHERE code IN ('PAT3F_01', 'PAT3F_02', 'PAT3F_03', 'PAT3F_04', 'PAT3F_05', 'PAT3F_06', 'PAT3F_07', 'PAT3F_08', 'PAT3F_09', 'PAT3F_10', 'PAT3F_11');
