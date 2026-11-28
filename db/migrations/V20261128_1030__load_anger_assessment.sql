-- Owner: B1 (content). Reviewed by B2. Part of T007.
-- ANGER (issue 1): EVERYTHING for this trait in one file. STATUS: draft (default), NOT clinically approved.
--   * 3 screening scenarios AN-G1..G3 (stage 1, no sub-topic)
--   * 16 root-cause scenarios from Uswah_Final_Assessment_Questionnaire.pdf (4 per sub-topic, tagged)
--   * 6 tie-break pairs AN-T1..T6 (weights 2/1/0/1/2 on the two sub-topics)
--   * the published-scale items for this trait (below)
-- Weight = the rating, higher = stronger reaction. No next_node_id: the app picks the next question.
-- NOVACO NAS-PI (WPS), NAS_01..NAS_25 (0-4): all 25 items are in this file, each mapped to its anger sub-topic
--   (the last-but-two value of each answer row below is the sub-topic code). Items verbatim from the repo.
--   Core (scored): 6 per sub-topic = 4 original + the 2 Novaco items chosen below. The other Novaco items
--   and AN-DU-4 / AN-FL-2 are reserve (is_core = false).
-- Replaces the earlier loaders V20261111_1010/1020/1030 for these items; those three files can be deleted.

-- Replaces any earlier load of these published-scale items (V20261111_1010/1020/1030, which chained them one
-- after another). Items that already have user answers are left alone.
UPDATE assessment_options o SET next_node_id = NULL
 WHERE o.next_node_id IN (SELECT n.id FROM assessment_nodes n WHERE n.code IN ('NAS_01', 'NAS_02', 'NAS_03', 'NAS_04', 'NAS_05', 'NAS_06', 'NAS_07', 'NAS_08', 'NAS_09', 'NAS_10', 'NAS_11', 'NAS_12', 'NAS_13', 'NAS_14', 'NAS_15', 'NAS_16', 'NAS_17', 'NAS_18', 'NAS_19', 'NAS_20', 'NAS_21', 'NAS_22', 'NAS_23', 'NAS_24', 'NAS_25')
   AND NOT EXISTS (SELECT 1 FROM assessment_responses r WHERE r.node_id = n.id)
   AND NOT EXISTS (SELECT 1 FROM assessments a WHERE a.current_node_id = n.id));
DELETE FROM assessment_nodes n
 WHERE n.code IN ('NAS_01', 'NAS_02', 'NAS_03', 'NAS_04', 'NAS_05', 'NAS_06', 'NAS_07', 'NAS_08', 'NAS_09', 'NAS_10', 'NAS_11', 'NAS_12', 'NAS_13', 'NAS_14', 'NAS_15', 'NAS_16', 'NAS_17', 'NAS_18', 'NAS_19', 'NAS_20', 'NAS_21', 'NAS_22', 'NAS_23', 'NAS_24', 'NAS_25')
   AND NOT EXISTS (SELECT 1 FROM assessment_responses r WHERE r.node_id = n.id)
   AND NOT EXISTS (SELECT 1 FROM assessments a WHERE a.current_node_id = n.id);

