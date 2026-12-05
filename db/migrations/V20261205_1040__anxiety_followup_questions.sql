-- Owner: B2. DRAFT content for Anxiety. NOT clinically approved.
-- Adds screening items AX-G4 to G7 (7 per trait in total) and the Bloom follow-ups for Anxiety.
-- Follow-up options are unscored (weight 0, no issue, no sub-topic). Only A1 options carry a content_tag.
-- Chain is relinked in V20261205_1050.

-- Screening scenarios
INSERT INTO assessment_nodes (code, question_text, is_root, scale_source) VALUES
  ('AX-G4', 'You are waiting for news that matters, and there is nothing you can do to change it. How anxious would you feel?', false, 'Team-written (DRAFT)'),
  ('AX-G5', 'You are about to speak in front of people you do not know well. How anxious would you feel?', false, 'Team-written (DRAFT)'),
  ('AX-G6', 'You have a decision to make, and every option has an uncertain result. How anxious would you feel?', false, 'Team-written (DRAFT)'),
  ('AX-G7', 'You notice someone close to you seems distant, and you are not sure why. How anxious would you feel?', false, 'Team-written (DRAFT)')
ON CONFLICT (code) DO NOTHING;

INSERT INTO assessment_options (node_id, option_text, sort_order, next_node_id, issue_id, weight, sub_problem_id, distress_weight)
SELECT n.id, o.text, o.ord::smallint, NULL, o.issue::smallint, o.ord::smallint, NULL, 0::smallint
FROM (VALUES
  ('AX-G4', 'Not at all', 0, 4),
  ('AX-G4', 'Slightly uneasy', 1, 4),
  ('AX-G4', 'Moderately anxious', 2, 4),
  ('AX-G4', 'Quite anxious', 3, 4),
  ('AX-G4', 'Extremely anxious', 4, 4),
  ('AX-G5', 'Not at all', 0, 4),
  ('AX-G5', 'Slightly uneasy', 1, 4),
  ('AX-G5', 'Moderately anxious', 2, 4),
  ('AX-G5', 'Quite anxious', 3, 4),
  ('AX-G5', 'Extremely anxious', 4, 4),
  ('AX-G6', 'Not at all', 0, 4),
  ('AX-G6', 'Slightly uneasy', 1, 4),
  ('AX-G6', 'Moderately anxious', 2, 4),
  ('AX-G6', 'Quite anxious', 3, 4),
  ('AX-G6', 'Extremely anxious', 4, 4),
  ('AX-G7', 'Not at all', 0, 4),
  ('AX-G7', 'Slightly uneasy', 1, 4),
  ('AX-G7', 'Moderately anxious', 2, 4),
  ('AX-G7', 'Quite anxious', 3, 4),
  ('AX-G7', 'Extremely anxious', 4, 4)
) AS o(node_code, text, ord, issue)
JOIN assessment_nodes n ON n.code = o.node_code
WHERE NOT EXISTS (SELECT 1 FROM assessment_options x WHERE x.node_id = n.id AND x.sort_order = o.ord::smallint);

-- Bloom's follow-ups

