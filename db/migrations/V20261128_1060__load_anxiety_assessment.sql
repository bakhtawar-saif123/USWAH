-- Owner: B1 (content). Reviewed by B2. Part of T007.
-- ANXIETY (issue 4): EVERYTHING for this trait in one file. STATUS: draft (default), NOT clinically approved.
--   * 3 screening scenarios AX-G1..G3 (stage 1, no sub-topic)
--   * 16 root-cause scenarios from Uswah_Final_Assessment_Questionnaire.pdf (4 per sub-topic, tagged)
--   * 6 tie-break pairs AX-T1..T6 (weights 2/1/0/1/2 on the two sub-topics)
--   * the published-scale items for this trait (below)
-- Weight = the rating, higher = stronger reaction. No next_node_id: the app picks the next question.
-- DASS-21 ANXIETY items (0-3): DASS_02, 04, 07, 09, 15, 19, 20. Verbatim from the repo.
--   Mapped: DASS_09 (clear) -> Fear of judgement; DASS_15, DASS_20 -> Future uncertainty.
--   DASS_02, 04, 07, 19 are physical symptoms and fit no single sub-topic (trait-level only).
--   Weight is the raw 0-3 answer (x 4/3 to compare with 0-4 items).
--   Not core (is_core = false): not part of the sub-topic ranking, so every anxiety sub-topic keeps 4.
-- Replaces the earlier loaders V20261111_1010/1020/1030 for these items; those three files can be deleted.

-- Replaces any earlier load of these published-scale items (V20261111_1010/1020/1030, which chained them one
-- after another). Items that already have user answers are left alone.
UPDATE assessment_options o SET next_node_id = NULL
 WHERE o.next_node_id IN (SELECT n.id FROM assessment_nodes n WHERE n.code IN ('DASS_02', 'DASS_04', 'DASS_07', 'DASS_09', 'DASS_15', 'DASS_19', 'DASS_20')
   AND NOT EXISTS (SELECT 1 FROM assessment_responses r WHERE r.node_id = n.id)
   AND NOT EXISTS (SELECT 1 FROM assessments a WHERE a.current_node_id = n.id));
DELETE FROM assessment_nodes n
 WHERE n.code IN ('DASS_02', 'DASS_04', 'DASS_07', 'DASS_09', 'DASS_15', 'DASS_19', 'DASS_20')
   AND NOT EXISTS (SELECT 1 FROM assessment_responses r WHERE r.node_id = n.id)
   AND NOT EXISTS (SELECT 1 FROM assessments a WHERE a.current_node_id = n.id);