INSERT INTO assessment_nodes (code, question_text, is_root, scale_source) VALUES
  ('AN-G1', 'Something small goes wrong early in your day, and then something else goes wrong right after it.

How angry would you feel?', false, 'Team-written'),
  ('AN-G2', 'You are in the middle of an argument and the other person keeps talking over you and will not let you finish.

How angry would you feel?', false, 'Team-written'),
  ('AN-G3', 'Someone near you keeps doing something that irritates you (loud calls, tapping, interrupting) even after you showed that it bothers you.

How angry would you feel?', false, 'Team-written'),
  ('AN-PP-1', 'A friend makes a joke about you in front of the group, and everyone laughs.

How angry would you feel?', false, 'Adapted from PT #2'),
  ('AN-PP-2', 'Your friends tell you, in front of others, that you lose your temper too easily.

How angry would you feel?', false, 'Adapted from PT #19'),
  ('AN-PP-3', 'A group of classmates keeps pushing you to skip something important to you, just to hang out with them.

How angry would you feel?', false, 'Team-written'),
  ('AN-PP-4', 'Someone shares an embarrassing picture or message about you in a group chat and others laugh along.

How angry would you feel?', false, 'Team-written'),
  ('AN-FC-1', 'It feels like every week there is another argument at home about something.

How angry would you feel?', false, 'Adapted from PT #6'),
  ('AN-FC-2', 'Your parents make a decision about your studies, work or schedule without asking what you think.

How angry would you feel?', false, 'Team-written'),
  ('AN-FC-3', 'Your brother or sister keeps taking your things or entering your space after you asked them not to.

How angry would you feel?', false, 'Team-written'),
  ('AN-FC-4', 'An old family argument is brought up again at a gathering and everyone starts taking sides.

How angry would you feel?', false, 'Team-written'),
  ('AN-DU-1', 'Someone walks past you without acknowledging you, and you feel they did not respect you, even though they may not have meant it.

How angry would you feel?', false, 'Adapted from PT #11'),
  ('AN-DU-2', 'You are treated unfairly at university or work, and hours later at night you are still thinking about it.

How angry would you feel?', false, 'Adapted from FOX #9'),
  ('AN-DU-3', 'Someone who wronged you in the past acts as if nothing ever happened.

How angry would you feel?', false, 'Adapted from FOX #7'),
  ('AN-DU-4', 'Someone keeps annoying you in the same way, and you feel like telling them exactly what you think of them.

How angry would you feel?', false, 'Adapted from PT #10'),
  ('AN-FL-1', 'An online order you paid for arrives broken or wrong, and the seller does not reply to your messages.

How angry would you feel?', false, 'Adapted from PT #8'),
  ('AN-FL-2', 'In a group discussion, one person insists on lecturing about something they clearly do not understand, and nobody stops them.

How angry would you feel?', false, 'Adapted from PT #20'),
  ('AN-FL-3', 'You studied hard for a test but your result is far lower than you expected.

How angry would you feel?', false, 'Team-written'),
  ('AN-FL-4', 'Your plan for the day falls apart because of something nobody could control, such as traffic, a cancelled ride or a power cut.

How angry would you feel?', false, 'Team-written'),
  ('AN-T1', 'Which situation would make you feel angry more?

A: pressure or teasing from people your age
B: arguments with your family', false, 'Team-written'),
  ('AN-T2', 'Which situation would make you feel angry more?

A: pressure or teasing from people your age
B: being disrespected or treated unfairly', false, 'Team-written'),
  ('AN-T3', 'Which situation would make you feel angry more?

A: pressure or teasing from people your age
B: failing or things not going your way', false, 'Team-written'),
  ('AN-T4', 'Which situation would make you feel angry more?

A: arguments with your family
B: being disrespected or treated unfairly', false, 'Team-written'),
  ('AN-T5', 'Which situation would make you feel angry more?

A: arguments with your family
B: failing or things not going your way', false, 'Team-written'),
  ('AN-T6', 'Which situation would make you feel angry more?

A: being disrespected or treated unfairly
B: failing or things not going your way', false, 'Team-written'),
  ('NAS_01', 'You unpack an appliance you have just bought, plug it in, and discover that it doesn''t work.', false, 'Novaco NAS-PI (WPS)'),
  ('NAS_02', 'Being overcharged by a repairman who has you over a barrel.', false, 'Novaco NAS-PI (WPS)'),
  ('NAS_03', 'Being singled out for correction, when the actions of others go unnoticed.', false, 'Novaco NAS-PI (WPS)'),
  ('NAS_04', 'Getting your car stuck in the mud or snow.', false, 'Novaco NAS-PI (WPS)'),
  ('NAS_05', 'You are talking to someone and they don''t answer you.', false, 'Novaco NAS-PI (WPS)'),
  ('NAS_06', 'Someone pretends to be something they are not.', false, 'Novaco NAS-PI (WPS)'),
  ('NAS_07', 'While you are struggling to carry four cups of coffee to your table at a cafeteria, someone bumps into you, spilling the coffee.', false, 'Novaco NAS-PI (WPS)'),
  ('NAS_08', 'You have hung up your clothes, but someone knocks them to the floor and fails to pick them up.', false, 'Novaco NAS-PI (WPS)'),
  ('NAS_09', 'You are hounded by a salesperson from the moment that you walk into a store.', false, 'Novaco NAS-PI (WPS)'),
  ('NAS_10', 'You have made arrangements to go somewhere with a person who backs off at the last minute and leaves you hanging.', false, 'Novaco NAS-PI (WPS)'),
  ('NAS_11', 'Being joked about or teased.', false, 'Novaco NAS-PI (WPS)'),
  ('NAS_12', 'Your car is stalled at a traffic light, and the guy behind you keeps blowing his horn.', false, 'Novaco NAS-PI (WPS)'),
  ('NAS_13', 'You accidentally make the wrong kind of turn in a parking lot. As you get out of your car someone yells at you, ''Where did you learn to drive?''', false, 'Novaco NAS-PI (WPS)'),
  ('NAS_14', 'Someone makes a mistake and blames it on you.', false, 'Novaco NAS-PI (WPS)'),
  ('NAS_15', 'You are trying to concentrate, but a person near you is tapping their foot.', false, 'Novaco NAS-PI (WPS)'),
  ('NAS_16', 'You lend someone an important book or tool and they fail to return it.', false, 'Novaco NAS-PI (WPS)'),
  ('NAS_17', 'You have had a busy day, and the person you live with starts to complain about how you forgot to do something that you forgot to do.', false, 'Novaco NAS-PI (WPS)'),
  ('NAS_18', 'You are trying to discuss something important with your mate or partner who isn''t giving you a chance to express your feelings.', false, 'Novaco NAS-PI (WPS)'),
  ('NAS_19', 'You are in a discussion with someone who persists in arguing about a topic they know very little about.', false, 'Novaco NAS-PI (WPS)'),
  ('NAS_20', 'Someone sticks his or her nose into an argument between you and someone else.', false, 'Novaco NAS-PI (WPS)'),
  ('NAS_21', 'You need to get somewhere quickly, but the car in front of you is going 25 mph in a 40 mph zone, and you can''t pass.', false, 'Novaco NAS-PI (WPS)'),
  ('NAS_22', 'Stepping on a gob of chewing gum.', false, 'Novaco NAS-PI (WPS)'),
  ('NAS_23', 'Being mocked by a small group of people as you pass them.', false, 'Novaco NAS-PI (WPS)'),
  ('NAS_24', 'In a hurry to get somewhere, you tear a good pair of slacks on a sharp object.', false, 'Novaco NAS-PI (WPS)'),
  ('NAS_25', 'You use your last quarter to make a phone call, but you are disconnected before you finish dialing and the quarter is lost.', false, 'Novaco NAS-PI (WPS)')
ON CONFLICT (code) DO NOTHING;

-- columns: node, text, sort_order, weight, sub-problem code, issue_id, distress_weight
INSERT INTO assessment_options (node_id, option_text, sort_order, next_node_id, issue_id, weight, sub_problem_id, distress_weight)
SELECT n.id, o.text, o.ord, NULL, o.issue, o.weight,
       (SELECT id FROM sub_problems WHERE issue_id = o.issue AND dimension = 'root_cause' AND code = o.sp), o.distress
FROM (VALUES
  ('AN-G1', 'Not bothered at all', 0::smallint, 0::smallint, NULL::varchar, 1::smallint, 0::smallint),
  ('AN-G1', 'Slightly annoyed', 1::smallint, 1::smallint, NULL::varchar, 1::smallint, 0::smallint),
  ('AN-G1', 'Moderately angry', 2::smallint, 2::smallint, NULL::varchar, 1::smallint, 0::smallint),
  ('AN-G1', 'Quite angry', 3::smallint, 3::smallint, NULL::varchar, 1::smallint, 0::smallint),
  ('AN-G1', 'Extremely angry', 4::smallint, 4::smallint, NULL::varchar, 1::smallint, 0::smallint),
  ('AN-G2', 'Not bothered at all', 0::smallint, 0::smallint, NULL::varchar, 1::smallint, 0::smallint),
  ('AN-G2', 'Slightly annoyed', 1::smallint, 1::smallint, NULL::varchar, 1::smallint, 0::smallint),
  ('AN-G2', 'Moderately angry', 2::smallint, 2::smallint, NULL::varchar, 1::smallint, 0::smallint),
  ('AN-G2', 'Quite angry', 3::smallint, 3::smallint, NULL::varchar, 1::smallint, 0::smallint),
  ('AN-G2', 'Extremely angry', 4::smallint, 4::smallint, NULL::varchar, 1::smallint, 0::smallint),
  ('AN-G3', 'Not bothered at all', 0::smallint, 0::smallint, NULL::varchar, 1::smallint, 0::smallint),
  ('AN-G3', 'Slightly annoyed', 1::smallint, 1::smallint, NULL::varchar, 1::smallint, 0::smallint),
  ('AN-G3', 'Moderately angry', 2::smallint, 2::smallint, NULL::varchar, 1::smallint, 0::smallint),
  ('AN-G3', 'Quite angry', 3::smallint, 3::smallint, NULL::varchar, 1::smallint, 0::smallint),
  ('AN-G3', 'Extremely angry', 4::smallint, 4::smallint, NULL::varchar, 1::smallint, 0::smallint),
  ('AN-PP-1', 'Not bothered at all', 0::smallint, 0::smallint, 'peer_pressure', 1::smallint, 0::smallint),
  ('AN-PP-1', 'Slightly annoyed', 1::smallint, 1::smallint, 'peer_pressure', 1::smallint, 0::smallint),
  ('AN-PP-1', 'Moderately angry', 2::smallint, 2::smallint, 'peer_pressure', 1::smallint, 0::smallint),
  ('AN-PP-1', 'Quite angry', 3::smallint, 3::smallint, 'peer_pressure', 1::smallint, 0::smallint),
  ('AN-PP-1', 'Extremely angry', 4::smallint, 4::smallint, 'peer_pressure', 1::smallint, 0::smallint),
  ('AN-PP-2', 'Not bothered at all', 0::smallint, 0::smallint, 'peer_pressure', 1::smallint, 0::smallint),
  ('AN-PP-2', 'Slightly annoyed', 1::smallint, 1::smallint, 'peer_pressure', 1::smallint, 0::smallint),
  ('AN-PP-2', 'Moderately angry', 2::smallint, 2::smallint, 'peer_pressure', 1::smallint, 0::smallint),
  ('AN-PP-2', 'Quite angry', 3::smallint, 3::smallint, 'peer_pressure', 1::smallint, 0::smallint),
  ('AN-PP-2', 'Extremely angry', 4::smallint, 4::smallint, 'peer_pressure', 1::smallint, 0::smallint),
  ('AN-PP-3', 'Not bothered at all', 0::smallint, 0::smallint, 'peer_pressure', 1::smallint, 0::smallint),
  ('AN-PP-3', 'Slightly annoyed', 1::smallint, 1::smallint, 'peer_pressure', 1::smallint, 0::smallint),
  ('AN-PP-3', 'Moderately angry', 2::smallint, 2::smallint, 'peer_pressure', 1::smallint, 0::smallint),
  ('AN-PP-3', 'Quite angry', 3::smallint, 3::smallint, 'peer_pressure', 1::smallint, 0::smallint),
  ('AN-PP-3', 'Extremely angry', 4::smallint, 4::smallint, 'peer_pressure', 1::smallint, 0::smallint),
  ('AN-PP-4', 'Not bothered at all', 0::smallint, 0::smallint, 'peer_pressure', 1::smallint, 0::smallint),
  ('AN-PP-4', 'Slightly annoyed', 1::smallint, 1::smallint, 'peer_pressure', 1::smallint, 0::smallint),
  ('AN-PP-4', 'Moderately angry', 2::smallint, 2::smallint, 'peer_pressure', 1::smallint, 0::smallint),
  ('AN-PP-4', 'Quite angry', 3::smallint, 3::smallint, 'peer_pressure', 1::smallint, 0::smallint),
  ('AN-PP-4', 'Extremely angry', 4::smallint, 4::smallint, 'peer_pressure', 1::smallint, 0::smallint),
  ('AN-FC-1', 'Not bothered at all', 0::smallint, 0::smallint, 'family_conflicts', 1::smallint, 0::smallint),
  ('AN-FC-1', 'Slightly annoyed', 1::smallint, 1::smallint, 'family_conflicts', 1::smallint, 0::smallint),
  ('AN-FC-1', 'Moderately angry', 2::smallint, 2::smallint, 'family_conflicts', 1::smallint, 0::smallint),
  ('AN-FC-1', 'Quite angry', 3::smallint, 3::smallint, 'family_conflicts', 1::smallint, 0::smallint),
  ('AN-FC-1', 'Extremely angry', 4::smallint, 4::smallint, 'family_conflicts', 1::smallint, 0::smallint),
  ('AN-FC-2', 'Not bothered at all', 0::smallint, 0::smallint, 'family_conflicts', 1::smallint, 0::smallint),
  ('AN-FC-2', 'Slightly annoyed', 1::smallint, 1::smallint, 'family_conflicts', 1::smallint, 0::smallint),
  ('AN-FC-2', 'Moderately angry', 2::smallint, 2::smallint, 'family_conflicts', 1::smallint, 0::smallint),
  ('AN-FC-2', 'Quite angry', 3::smallint, 3::smallint, 'family_conflicts', 1::smallint, 0::smallint),
  ('AN-FC-2', 'Extremely angry', 4::smallint, 4::smallint, 'family_conflicts', 1::smallint, 0::smallint),
  ('AN-FC-3', 'Not bothered at all', 0::smallint, 0::smallint, 'family_conflicts', 1::smallint, 0::smallint),
  ('AN-FC-3', 'Slightly annoyed', 1::smallint, 1::smallint, 'family_conflicts', 1::smallint, 0::smallint),
  ('AN-FC-3', 'Moderately angry', 2::smallint, 2::smallint, 'family_conflicts', 1::smallint, 0::smallint),
  ('AN-FC-3', 'Quite angry', 3::smallint, 3::smallint, 'family_conflicts', 1::smallint, 0::smallint),
  ('AN-FC-3', 'Extremely angry', 4::smallint, 4::smallint, 'family_conflicts', 1::smallint, 0::smallint),
  ('AN-FC-4', 'Not bothered at all', 0::smallint, 0::smallint, 'family_conflicts', 1::smallint, 0::smallint),
  ('AN-FC-4', 'Slightly annoyed', 1::smallint, 1::smallint, 'family_conflicts', 1::smallint, 0::smallint),
  ('AN-FC-4', 'Moderately angry', 2::smallint, 2::smallint, 'family_conflicts', 1::smallint, 0::smallint),
  ('AN-FC-4', 'Quite angry', 3::smallint, 3::smallint, 'family_conflicts', 1::smallint, 0::smallint),
  ('AN-FC-4', 'Extremely angry', 4::smallint, 4::smallint, 'family_conflicts', 1::smallint, 0::smallint),
  ('AN-DU-1', 'Not bothered at all', 0::smallint, 0::smallint, 'disrespect_unfair', 1::smallint, 0::smallint),
  ('AN-DU-1', 'Slightly annoyed', 1::smallint, 1::smallint, 'disrespect_unfair', 1::smallint, 0::smallint),
  ('AN-DU-1', 'Moderately angry', 2::smallint, 2::smallint, 'disrespect_unfair', 1::smallint, 0::smallint),
  ('AN-DU-1', 'Quite angry', 3::smallint, 3::smallint, 'disrespect_unfair', 1::smallint, 0::smallint),
  ('AN-DU-1', 'Extremely angry', 4::smallint, 4::smallint, 'disrespect_unfair', 1::smallint, 0::smallint),
  ('AN-DU-2', 'Not bothered at all', 0::smallint, 0::smallint, 'disrespect_unfair', 1::smallint, 0::smallint),
  ('AN-DU-2', 'Slightly annoyed', 1::smallint, 1::smallint, 'disrespect_unfair', 1::smallint, 0::smallint),
  ('AN-DU-2', 'Moderately angry', 2::smallint, 2::smallint, 'disrespect_unfair', 1::smallint, 0::smallint),
  ('AN-DU-2', 'Quite angry', 3::smallint, 3::smallint, 'disrespect_unfair', 1::smallint, 0::smallint),
  ('AN-DU-2', 'Extremely angry', 4::smallint, 4::smallint, 'disrespect_unfair', 1::smallint, 0::smallint),
  ('AN-DU-3', 'Not bothered at all', 0::smallint, 0::smallint, 'disrespect_unfair', 1::smallint, 0::smallint),
  ('AN-DU-3', 'Slightly annoyed', 1::smallint, 1::smallint, 'disrespect_unfair', 1::smallint, 0::smallint),
  ('AN-DU-3', 'Moderately angry', 2::smallint, 2::smallint, 'disrespect_unfair', 1::smallint, 0::smallint),
  ('AN-DU-3', 'Quite angry', 3::smallint, 3::smallint, 'disrespect_unfair', 1::smallint, 0::smallint),
  ('AN-DU-3', 'Extremely angry', 4::smallint, 4::smallint, 'disrespect_unfair', 1::smallint, 0::smallint),
  ('AN-DU-4', 'Not bothered at all', 0::smallint, 0::smallint, 'disrespect_unfair', 1::smallint, 0::smallint),
  ('AN-DU-4', 'Slightly annoyed', 1::smallint, 1::smallint, 'disrespect_unfair', 1::smallint, 0::smallint),
  ('AN-DU-4', 'Moderately angry', 2::smallint, 2::smallint, 'disrespect_unfair', 1::smallint, 0::smallint),
  ('AN-DU-4', 'Quite angry', 3::smallint, 3::smallint, 'disrespect_unfair', 1::smallint, 0::smallint),
  ('AN-DU-4', 'Extremely angry', 4::smallint, 4::smallint, 'disrespect_unfair', 1::smallint, 0::smallint),
  ('AN-FL-1', 'Not bothered at all', 0::smallint, 0::smallint, 'failure_control', 1::smallint, 0::smallint),
  ('AN-FL-1', 'Slightly annoyed', 1::smallint, 1::smallint, 'failure_control', 1::smallint, 0::smallint),
  ('AN-FL-1', 'Moderately angry', 2::smallint, 2::smallint, 'failure_control', 1::smallint, 0::smallint),
  ('AN-FL-1', 'Quite angry', 3::smallint, 3::smallint, 'failure_control', 1::smallint, 0::smallint),
  ('AN-FL-1', 'Extremely angry', 4::smallint, 4::smallint, 'failure_control', 1::smallint, 0::smallint),
  ('AN-FL-2', 'Not bothered at all', 0::smallint, 0::smallint, 'failure_control', 1::smallint, 0::smallint),
  ('AN-FL-2', 'Slightly annoyed', 1::smallint, 1::smallint, 'failure_control', 1::smallint, 0::smallint),
  ('AN-FL-2', 'Moderately angry', 2::smallint, 2::smallint, 'failure_control', 1::smallint, 0::smallint),
  ('AN-FL-2', 'Quite angry', 3::smallint, 3::smallint, 'failure_control', 1::smallint, 0::smallint),
  ('AN-FL-2', 'Extremely angry', 4::smallint, 4::smallint, 'failure_control', 1::smallint, 0::smallint),
  ('AN-FL-3', 'Not bothered at all', 0::smallint, 0::smallint, 'failure_control', 1::smallint, 0::smallint),
  ('AN-FL-3', 'Slightly annoyed', 1::smallint, 1::smallint, 'failure_control', 1::smallint, 0::smallint),
  ('AN-FL-3', 'Moderately angry', 2::smallint, 2::smallint, 'failure_control', 1::smallint, 0::smallint),
  ('AN-FL-3', 'Quite angry', 3::smallint, 3::smallint, 'failure_control', 1::smallint, 0::smallint),
  ('AN-FL-3', 'Extremely angry', 4::smallint, 4::smallint, 'failure_control', 1::smallint, 0::smallint),
  ('AN-FL-4', 'Not bothered at all', 0::smallint, 0::smallint, 'failure_control', 1::smallint, 0::smallint),
  ('AN-FL-4', 'Slightly annoyed', 1::smallint, 1::smallint, 'failure_control', 1::smallint, 0::smallint),
  ('AN-FL-4', 'Moderately angry', 2::smallint, 2::smallint, 'failure_control', 1::smallint, 0::smallint),
  ('AN-FL-4', 'Quite angry', 3::smallint, 3::smallint, 'failure_control', 1::smallint, 0::smallint),
  ('AN-FL-4', 'Extremely angry', 4::smallint, 4::smallint, 'failure_control', 1::smallint, 0::smallint),
  ('AN-T1', 'A much more', 0::smallint, 2::smallint, 'peer_pressure', 1::smallint, 0::smallint),
  ('AN-T1', 'A a little more', 1::smallint, 1::smallint, 'peer_pressure', 1::smallint, 0::smallint),
  ('AN-T1', 'About the same', 2::smallint, 0::smallint, NULL::varchar, 1::smallint, 0::smallint),
  ('AN-T1', 'B a little more', 3::smallint, 1::smallint, 'family_conflicts', 1::smallint, 0::smallint),
  ('AN-T1', 'B much more', 4::smallint, 2::smallint, 'family_conflicts', 1::smallint, 0::smallint),
  ('AN-T2', 'A much more', 0::smallint, 2::smallint, 'peer_pressure', 1::smallint, 0::smallint),
  ('AN-T2', 'A a little more', 1::smallint, 1::smallint, 'peer_pressure', 1::smallint, 0::smallint),
  ('AN-T2', 'About the same', 2::smallint, 0::smallint, NULL::varchar, 1::smallint, 0::smallint),
  ('AN-T2', 'B a little more', 3::smallint, 1::smallint, 'disrespect_unfair', 1::smallint, 0::smallint),
  ('AN-T2', 'B much more', 4::smallint, 2::smallint, 'disrespect_unfair', 1::smallint, 0::smallint),
  ('AN-T3', 'A much more', 0::smallint, 2::smallint, 'peer_pressure', 1::smallint, 0::smallint),
  ('AN-T3', 'A a little more', 1::smallint, 1::smallint, 'peer_pressure', 1::smallint, 0::smallint),
  ('AN-T3', 'About the same', 2::smallint, 0::smallint, NULL::varchar, 1::smallint, 0::smallint),
  ('AN-T3', 'B a little more', 3::smallint, 1::smallint, 'failure_control', 1::smallint, 0::smallint),
  ('AN-T3', 'B much more', 4::smallint, 2::smallint, 'failure_control', 1::smallint, 0::smallint),
  ('AN-T4', 'A much more', 0::smallint, 2::smallint, 'family_conflicts', 1::smallint, 0::smallint),
  ('AN-T4', 'A a little more', 1::smallint, 1::smallint, 'family_conflicts', 1::smallint, 0::smallint),
  ('AN-T4', 'About the same', 2::smallint, 0::smallint, NULL::varchar, 1::smallint, 0::smallint),
  ('AN-T4', 'B a little more', 3::smallint, 1::smallint, 'disrespect_unfair', 1::smallint, 0::smallint),
  ('AN-T4', 'B much more', 4::smallint, 2::smallint, 'disrespect_unfair', 1::smallint, 0::smallint),
  ('AN-T5', 'A much more', 0::smallint, 2::smallint, 'family_conflicts', 1::smallint, 0::smallint),
  ('AN-T5', 'A a little more', 1::smallint, 1::smallint, 'family_conflicts', 1::smallint, 0::smallint),
  ('AN-T5', 'About the same', 2::smallint, 0::smallint, NULL::varchar, 1::smallint, 0::smallint),
  ('AN-T5', 'B a little more', 3::smallint, 1::smallint, 'failure_control', 1::smallint, 0::smallint),
  ('AN-T5', 'B much more', 4::smallint, 2::smallint, 'failure_control', 1::smallint, 0::smallint),
  ('AN-T6', 'A much more', 0::smallint, 2::smallint, 'disrespect_unfair', 1::smallint, 0::smallint),
  ('AN-T6', 'A a little more', 1::smallint, 1::smallint, 'disrespect_unfair', 1::smallint, 0::smallint),
  ('AN-T6', 'About the same', 2::smallint, 0::smallint, NULL::varchar, 1::smallint, 0::smallint),
  ('AN-T6', 'B a little more', 3::smallint, 1::smallint, 'failure_control', 1::smallint, 0::smallint),
  ('AN-T6', 'B much more', 4::smallint, 2::smallint, 'failure_control', 1::smallint, 0::smallint),
  ('NAS_01', 'Very little or no annoyance', 0::smallint, 0::smallint, 'failure_control', 1::smallint, 0::smallint),
  ('NAS_01', 'A little irritated', 1::smallint, 1::smallint, 'failure_control', 1::smallint, 0::smallint),
  ('NAS_01', 'Moderately upset', 2::smallint, 2::smallint, 'failure_control', 1::smallint, 0::smallint),
  ('NAS_01', 'Quite angry', 3::smallint, 3::smallint, 'failure_control', 1::smallint, 0::smallint),
  ('NAS_01', 'Very angry', 4::smallint, 4::smallint, 'failure_control', 1::smallint, 0::smallint),
  ('NAS_02', 'Very little or no annoyance', 0::smallint, 0::smallint, 'disrespect_unfair', 1::smallint, 0::smallint),
  ('NAS_02', 'A little irritated', 1::smallint, 1::smallint, 'disrespect_unfair', 1::smallint, 0::smallint),
  ('NAS_02', 'Moderately upset', 2::smallint, 2::smallint, 'disrespect_unfair', 1::smallint, 0::smallint),
  ('NAS_02', 'Quite angry', 3::smallint, 3::smallint, 'disrespect_unfair', 1::smallint, 0::smallint),
  ('NAS_02', 'Very angry', 4::smallint, 4::smallint, 'disrespect_unfair', 1::smallint, 0::smallint),
  ('NAS_03', 'Very little or no annoyance', 0::smallint, 0::smallint, 'disrespect_unfair', 1::smallint, 0::smallint),
  ('NAS_03', 'A little irritated', 1::smallint, 1::smallint, 'disrespect_unfair', 1::smallint, 0::smallint),
  ('NAS_03', 'Moderately upset', 2::smallint, 2::smallint, 'disrespect_unfair', 1::smallint, 0::smallint),
  ('NAS_03', 'Quite angry', 3::smallint, 3::smallint, 'disrespect_unfair', 1::smallint, 0::smallint),
  ('NAS_03', 'Very angry', 4::smallint, 4::smallint, 'disrespect_unfair', 1::smallint, 0::smallint),
  ('NAS_04', 'Very little or no annoyance', 0::smallint, 0::smallint, 'failure_control', 1::smallint, 0::smallint),
  ('NAS_04', 'A little irritated', 1::smallint, 1::smallint, 'failure_control', 1::smallint, 0::smallint),
  ('NAS_04', 'Moderately upset', 2::smallint, 2::smallint, 'failure_control', 1::smallint, 0::smallint),
  ('NAS_04', 'Quite angry', 3::smallint, 3::smallint, 'failure_control', 1::smallint, 0::smallint),
  ('NAS_04', 'Very angry', 4::smallint, 4::smallint, 'failure_control', 1::smallint, 0::smallint),
  ('NAS_05', 'Very little or no annoyance', 0::smallint, 0::smallint, 'disrespect_unfair', 1::smallint, 0::smallint),
  ('NAS_05', 'A little irritated', 1::smallint, 1::smallint, 'disrespect_unfair', 1::smallint, 0::smallint),
  ('NAS_05', 'Moderately upset', 2::smallint, 2::smallint, 'disrespect_unfair', 1::smallint, 0::smallint),
  ('NAS_05', 'Quite angry', 3::smallint, 3::smallint, 'disrespect_unfair', 1::smallint, 0::smallint),
  ('NAS_05', 'Very angry', 4::smallint, 4::smallint, 'disrespect_unfair', 1::smallint, 0::smallint),
  ('NAS_06', 'Very little or no annoyance', 0::smallint, 0::smallint, 'disrespect_unfair', 1::smallint, 0::smallint),
  ('NAS_06', 'A little irritated', 1::smallint, 1::smallint, 'disrespect_unfair', 1::smallint, 0::smallint),
  ('NAS_06', 'Moderately upset', 2::smallint, 2::smallint, 'disrespect_unfair', 1::smallint, 0::smallint),
  ('NAS_06', 'Quite angry', 3::smallint, 3::smallint, 'disrespect_unfair', 1::smallint, 0::smallint),
  ('NAS_06', 'Very angry', 4::smallint, 4::smallint, 'disrespect_unfair', 1::smallint, 0::smallint),
  ('NAS_07', 'Very little or no annoyance', 0::smallint, 0::smallint, 'failure_control', 1::smallint, 0::smallint),
  ('NAS_07', 'A little irritated', 1::smallint, 1::smallint, 'failure_control', 1::smallint, 0::smallint),
  ('NAS_07', 'Moderately upset', 2::smallint, 2::smallint, 'failure_control', 1::smallint, 0::smallint),
  ('NAS_07', 'Quite angry', 3::smallint, 3::smallint, 'failure_control', 1::smallint, 0::smallint),
  ('NAS_07', 'Very angry', 4::smallint, 4::smallint, 'failure_control', 1::smallint, 0::smallint),
  ('NAS_08', 'Very little or no annoyance', 0::smallint, 0::smallint, 'disrespect_unfair', 1::smallint, 0::smallint),
  ('NAS_08', 'A little irritated', 1::smallint, 1::smallint, 'disrespect_unfair', 1::smallint, 0::smallint),
  ('NAS_08', 'Moderately upset', 2::smallint, 2::smallint, 'disrespect_unfair', 1::smallint, 0::smallint),
  ('NAS_08', 'Quite angry', 3::smallint, 3::smallint, 'disrespect_unfair', 1::smallint, 0::smallint),
  ('NAS_08', 'Very angry', 4::smallint, 4::smallint, 'disrespect_unfair', 1::smallint, 0::smallint),
  ('NAS_09', 'Very little or no annoyance', 0::smallint, 0::smallint, 'failure_control', 1::smallint, 0::smallint),
  ('NAS_09', 'A little irritated', 1::smallint, 1::smallint, 'failure_control', 1::smallint, 0::smallint),
  ('NAS_09', 'Moderately upset', 2::smallint, 2::smallint, 'failure_control', 1::smallint, 0::smallint),
  ('NAS_09', 'Quite angry', 3::smallint, 3::smallint, 'failure_control', 1::smallint, 0::smallint),
  ('NAS_09', 'Very angry', 4::smallint, 4::smallint, 'failure_control', 1::smallint, 0::smallint),
  ('NAS_10', 'Very little or no annoyance', 0::smallint, 0::smallint, 'disrespect_unfair', 1::smallint, 0::smallint),
  ('NAS_10', 'A little irritated', 1::smallint, 1::smallint, 'disrespect_unfair', 1::smallint, 0::smallint),
  ('NAS_10', 'Moderately upset', 2::smallint, 2::smallint, 'disrespect_unfair', 1::smallint, 0::smallint),
  ('NAS_10', 'Quite angry', 3::smallint, 3::smallint, 'disrespect_unfair', 1::smallint, 0::smallint),
  ('NAS_10', 'Very angry', 4::smallint, 4::smallint, 'disrespect_unfair', 1::smallint, 0::smallint),
  ('NAS_11', 'Very little or no annoyance', 0::smallint, 0::smallint, 'peer_pressure', 1::smallint, 0::smallint),
  ('NAS_11', 'A little irritated', 1::smallint, 1::smallint, 'peer_pressure', 1::smallint, 0::smallint),
  ('NAS_11', 'Moderately upset', 2::smallint, 2::smallint, 'peer_pressure', 1::smallint, 0::smallint),
  ('NAS_11', 'Quite angry', 3::smallint, 3::smallint, 'peer_pressure', 1::smallint, 0::smallint),
  ('NAS_11', 'Very angry', 4::smallint, 4::smallint, 'peer_pressure', 1::smallint, 0::smallint),
  ('NAS_12', 'Very little or no annoyance', 0::smallint, 0::smallint, 'failure_control', 1::smallint, 0::smallint),
  ('NAS_12', 'A little irritated', 1::smallint, 1::smallint, 'failure_control', 1::smallint, 0::smallint),
  ('NAS_12', 'Moderately upset', 2::smallint, 2::smallint, 'failure_control', 1::smallint, 0::smallint),
  ('NAS_12', 'Quite angry', 3::smallint, 3::smallint, 'failure_control', 1::smallint, 0::smallint),
  ('NAS_12', 'Very angry', 4::smallint, 4::smallint, 'failure_control', 1::smallint, 0::smallint),
  ('NAS_13', 'Very little or no annoyance', 0::smallint, 0::smallint, 'disrespect_unfair', 1::smallint, 0::smallint),
  ('NAS_13', 'A little irritated', 1::smallint, 1::smallint, 'disrespect_unfair', 1::smallint, 0::smallint),
  ('NAS_13', 'Moderately upset', 2::smallint, 2::smallint, 'disrespect_unfair', 1::smallint, 0::smallint),
  ('NAS_13', 'Quite angry', 3::smallint, 3::smallint, 'disrespect_unfair', 1::smallint, 0::smallint),
  ('NAS_13', 'Very angry', 4::smallint, 4::smallint, 'disrespect_unfair', 1::smallint, 0::smallint),
  ('NAS_14', 'Very little or no annoyance', 0::smallint, 0::smallint, 'disrespect_unfair', 1::smallint, 0::smallint),
  ('NAS_14', 'A little irritated', 1::smallint, 1::smallint, 'disrespect_unfair', 1::smallint, 0::smallint),
  ('NAS_14', 'Moderately upset', 2::smallint, 2::smallint, 'disrespect_unfair', 1::smallint, 0::smallint),
  ('NAS_14', 'Quite angry', 3::smallint, 3::smallint, 'disrespect_unfair', 1::smallint, 0::smallint),
  ('NAS_14', 'Very angry', 4::smallint, 4::smallint, 'disrespect_unfair', 1::smallint, 0::smallint),
  ('NAS_15', 'Very little or no annoyance', 0::smallint, 0::smallint, 'failure_control', 1::smallint, 0::smallint),
  ('NAS_15', 'A little irritated', 1::smallint, 1::smallint, 'failure_control', 1::smallint, 0::smallint),
  ('NAS_15', 'Moderately upset', 2::smallint, 2::smallint, 'failure_control', 1::smallint, 0::smallint),
  ('NAS_15', 'Quite angry', 3::smallint, 3::smallint, 'failure_control', 1::smallint, 0::smallint),
  ('NAS_15', 'Very angry', 4::smallint, 4::smallint, 'failure_control', 1::smallint, 0::smallint),
  ('NAS_16', 'Very little or no annoyance', 0::smallint, 0::smallint, 'disrespect_unfair', 1::smallint, 0::smallint),
  ('NAS_16', 'A little irritated', 1::smallint, 1::smallint, 'disrespect_unfair', 1::smallint, 0::smallint),
  ('NAS_16', 'Moderately upset', 2::smallint, 2::smallint, 'disrespect_unfair', 1::smallint, 0::smallint),
  ('NAS_16', 'Quite angry', 3::smallint, 3::smallint, 'disrespect_unfair', 1::smallint, 0::smallint),
  ('NAS_16', 'Very angry', 4::smallint, 4::smallint, 'disrespect_unfair', 1::smallint, 0::smallint),
  ('NAS_17', 'Very little or no annoyance', 0::smallint, 0::smallint, 'family_conflicts', 1::smallint, 0::smallint),
  ('NAS_17', 'A little irritated', 1::smallint, 1::smallint, 'family_conflicts', 1::smallint, 0::smallint),
  ('NAS_17', 'Moderately upset', 2::smallint, 2::smallint, 'family_conflicts', 1::smallint, 0::smallint),
  ('NAS_17', 'Quite angry', 3::smallint, 3::smallint, 'family_conflicts', 1::smallint, 0::smallint),
  ('NAS_17', 'Very angry', 4::smallint, 4::smallint, 'family_conflicts', 1::smallint, 0::smallint),
  ('NAS_18', 'Very little or no annoyance', 0::smallint, 0::smallint, 'family_conflicts', 1::smallint, 0::smallint),
  ('NAS_18', 'A little irritated', 1::smallint, 1::smallint, 'family_conflicts', 1::smallint, 0::smallint),
  ('NAS_18', 'Moderately upset', 2::smallint, 2::smallint, 'family_conflicts', 1::smallint, 0::smallint),
  ('NAS_18', 'Quite angry', 3::smallint, 3::smallint, 'family_conflicts', 1::smallint, 0::smallint),
  ('NAS_18', 'Very angry', 4::smallint, 4::smallint, 'family_conflicts', 1::smallint, 0::smallint),
  ('NAS_19', 'Very little or no annoyance', 0::smallint, 0::smallint, 'failure_control', 1::smallint, 0::smallint),
  ('NAS_19', 'A little irritated', 1::smallint, 1::smallint, 'failure_control', 1::smallint, 0::smallint),
  ('NAS_19', 'Moderately upset', 2::smallint, 2::smallint, 'failure_control', 1::smallint, 0::smallint),
  ('NAS_19', 'Quite angry', 3::smallint, 3::smallint, 'failure_control', 1::smallint, 0::smallint),
  ('NAS_19', 'Very angry', 4::smallint, 4::smallint, 'failure_control', 1::smallint, 0::smallint),
  ('NAS_20', 'Very little or no annoyance', 0::smallint, 0::smallint, 'disrespect_unfair', 1::smallint, 0::smallint),
  ('NAS_20', 'A little irritated', 1::smallint, 1::smallint, 'disrespect_unfair', 1::smallint, 0::smallint),
  ('NAS_20', 'Moderately upset', 2::smallint, 2::smallint, 'disrespect_unfair', 1::smallint, 0::smallint),
  ('NAS_20', 'Quite angry', 3::smallint, 3::smallint, 'disrespect_unfair', 1::smallint, 0::smallint),
  ('NAS_20', 'Very angry', 4::smallint, 4::smallint, 'disrespect_unfair', 1::smallint, 0::smallint),
  ('NAS_21', 'Very little or no annoyance', 0::smallint, 0::smallint, 'failure_control', 1::smallint, 0::smallint),
  ('NAS_21', 'A little irritated', 1::smallint, 1::smallint, 'failure_control', 1::smallint, 0::smallint),
  ('NAS_21', 'Moderately upset', 2::smallint, 2::smallint, 'failure_control', 1::smallint, 0::smallint),
  ('NAS_21', 'Quite angry', 3::smallint, 3::smallint, 'failure_control', 1::smallint, 0::smallint),
  ('NAS_21', 'Very angry', 4::smallint, 4::smallint, 'failure_control', 1::smallint, 0::smallint),
  ('NAS_22', 'Very little or no annoyance', 0::smallint, 0::smallint, 'failure_control', 1::smallint, 0::smallint),
  ('NAS_22', 'A little irritated', 1::smallint, 1::smallint, 'failure_control', 1::smallint, 0::smallint),
  ('NAS_22', 'Moderately upset', 2::smallint, 2::smallint, 'failure_control', 1::smallint, 0::smallint),
  ('NAS_22', 'Quite angry', 3::smallint, 3::smallint, 'failure_control', 1::smallint, 0::smallint),
  ('NAS_22', 'Very angry', 4::smallint, 4::smallint, 'failure_control', 1::smallint, 0::smallint),
  ('NAS_23', 'Very little or no annoyance', 0::smallint, 0::smallint, 'peer_pressure', 1::smallint, 0::smallint),
  ('NAS_23', 'A little irritated', 1::smallint, 1::smallint, 'peer_pressure', 1::smallint, 0::smallint),
  ('NAS_23', 'Moderately upset', 2::smallint, 2::smallint, 'peer_pressure', 1::smallint, 0::smallint),
  ('NAS_23', 'Quite angry', 3::smallint, 3::smallint, 'peer_pressure', 1::smallint, 0::smallint),
  ('NAS_23', 'Very angry', 4::smallint, 4::smallint, 'peer_pressure', 1::smallint, 0::smallint),
  ('NAS_24', 'Very little or no annoyance', 0::smallint, 0::smallint, 'failure_control', 1::smallint, 0::smallint),
  ('NAS_24', 'A little irritated', 1::smallint, 1::smallint, 'failure_control', 1::smallint, 0::smallint),
  ('NAS_24', 'Moderately upset', 2::smallint, 2::smallint, 'failure_control', 1::smallint, 0::smallint),
  ('NAS_24', 'Quite angry', 3::smallint, 3::smallint, 'failure_control', 1::smallint, 0::smallint),
  ('NAS_24', 'Very angry', 4::smallint, 4::smallint, 'failure_control', 1::smallint, 0::smallint),
  ('NAS_25', 'Very little or no annoyance', 0::smallint, 0::smallint, 'failure_control', 1::smallint, 0::smallint),
  ('NAS_25', 'A little irritated', 1::smallint, 1::smallint, 'failure_control', 1::smallint, 0::smallint),
  ('NAS_25', 'Moderately upset', 2::smallint, 2::smallint, 'failure_control', 1::smallint, 0::smallint),
  ('NAS_25', 'Quite angry', 3::smallint, 3::smallint, 'failure_control', 1::smallint, 0::smallint),
  ('NAS_25', 'Very angry', 4::smallint, 4::smallint, 'failure_control', 1::smallint, 0::smallint)
) AS o(node_code, text, ord, weight, sp, issue, distress)
JOIN assessment_nodes n ON n.code = o.node_code
WHERE NOT EXISTS (SELECT 1 FROM assessment_options x WHERE x.node_id = n.id AND x.sort_order = o.ord);

-- Reserve / not-scored items (everything else in this file is core):
UPDATE assessment_nodes SET is_core = false
 WHERE code IN ('AN-DU-4', 'AN-FL-2', 'NAS_02', 'NAS_05', 'NAS_06', 'NAS_08', 'NAS_10', 'NAS_16', 'NAS_20', 'NAS_04', 'NAS_07', 'NAS_09', 'NAS_12', 'NAS_15', 'NAS_19', 'NAS_22', 'NAS_24');