INSERT INTO assessment_nodes (code, question_text, is_root, scale_source) VALUES
  ('FU-AX-UN-U1', 'When you face an important decision, what do you usually do first?', false, 'Team (Bloom follow-up, DRAFT)'),
  ('FU-AX-UN-A1', 'Which decisions worry you most?', false, 'Team (Bloom follow-up, DRAFT)'),
  ('FU-AX-UN-A2', 'What is behind avoiding these decisions?', false, 'Team (Bloom follow-up, DRAFT)'),
  ('FU-AX-UN-E1', 'How well does your usual way of deciding work for you?', false, 'Team (Bloom follow-up, DRAFT)'),
  ('FU-AX-CS-U1', 'What do you usually do before an exam, interview or important task?', false, 'Team (Bloom follow-up, DRAFT)'),
  ('FU-AX-CS-A1', 'What worries you most about these moments?', false, 'Team (Bloom follow-up, DRAFT)'),
  ('FU-AX-CS-A2', 'What goes on inside when you freeze or avoid?', false, 'Team (Bloom follow-up, DRAFT)'),
  ('FU-AX-CS-E1', 'How well does your usual way of preparing work?', false, 'Team (Bloom follow-up, DRAFT)'),
  ('FU-AX-RL-U1', 'When you worry about how someone close to you feels about you, what do you usually do?', false, 'Team (Bloom follow-up, DRAFT)'),
  ('FU-AX-RL-A1', 'What worries you most in these relationships?', false, 'Team (Bloom follow-up, DRAFT)'),
  ('FU-AX-RL-A2', 'What is behind pulling back?', false, 'Team (Bloom follow-up, DRAFT)'),
  ('FU-AX-RL-E1', 'How do these ways of coping affect your relationships?', false, 'Team (Bloom follow-up, DRAFT)'),
  ('FU-AX-FJ-U1', 'When you worry you might fail or be judged, what do you usually do?', false, 'Team (Bloom follow-up, DRAFT)'),
  ('FU-AX-FJ-A1', 'What do you replay most?', false, 'Team (Bloom follow-up, DRAFT)'),
  ('FU-AX-FJ-A2', 'What do you tell yourself when you avoid or stay quiet?', false, 'Team (Bloom follow-up, DRAFT)'),
  ('FU-AX-FJ-E1', 'How useful is it to keep going over things in your mind?', false, 'Team (Bloom follow-up, DRAFT)')
ON CONFLICT (code) DO NOTHING;