INSERT INTO assessment_nodes (code, question_text, is_root, scale_source) VALUES
  ('AX-G1', 'For no clear reason, you feel nervous and on edge during the day.

How worried or anxious would you feel?', false, 'Adapted from GAD-7 #1'),
  ('AX-G2', 'It is a quiet evening and you try to relax, but your mind will not settle.

How worried or anxious would you feel?', false, 'Adapted from GAD-7 #4'),
  ('AX-G3', 'You are about to start something new and unfamiliar.

How worried or anxious would you feel?', false, 'Adapted from BAI #10'),
  ('AX-FU-1', 'You suddenly feel that something bad is about to happen, though you do not know what.

How worried or anxious would you feel?', false, 'Adapted from GAD-7 #7'),
  ('AX-FU-2', 'You are waiting for important news and your mind keeps imagining the worst result.

How worried or anxious would you feel?', false, 'Adapted from BAI #5'),
  ('AX-FU-3', 'You think about the coming months and cannot stop expecting things to go wrong.

How worried or anxious would you feel?', false, 'Adapted from HAMA #1'),
  ('AX-FU-4', 'You must choose between two options, such as a course, a job or a city, and the choice will affect your life for years.

How worried or anxious would you feel?', false, 'Team-written'),
  ('AX-CS-1', 'You have to speak with a teacher, boss or other senior person about something important.

How worried or anxious would you feel?', false, 'Adapted from SIAS #1'),
  ('AX-CS-2', 'In your first days in a new class or workplace you need to mix with people you do not know.

How worried or anxious would you feel?', false, 'Adapted from SIAS #4'),
  ('AX-CS-3', 'Before an important exam you sit down to revise but cannot keep your mind on the page.

How worried or anxious would you feel?', false, 'Adapted from HAMA #5'),
  ('AX-CS-4', 'You are waiting for the result of a job application or an admission.

How worried or anxious would you feel?', false, 'Team-written'),
  ('AX-FR-1', 'You think you may have let your family down.

How worried or anxious would you feel?', false, 'Adapted from PHQ-9 #6'),
  ('AX-FR-2', 'A family member or close friend asks you to talk openly about how you are really feeling.

How worried or anxious would you feel?', false, 'Adapted from SIAS #3'),
  ('AX-FR-3', 'You find yourself alone for a long time with just one other person you do not know well.

How worried or anxious would you feel?', false, 'Adapted from SIAS #8'),
  ('AX-FR-4', 'You disagree with someone close to you but feel unable to say so.

How worried or anxious would you feel?', false, 'Adapted from SIAS #13'),
  ('AX-FJ-1', 'You try to stop worrying about something, but the worry keeps coming back.

How worried or anxious would you feel?', false, 'Adapted from GAD-7 #2'),
  ('AX-FJ-2', 'You are about to speak in front of people and worry that you will look awkward.

How worried or anxious would you feel?', false, 'Adapted from SIAS #12'),
  ('AX-FJ-3', 'You are chatting in a group and fear that you will say something embarrassing.

How worried or anxious would you feel?', false, 'Adapted from SIAS #17'),
  ('AX-FJ-4', 'You are in a group and worry that nobody will pay attention to what you say.

How worried or anxious would you feel?', false, 'Adapted from SIAS #18'),
  ('AX-T1', 'Which situation would make you feel anxious more?

A: uncertainty about the future and big decisions
B: exams, jobs or career results', false, 'Team-written'),
  ('AX-T2', 'Which situation would make you feel anxious more?

A: uncertainty about the future and big decisions
B: worry about family or close people', false, 'Team-written'),
  ('AX-T3', 'Which situation would make you feel anxious more?

A: uncertainty about the future and big decisions
B: fear of being judged or overthinking', false, 'Team-written'),
  ('AX-T4', 'Which situation would make you feel anxious more?

A: exams, jobs or career results
B: worry about family or close people', false, 'Team-written'),
  ('AX-T5', 'Which situation would make you feel anxious more?

A: exams, jobs or career results
B: fear of being judged or overthinking', false, 'Team-written'),
  ('AX-T6', 'Which situation would make you feel anxious more?

A: worry about family or close people
B: fear of being judged or overthinking', false, 'Team-written'),
  ('DASS_02', 'I was aware of dryness of my mouth', false, 'DASS-21 (Lovibond & Lovibond, 1995)'),
  ('DASS_04', 'I experienced breathing difficulty (e.g. excessively rapid breathing, breathlessness in the absence of physical exertion)', false, 'DASS-21 (Lovibond & Lovibond, 1995)'),
  ('DASS_07', 'I experienced trembling (e.g. in the hands)', false, 'DASS-21 (Lovibond & Lovibond, 1995)'),
  ('DASS_09', 'I was worried about situations in which I might panic and make a fool of myself', false, 'DASS-21 (Lovibond & Lovibond, 1995)'),
  ('DASS_15', 'I felt I was close to panic', false, 'DASS-21 (Lovibond & Lovibond, 1995)'),
  ('DASS_19', 'I was aware of the action of my heart in the absence of physical exertion (e.g. sense of heart rate increase, heart missing a beat)', false, 'DASS-21 (Lovibond & Lovibond, 1995)'),
  ('DASS_20', 'I felt scared without any good reason', false, 'DASS-21 (Lovibond & Lovibond, 1995)')
ON CONFLICT (code) DO NOTHING;

-- columns: node, text, sort_order, weight, sub-problem code, issue_id, distress_weight
INSERT INTO assessment_options (node_id, option_text, sort_order, next_node_id, issue_id, weight, sub_problem_id, distress_weight)
SELECT n.id, o.text, o.ord, NULL, o.issue, o.weight,
       (SELECT id FROM sub_problems WHERE issue_id = o.issue AND dimension = 'root_cause' AND code = o.sp), o.distress
FROM (VALUES
  ('AX-G1', 'Not at all', 0::smallint, 0::smallint, NULL::varchar, 4::smallint, 0::smallint),
  ('AX-G1', 'Slightly uneasy', 1::smallint, 1::smallint, NULL::varchar, 4::smallint, 0::smallint),
  ('AX-G1', 'Moderately anxious', 2::smallint, 2::smallint, NULL::varchar, 4::smallint, 0::smallint),
  ('AX-G1', 'Quite anxious', 3::smallint, 3::smallint, NULL::varchar, 4::smallint, 0::smallint),
  ('AX-G1', 'Extremely anxious', 4::smallint, 4::smallint, NULL::varchar, 4::smallint, 0::smallint),
  ('AX-G2', 'Not at all', 0::smallint, 0::smallint, NULL::varchar, 4::smallint, 0::smallint),
  ('AX-G2', 'Slightly uneasy', 1::smallint, 1::smallint, NULL::varchar, 4::smallint, 0::smallint),
  ('AX-G2', 'Moderately anxious', 2::smallint, 2::smallint, NULL::varchar, 4::smallint, 0::smallint),
  ('AX-G2', 'Quite anxious', 3::smallint, 3::smallint, NULL::varchar, 4::smallint, 0::smallint),
  ('AX-G2', 'Extremely anxious', 4::smallint, 4::smallint, NULL::varchar, 4::smallint, 0::smallint),
  ('AX-G3', 'Not at all', 0::smallint, 0::smallint, NULL::varchar, 4::smallint, 0::smallint),
  ('AX-G3', 'Slightly uneasy', 1::smallint, 1::smallint, NULL::varchar, 4::smallint, 0::smallint),
  ('AX-G3', 'Moderately anxious', 2::smallint, 2::smallint, NULL::varchar, 4::smallint, 0::smallint),
  ('AX-G3', 'Quite anxious', 3::smallint, 3::smallint, NULL::varchar, 4::smallint, 0::smallint),
  ('AX-G3', 'Extremely anxious', 4::smallint, 4::smallint, NULL::varchar, 4::smallint, 0::smallint),
  ('AX-FU-1', 'Not at all', 0::smallint, 0::smallint, 'future_uncertainty', 4::smallint, 0::smallint),
  ('AX-FU-1', 'Slightly uneasy', 1::smallint, 1::smallint, 'future_uncertainty', 4::smallint, 0::smallint),
  ('AX-FU-1', 'Moderately anxious', 2::smallint, 2::smallint, 'future_uncertainty', 4::smallint, 0::smallint),
  ('AX-FU-1', 'Quite anxious', 3::smallint, 3::smallint, 'future_uncertainty', 4::smallint, 0::smallint),
  ('AX-FU-1', 'Extremely anxious', 4::smallint, 4::smallint, 'future_uncertainty', 4::smallint, 0::smallint),
  ('AX-FU-2', 'Not at all', 0::smallint, 0::smallint, 'future_uncertainty', 4::smallint, 0::smallint),
  ('AX-FU-2', 'Slightly uneasy', 1::smallint, 1::smallint, 'future_uncertainty', 4::smallint, 0::smallint),
  ('AX-FU-2', 'Moderately anxious', 2::smallint, 2::smallint, 'future_uncertainty', 4::smallint, 0::smallint),
  ('AX-FU-2', 'Quite anxious', 3::smallint, 3::smallint, 'future_uncertainty', 4::smallint, 0::smallint),
  ('AX-FU-2', 'Extremely anxious', 4::smallint, 4::smallint, 'future_uncertainty', 4::smallint, 0::smallint),
  ('AX-FU-3', 'Not at all', 0::smallint, 0::smallint, 'future_uncertainty', 4::smallint, 0::smallint),
  ('AX-FU-3', 'Slightly uneasy', 1::smallint, 1::smallint, 'future_uncertainty', 4::smallint, 0::smallint),
  ('AX-FU-3', 'Moderately anxious', 2::smallint, 2::smallint, 'future_uncertainty', 4::smallint, 0::smallint),
  ('AX-FU-3', 'Quite anxious', 3::smallint, 3::smallint, 'future_uncertainty', 4::smallint, 0::smallint),
  ('AX-FU-3', 'Extremely anxious', 4::smallint, 4::smallint, 'future_uncertainty', 4::smallint, 0::smallint),
  ('AX-FU-4', 'Not at all', 0::smallint, 0::smallint, 'future_uncertainty', 4::smallint, 0::smallint),
  ('AX-FU-4', 'Slightly uneasy', 1::smallint, 1::smallint, 'future_uncertainty', 4::smallint, 0::smallint),
  ('AX-FU-4', 'Moderately anxious', 2::smallint, 2::smallint, 'future_uncertainty', 4::smallint, 0::smallint),
  ('AX-FU-4', 'Quite anxious', 3::smallint, 3::smallint, 'future_uncertainty', 4::smallint, 0::smallint),
  ('AX-FU-4', 'Extremely anxious', 4::smallint, 4::smallint, 'future_uncertainty', 4::smallint, 0::smallint),
  ('AX-CS-1', 'Not at all', 0::smallint, 0::smallint, 'career_studies', 4::smallint, 0::smallint),
  ('AX-CS-1', 'Slightly uneasy', 1::smallint, 1::smallint, 'career_studies', 4::smallint, 0::smallint),
  ('AX-CS-1', 'Moderately anxious', 2::smallint, 2::smallint, 'career_studies', 4::smallint, 0::smallint),
  ('AX-CS-1', 'Quite anxious', 3::smallint, 3::smallint, 'career_studies', 4::smallint, 0::smallint),
  ('AX-CS-1', 'Extremely anxious', 4::smallint, 4::smallint, 'career_studies', 4::smallint, 0::smallint),
  ('AX-CS-2', 'Not at all', 0::smallint, 0::smallint, 'career_studies', 4::smallint, 0::smallint),
  ('AX-CS-2', 'Slightly uneasy', 1::smallint, 1::smallint, 'career_studies', 4::smallint, 0::smallint),
  ('AX-CS-2', 'Moderately anxious', 2::smallint, 2::smallint, 'career_studies', 4::smallint, 0::smallint),
  ('AX-CS-2', 'Quite anxious', 3::smallint, 3::smallint, 'career_studies', 4::smallint, 0::smallint),
  ('AX-CS-2', 'Extremely anxious', 4::smallint, 4::smallint, 'career_studies', 4::smallint, 0::smallint),
  ('AX-CS-3', 'Not at all', 0::smallint, 0::smallint, 'career_studies', 4::smallint, 0::smallint),
  ('AX-CS-3', 'Slightly uneasy', 1::smallint, 1::smallint, 'career_studies', 4::smallint, 0::smallint),
  ('AX-CS-3', 'Moderately anxious', 2::smallint, 2::smallint, 'career_studies', 4::smallint, 0::smallint),
  ('AX-CS-3', 'Quite anxious', 3::smallint, 3::smallint, 'career_studies', 4::smallint, 0::smallint),
  ('AX-CS-3', 'Extremely anxious', 4::smallint, 4::smallint, 'career_studies', 4::smallint, 0::smallint),
  ('AX-CS-4', 'Not at all', 0::smallint, 0::smallint, 'career_studies', 4::smallint, 0::smallint),
  ('AX-CS-4', 'Slightly uneasy', 1::smallint, 1::smallint, 'career_studies', 4::smallint, 0::smallint),
  ('AX-CS-4', 'Moderately anxious', 2::smallint, 2::smallint, 'career_studies', 4::smallint, 0::smallint),
  ('AX-CS-4', 'Quite anxious', 3::smallint, 3::smallint, 'career_studies', 4::smallint, 0::smallint),
  ('AX-CS-4', 'Extremely anxious', 4::smallint, 4::smallint, 'career_studies', 4::smallint, 0::smallint),
  ('AX-FR-1', 'Not at all', 0::smallint, 0::smallint, 'family_relationships', 4::smallint, 0::smallint),
  ('AX-FR-1', 'Slightly uneasy', 1::smallint, 1::smallint, 'family_relationships', 4::smallint, 0::smallint),
  ('AX-FR-1', 'Moderately anxious', 2::smallint, 2::smallint, 'family_relationships', 4::smallint, 0::smallint),
  ('AX-FR-1', 'Quite anxious', 3::smallint, 3::smallint, 'family_relationships', 4::smallint, 0::smallint),
  ('AX-FR-1', 'Extremely anxious', 4::smallint, 4::smallint, 'family_relationships', 4::smallint, 0::smallint),
  ('AX-FR-2', 'Not at all', 0::smallint, 0::smallint, 'family_relationships', 4::smallint, 0::smallint),
  ('AX-FR-2', 'Slightly uneasy', 1::smallint, 1::smallint, 'family_relationships', 4::smallint, 0::smallint),
  ('AX-FR-2', 'Moderately anxious', 2::smallint, 2::smallint, 'family_relationships', 4::smallint, 0::smallint),
  ('AX-FR-2', 'Quite anxious', 3::smallint, 3::smallint, 'family_relationships', 4::smallint, 0::smallint),
  ('AX-FR-2', 'Extremely anxious', 4::smallint, 4::smallint, 'family_relationships', 4::smallint, 0::smallint),
  ('AX-FR-3', 'Not at all', 0::smallint, 0::smallint, 'family_relationships', 4::smallint, 0::smallint),
  ('AX-FR-3', 'Slightly uneasy', 1::smallint, 1::smallint, 'family_relationships', 4::smallint, 0::smallint),
  ('AX-FR-3', 'Moderately anxious', 2::smallint, 2::smallint, 'family_relationships', 4::smallint, 0::smallint),
  ('AX-FR-3', 'Quite anxious', 3::smallint, 3::smallint, 'family_relationships', 4::smallint, 0::smallint),
  ('AX-FR-3', 'Extremely anxious', 4::smallint, 4::smallint, 'family_relationships', 4::smallint, 0::smallint),
  ('AX-FR-4', 'Not at all', 0::smallint, 0::smallint, 'family_relationships', 4::smallint, 0::smallint),
  ('AX-FR-4', 'Slightly uneasy', 1::smallint, 1::smallint, 'family_relationships', 4::smallint, 0::smallint),
  ('AX-FR-4', 'Moderately anxious', 2::smallint, 2::smallint, 'family_relationships', 4::smallint, 0::smallint),
  ('AX-FR-4', 'Quite anxious', 3::smallint, 3::smallint, 'family_relationships', 4::smallint, 0::smallint),
  ('AX-FR-4', 'Extremely anxious', 4::smallint, 4::smallint, 'family_relationships', 4::smallint, 0::smallint),
  ('AX-FJ-1', 'Not at all', 0::smallint, 0::smallint, 'fear_judgement', 4::smallint, 0::smallint),
  ('AX-FJ-1', 'Slightly uneasy', 1::smallint, 1::smallint, 'fear_judgement', 4::smallint, 0::smallint),
  ('AX-FJ-1', 'Moderately anxious', 2::smallint, 2::smallint, 'fear_judgement', 4::smallint, 0::smallint),
  ('AX-FJ-1', 'Quite anxious', 3::smallint, 3::smallint, 'fear_judgement', 4::smallint, 0::smallint),
  ('AX-FJ-1', 'Extremely anxious', 4::smallint, 4::smallint, 'fear_judgement', 4::smallint, 0::smallint),
  ('AX-FJ-2', 'Not at all', 0::smallint, 0::smallint, 'fear_judgement', 4::smallint, 0::smallint),
  ('AX-FJ-2', 'Slightly uneasy', 1::smallint, 1::smallint, 'fear_judgement', 4::smallint, 0::smallint),
  ('AX-FJ-2', 'Moderately anxious', 2::smallint, 2::smallint, 'fear_judgement', 4::smallint, 0::smallint),
  ('AX-FJ-2', 'Quite anxious', 3::smallint, 3::smallint, 'fear_judgement', 4::smallint, 0::smallint),
  ('AX-FJ-2', 'Extremely anxious', 4::smallint, 4::smallint, 'fear_judgement', 4::smallint, 0::smallint),
  ('AX-FJ-3', 'Not at all', 0::smallint, 0::smallint, 'fear_judgement', 4::smallint, 0::smallint),
  ('AX-FJ-3', 'Slightly uneasy', 1::smallint, 1::smallint, 'fear_judgement', 4::smallint, 0::smallint),
  ('AX-FJ-3', 'Moderately anxious', 2::smallint, 2::smallint, 'fear_judgement', 4::smallint, 0::smallint),
  ('AX-FJ-3', 'Quite anxious', 3::smallint, 3::smallint, 'fear_judgement', 4::smallint, 0::smallint),
  ('AX-FJ-3', 'Extremely anxious', 4::smallint, 4::smallint, 'fear_judgement', 4::smallint, 0::smallint),
  ('AX-FJ-4', 'Not at all', 0::smallint, 0::smallint, 'fear_judgement', 4::smallint, 0::smallint),
  ('AX-FJ-4', 'Slightly uneasy', 1::smallint, 1::smallint, 'fear_judgement', 4::smallint, 0::smallint),
  ('AX-FJ-4', 'Moderately anxious', 2::smallint, 2::smallint, 'fear_judgement', 4::smallint, 0::smallint),
  ('AX-FJ-4', 'Quite anxious', 3::smallint, 3::smallint, 'fear_judgement', 4::smallint, 0::smallint),
  ('AX-FJ-4', 'Extremely anxious', 4::smallint, 4::smallint, 'fear_judgement', 4::smallint, 0::smallint),
  ('AX-T1', 'A much more', 0::smallint, 2::smallint, 'future_uncertainty', 4::smallint, 0::smallint),
  ('AX-T1', 'A a little more', 1::smallint, 1::smallint, 'future_uncertainty', 4::smallint, 0::smallint),
  ('AX-T1', 'About the same', 2::smallint, 0::smallint, NULL::varchar, 4::smallint, 0::smallint),
  ('AX-T1', 'B a little more', 3::smallint, 1::smallint, 'career_studies', 4::smallint, 0::smallint),
  ('AX-T1', 'B much more', 4::smallint, 2::smallint, 'career_studies', 4::smallint, 0::smallint),
  ('AX-T2', 'A much more', 0::smallint, 2::smallint, 'future_uncertainty', 4::smallint, 0::smallint),
  ('AX-T2', 'A a little more', 1::smallint, 1::smallint, 'future_uncertainty', 4::smallint, 0::smallint),
  ('AX-T2', 'About the same', 2::smallint, 0::smallint, NULL::varchar, 4::smallint, 0::smallint),
  ('AX-T2', 'B a little more', 3::smallint, 1::smallint, 'family_relationships', 4::smallint, 0::smallint),
  ('AX-T2', 'B much more', 4::smallint, 2::smallint, 'family_relationships', 4::smallint, 0::smallint),
  ('AX-T3', 'A much more', 0::smallint, 2::smallint, 'future_uncertainty', 4::smallint, 0::smallint),
  ('AX-T3', 'A a little more', 1::smallint, 1::smallint, 'future_uncertainty', 4::smallint, 0::smallint),
  ('AX-T3', 'About the same', 2::smallint, 0::smallint, NULL::varchar, 4::smallint, 0::smallint),
  ('AX-T3', 'B a little more', 3::smallint, 1::smallint, 'fear_judgement', 4::smallint, 0::smallint),
  ('AX-T3', 'B much more', 4::smallint, 2::smallint, 'fear_judgement', 4::smallint, 0::smallint),
  ('AX-T4', 'A much more', 0::smallint, 2::smallint, 'career_studies', 4::smallint, 0::smallint),
  ('AX-T4', 'A a little more', 1::smallint, 1::smallint, 'career_studies', 4::smallint, 0::smallint),
  ('AX-T4', 'About the same', 2::smallint, 0::smallint, NULL::varchar, 4::smallint, 0::smallint),
  ('AX-T4', 'B a little more', 3::smallint, 1::smallint, 'family_relationships', 4::smallint, 0::smallint),
  ('AX-T4', 'B much more', 4::smallint, 2::smallint, 'family_relationships', 4::smallint, 0::smallint),
  ('AX-T5', 'A much more', 0::smallint, 2::smallint, 'career_studies', 4::smallint, 0::smallint),
  ('AX-T5', 'A a little more', 1::smallint, 1::smallint, 'career_studies', 4::smallint, 0::smallint),
  ('AX-T5', 'About the same', 2::smallint, 0::smallint, NULL::varchar, 4::smallint, 0::smallint),
  ('AX-T5', 'B a little more', 3::smallint, 1::smallint, 'fear_judgement', 4::smallint, 0::smallint),
  ('AX-T5', 'B much more', 4::smallint, 2::smallint, 'fear_judgement', 4::smallint, 0::smallint),
  ('AX-T6', 'A much more', 0::smallint, 2::smallint, 'family_relationships', 4::smallint, 0::smallint),
  ('AX-T6', 'A a little more', 1::smallint, 1::smallint, 'family_relationships', 4::smallint, 0::smallint),
  ('AX-T6', 'About the same', 2::smallint, 0::smallint, NULL::varchar, 4::smallint, 0::smallint),
  ('AX-T6', 'B a little more', 3::smallint, 1::smallint, 'fear_judgement', 4::smallint, 0::smallint),
  ('AX-T6', 'B much more', 4::smallint, 2::smallint, 'fear_judgement', 4::smallint, 0::smallint),
  ('DASS_02', 'Did not apply to me at all', 0::smallint, 0::smallint, NULL::varchar, 4::smallint, 0::smallint),
  ('DASS_02', 'Applied to me to some degree, or some of the time', 1::smallint, 1::smallint, NULL::varchar, 4::smallint, 0::smallint),
  ('DASS_02', 'Applied to me to a considerable degree or a good part of time', 2::smallint, 2::smallint, NULL::varchar, 4::smallint, 0::smallint),
  ('DASS_02', 'Applied to me very much or most of the time', 3::smallint, 3::smallint, NULL::varchar, 4::smallint, 0::smallint),
  ('DASS_04', 'Did not apply to me at all', 0::smallint, 0::smallint, NULL::varchar, 4::smallint, 0::smallint),
  ('DASS_04', 'Applied to me to some degree, or some of the time', 1::smallint, 1::smallint, NULL::varchar, 4::smallint, 0::smallint),
  ('DASS_04', 'Applied to me to a considerable degree or a good part of time', 2::smallint, 2::smallint, NULL::varchar, 4::smallint, 0::smallint),
  ('DASS_04', 'Applied to me very much or most of the time', 3::smallint, 3::smallint, NULL::varchar, 4::smallint, 0::smallint),
  ('DASS_07', 'Did not apply to me at all', 0::smallint, 0::smallint, NULL::varchar, 4::smallint, 0::smallint),
  ('DASS_07', 'Applied to me to some degree, or some of the time', 1::smallint, 1::smallint, NULL::varchar, 4::smallint, 0::smallint),
  ('DASS_07', 'Applied to me to a considerable degree or a good part of time', 2::smallint, 2::smallint, NULL::varchar, 4::smallint, 0::smallint),
  ('DASS_07', 'Applied to me very much or most of the time', 3::smallint, 3::smallint, NULL::varchar, 4::smallint, 0::smallint),
  ('DASS_09', 'Did not apply to me at all', 0::smallint, 0::smallint, 'fear_judgement', 4::smallint, 0::smallint),
  ('DASS_09', 'Applied to me to some degree, or some of the time', 1::smallint, 1::smallint, 'fear_judgement', 4::smallint, 0::smallint),
  ('DASS_09', 'Applied to me to a considerable degree or a good part of time', 2::smallint, 2::smallint, 'fear_judgement', 4::smallint, 0::smallint),
  ('DASS_09', 'Applied to me very much or most of the time', 3::smallint, 3::smallint, 'fear_judgement', 4::smallint, 0::smallint),
  ('DASS_15', 'Did not apply to me at all', 0::smallint, 0::smallint, 'future_uncertainty', 4::smallint, 0::smallint),
  ('DASS_15', 'Applied to me to some degree, or some of the time', 1::smallint, 1::smallint, 'future_uncertainty', 4::smallint, 0::smallint),
  ('DASS_15', 'Applied to me to a considerable degree or a good part of time', 2::smallint, 2::smallint, 'future_uncertainty', 4::smallint, 0::smallint),
  ('DASS_15', 'Applied to me very much or most of the time', 3::smallint, 3::smallint, 'future_uncertainty', 4::smallint, 0::smallint),
  ('DASS_19', 'Did not apply to me at all', 0::smallint, 0::smallint, NULL::varchar, 4::smallint, 0::smallint),
  ('DASS_19', 'Applied to me to some degree, or some of the time', 1::smallint, 1::smallint, NULL::varchar, 4::smallint, 0::smallint),
  ('DASS_19', 'Applied to me to a considerable degree or a good part of time', 2::smallint, 2::smallint, NULL::varchar, 4::smallint, 0::smallint),
  ('DASS_19', 'Applied to me very much or most of the time', 3::smallint, 3::smallint, NULL::varchar, 4::smallint, 0::smallint),
  ('DASS_20', 'Did not apply to me at all', 0::smallint, 0::smallint, 'future_uncertainty', 4::smallint, 0::smallint),
  ('DASS_20', 'Applied to me to some degree, or some of the time', 1::smallint, 1::smallint, 'future_uncertainty', 4::smallint, 0::smallint),
  ('DASS_20', 'Applied to me to a considerable degree or a good part of time', 2::smallint, 2::smallint, 'future_uncertainty', 4::smallint, 0::smallint),
  ('DASS_20', 'Applied to me very much or most of the time', 3::smallint, 3::smallint, 'future_uncertainty', 4::smallint, 0::smallint)
) AS o(node_code, text, ord, weight, sp, issue, distress)
JOIN assessment_nodes n ON n.code = o.node_code
WHERE NOT EXISTS (SELECT 1 FROM assessment_options x WHERE x.node_id = n.id AND x.sort_order = o.ord);

-- Reserve / not-scored items (everything else in this file is core):
UPDATE assessment_nodes SET is_core = false
 WHERE code IN ('DASS_02', 'DASS_04', 'DASS_07', 'DASS_09', 'DASS_15', 'DASS_19', 'DASS_20');