INSERT INTO assessment_options (node_id, option_text, sort_order, next_node_id, issue_id, weight, sub_problem_id, distress_weight, content_tag)
SELECT n.id, o.text, o.ord::smallint, NULL, NULL, 0::smallint, NULL, 0::smallint, o.tag
FROM (VALUES
  ('FU-AX-UN-U1', 0, 'Go over every possible outcome again and again', NULL),
  ('FU-AX-UN-U1', 1, 'Ask others for their opinion', NULL),
  ('FU-AX-UN-U1', 2, 'Delay the decision', NULL),
  ('FU-AX-UN-U1', 3, 'Decide quickly to make the feeling stop', NULL),
  ('FU-AX-UN-U1', 4, 'Not sure', NULL),
  ('FU-AX-UN-A1', 0, 'Choosing a field of study or career', 'future_uncertainty:career_or_study_choice'),
  ('FU-AX-UN-A1', 1, 'Decisions about marriage or relationships', 'future_uncertainty:marriage_or_relationship_decision'),
  ('FU-AX-UN-A1', 2, 'Decisions that affect my family', 'future_uncertainty:family_decision'),
  ('FU-AX-UN-A1', 3, 'Decisions with money involved', 'future_uncertainty:money_decision'),
  ('FU-AX-UN-A2', 0, 'I''m scared of choosing wrong', NULL),
  ('FU-AX-UN-A2', 1, 'I don''t feel ready yet', NULL),
  ('FU-AX-UN-A2', 2, 'I''m worried about other people''s reactions', NULL),
  ('FU-AX-UN-A2', 3, 'I''m not sure', NULL),
  ('FU-AX-UN-E1', 0, 'I usually feel fine with the outcome', NULL),
  ('FU-AX-UN-E1', 1, 'I''m okay, but the worry lingers', NULL),
  ('FU-AX-UN-E1', 2, 'It leaves me more anxious', NULL),
  ('FU-AX-UN-E1', 3, 'I''m not sure', NULL),
  ('FU-AX-CS-U1', 0, 'Prepare a lot, sometimes too much', NULL),
  ('FU-AX-CS-U1', 1, 'Feel my mind go blank when it starts', NULL),
  ('FU-AX-CS-U1', 2, 'Avoid thinking about it until the last moment', NULL),
  ('FU-AX-CS-U1', 3, 'Stay calm and follow a plan', NULL),
  ('FU-AX-CS-U1', 4, 'Not sure', NULL),
  ('FU-AX-CS-A1', 0, 'Doing badly in front of others', 'career_studies:performing_in_front_of_others'),
  ('FU-AX-CS-A1', 1, 'Not remembering what I''ve studied', 'career_studies:forgetting_studied_material'),
  ('FU-AX-CS-A1', 2, 'Not meeting someone''s expectations', 'career_studies:not_meeting_expectations'),
  ('FU-AX-CS-A1', 3, 'Running out of time', 'career_studies:running_out_of_time'),
  ('FU-AX-CS-A2', 0, 'My heart races and my thoughts go blank', NULL),
  ('FU-AX-CS-A2', 1, 'I tell myself I''m not prepared enough', NULL),
  ('FU-AX-CS-A2', 2, 'I feel too tired to start', NULL),
  ('FU-AX-CS-A2', 3, 'I''m not sure', NULL),
  ('FU-AX-CS-E1', 0, 'It helps me perform well', NULL),
  ('FU-AX-CS-E1', 1, 'It helps, but I''m still very nervous', NULL),
  ('FU-AX-CS-E1', 2, 'It makes me more anxious', NULL),
  ('FU-AX-CS-E1', 3, 'I''m not sure', NULL),
  ('FU-AX-RL-U1', 0, 'Keep checking whether they are upset with me', NULL),
  ('FU-AX-RL-U1', 1, 'Try to please them so they stay happy', NULL),
  ('FU-AX-RL-U1', 2, 'Pull back and keep my distance', NULL),
  ('FU-AX-RL-U1', 3, 'Talk to them about it directly', NULL),
  ('FU-AX-RL-U1', 4, 'Not sure', NULL),
  ('FU-AX-RL-A1', 0, 'Being rejected or left out', 'family_relationships:fear_of_rejection'),
  ('FU-AX-RL-A1', 1, 'Being misunderstood', 'family_relationships:feeling_misunderstood'),
  ('FU-AX-RL-A1', 2, 'Disappointing them', 'family_relationships:disappointing_them'),
  ('FU-AX-RL-A1', 3, 'Conflict that I can''t resolve', 'family_relationships:unresolved_conflict'),
  ('FU-AX-RL-A2', 0, 'I''m scared of being hurt', NULL),
  ('FU-AX-RL-A2', 1, 'I feel I don''t deserve their care', NULL),
  ('FU-AX-RL-A2', 2, 'I don''t want to be a burden', NULL),
  ('FU-AX-RL-A2', 3, 'I''m not sure', NULL),
  ('FU-AX-RL-E1', 0, 'They help us stay close', NULL),
  ('FU-AX-RL-E1', 1, 'They help a little, but things stay unsaid', NULL),
  ('FU-AX-RL-E1', 2, 'They push people away', NULL),
  ('FU-AX-RL-E1', 3, 'I''m not sure', NULL),
  ('FU-AX-FJ-U1', 0, 'Replay what happened or might happen', NULL),
  ('FU-AX-FJ-U1', 1, 'Imagine the worst outcome', NULL),
  ('FU-AX-FJ-U1', 2, 'Avoid the situation', NULL),
  ('FU-AX-FJ-U1', 3, 'Try to stay busy so I don''t think about it', NULL),
  ('FU-AX-FJ-U1', 4, 'Not sure', NULL),
  ('FU-AX-FJ-A1', 0, 'Things I said in conversations', 'fear_judgement:replaying_things_said'),
  ('FU-AX-FJ-A1', 1, 'Mistakes I made in the past', 'fear_judgement:replaying_past_mistakes'),
  ('FU-AX-FJ-A1', 2, 'What others might think of me', 'fear_judgement:fear_of_others_judgement'),
  ('FU-AX-FJ-A1', 3, 'My performance in front of people', 'fear_judgement:replaying_own_performance'),
  ('FU-AX-FJ-A2', 0, 'Everyone will notice my mistake', NULL),
  ('FU-AX-FJ-A2', 1, 'I''ll embarrass myself', NULL),
  ('FU-AX-FJ-A2', 2, 'It''s safer not to try', NULL),
  ('FU-AX-FJ-A2', 3, 'I''m not sure what I''m telling myself', NULL),
  ('FU-AX-FJ-E1', 0, 'It helps me prepare', NULL),
  ('FU-AX-FJ-E1', 1, 'It helps a little, but it keeps me stuck', NULL),
  ('FU-AX-FJ-E1', 2, 'It only makes me feel worse', NULL),
  ('FU-AX-FJ-E1', 3, 'I''m not sure', NULL)
) AS o(node_code, ord, text, tag)
JOIN assessment_nodes n ON n.code = o.node_code
WHERE NOT EXISTS (SELECT 1 FROM assessment_options x WHERE x.node_id = n.id AND x.sort_order = o.ord::smallint);
