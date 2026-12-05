-- Owner: B2. DRAFT content for Impatience. NOT clinically approved.
-- Adds screening items IM-G4 to G7 (7 per trait in total) and the Bloom follow-ups for Impatience.
-- Follow-up options are unscored (weight 0, no issue, no sub-topic). Only A1 options carry a content_tag.
-- Chain is relinked in V20261205_1050.

-- Screening scenarios
INSERT INTO assessment_nodes (code, question_text, is_root, scale_source) VALUES
  ('IM-G4', 'A line moves much slower than the lines beside it, and you keep wondering whether to switch. How strong would the urge to act be?', false, 'Team-written (DRAFT)'),
  ('IM-G5', 'You have put steady effort into something for weeks with no visible change yet. How strong would the urge to act be?', false, 'Team-written (DRAFT)'),
  ('IM-G6', 'You sent a message and the reply is taking much longer than you expected. How strong would the urge to act be?', false, 'Team-written (DRAFT)'),
  ('IM-G7', 'A plan needs one more step before it can finish, and you want to skip ahead. How strong would the urge to act be?', false, 'Team-written (DRAFT)')
ON CONFLICT (code) DO NOTHING;

INSERT INTO assessment_options (node_id, option_text, sort_order, next_node_id, issue_id, weight, sub_problem_id, distress_weight)
SELECT n.id, o.text, o.ord::smallint, NULL, o.issue::smallint, o.ord::smallint, NULL, 0::smallint
FROM (VALUES
  ('IM-G4', 'No urge', 0, 2),
  ('IM-G4', 'Slight urge', 1, 2),
  ('IM-G4', 'Moderate urge', 2, 2),
  ('IM-G4', 'Strong urge', 3, 2),
  ('IM-G4', 'Very strong urge', 4, 2),
  ('IM-G5', 'No urge', 0, 2),
  ('IM-G5', 'Slight urge', 1, 2),
  ('IM-G5', 'Moderate urge', 2, 2),
  ('IM-G5', 'Strong urge', 3, 2),
  ('IM-G5', 'Very strong urge', 4, 2),
  ('IM-G6', 'No urge', 0, 2),
  ('IM-G6', 'Slight urge', 1, 2),
  ('IM-G6', 'Moderate urge', 2, 2),
  ('IM-G6', 'Strong urge', 3, 2),
  ('IM-G6', 'Very strong urge', 4, 2),
  ('IM-G7', 'No urge', 0, 2),
  ('IM-G7', 'Slight urge', 1, 2),
  ('IM-G7', 'Moderate urge', 2, 2),
  ('IM-G7', 'Strong urge', 3, 2),
  ('IM-G7', 'Very strong urge', 4, 2)
) AS o(node_code, text, ord, issue)
JOIN assessment_nodes n ON n.code = o.node_code
WHERE NOT EXISTS (SELECT 1 FROM assessment_options x WHERE x.node_id = n.id AND x.sort_order = o.ord::smallint);

-- Bloom's follow-ups

INSERT INTO assessment_nodes (code, question_text, is_root, scale_source) VALUES
  ('FU-IM-IR-U1', 'When something annoys or excites you, how quickly do you usually act?', false, 'Team (Bloom follow-up, DRAFT)'),
  ('FU-IM-IR-A1', 'What usually triggers a quick reaction?', false, 'Team (Bloom follow-up, DRAFT)'),
  ('FU-IM-IR-A2', 'When you hold back, what is going on?', false, 'Team (Bloom follow-up, DRAFT)'),
  ('FU-IM-IR-E1', 'How have quick decisions usually turned out for you?', false, 'Team (Bloom follow-up, DRAFT)'),
  ('FU-IM-WD-U1', 'When you have to wait, what do you usually do first?', false, 'Team (Bloom follow-up, DRAFT)'),
  ('FU-IM-WD-A1', 'Which kind of waiting bothers you most?', false, 'Team (Bloom follow-up, DRAFT)'),
  ('FU-IM-WD-A2', 'What happens inside when you stay quiet while waiting?', false, 'Team (Bloom follow-up, DRAFT)'),
  ('FU-IM-WD-E1', 'How well does your usual way of coping with waiting work?', false, 'Team (Bloom follow-up, DRAFT)'),
  ('FU-IM-IS-U1', 'When results do not come quickly, what do you usually do?', false, 'Team (Bloom follow-up, DRAFT)'),
  ('FU-IM-IS-A1', 'What do you most want to be quick?', false, 'Team (Bloom follow-up, DRAFT)'),
  ('FU-IM-IS-A2', 'Why do you lose interest or switch?', false, 'Team (Bloom follow-up, DRAFT)'),
  ('FU-IM-IS-E1', 'How often did hurrying or switching paths get you what you wanted?', false, 'Team (Bloom follow-up, DRAFT)'),
  ('FU-IM-CG-U1', 'When you try to keep up a goal, what usually happens?', false, 'Team (Bloom follow-up, DRAFT)'),
  ('FU-IM-CG-A1', 'What breaks your routine most often?', false, 'Team (Bloom follow-up, DRAFT)'),
  ('FU-IM-CG-A2', 'What is behind drifting away from a goal?', false, 'Team (Bloom follow-up, DRAFT)'),
  ('FU-IM-CG-E1', 'How do you feel about the goals you have dropped?', false, 'Team (Bloom follow-up, DRAFT)')
ON CONFLICT (code) DO NOTHING;

INSERT INTO assessment_options (node_id, option_text, sort_order, next_node_id, issue_id, weight, sub_problem_id, distress_weight, content_tag)
SELECT n.id, o.text, o.ord::smallint, NULL, NULL, 0::smallint, NULL, 0::smallint, o.tag
FROM (VALUES
  ('FU-IM-IR-U1', 0, 'Immediately, before I think', NULL),
  ('FU-IM-IR-U1', 1, 'Within a few minutes', NULL),
  ('FU-IM-IR-U1', 2, 'I think it over first, then act', NULL),
  ('FU-IM-IR-U1', 3, 'I usually wait until the feeling passes', NULL),
  ('FU-IM-IR-U1', 4, 'Not sure', NULL),
  ('FU-IM-IR-A1', 0, 'Something unexpected that changes my plans', 'impulsive_reactions:unexpected_plan_change'),
  ('FU-IM-IR-A1', 1, 'Feeling rushed or pressured by others', 'impulsive_reactions:pressure_from_others'),
  ('FU-IM-IR-A1', 2, 'Excitement about something new', 'impulsive_reactions:excitement_new_thing'),
  ('FU-IM-IR-A1', 3, 'Being interrupted or kept waiting', 'impulsive_reactions:interrupted_or_kept_waiting'),
  ('FU-IM-IR-A2', 0, 'I''m worried I''ll regret a rushed choice', NULL),
  ('FU-IM-IR-A2', 1, 'I want to avoid a conflict', NULL),
  ('FU-IM-IR-A2', 2, 'I''m trying to think it through carefully', NULL),
  ('FU-IM-IR-A2', 3, 'I''m not sure what I want yet', NULL),
  ('FU-IM-IR-E1', 0, 'Mostly well', NULL),
  ('FU-IM-IR-E1', 1, 'Mixed: some good, some I regretted', NULL),
  ('FU-IM-IR-E1', 2, 'Mostly I regretted them', NULL),
  ('FU-IM-IR-E1', 3, 'I''m not sure', NULL),
  ('FU-IM-WD-U1', 0, 'Check my phone or keep looking at the time', NULL),
  ('FU-IM-WD-U1', 1, 'Get frustrated or restless', NULL),
  ('FU-IM-WD-U1', 2, 'Start something else to pass the time', NULL),
  ('FU-IM-WD-U1', 3, 'Stay calm and wait', NULL),
  ('FU-IM-WD-U1', 4, 'Not sure', NULL),
  ('FU-IM-WD-A1', 0, 'Waiting in queues or for transport', 'waiting_delays:queues_and_transport'),
  ('FU-IM-WD-A1', 1, 'Waiting for someone to reply or arrive', 'waiting_delays:waiting_for_reply_or_arrival'),
  ('FU-IM-WD-A1', 2, 'Waiting for a decision or result', 'waiting_delays:waiting_for_decision'),
  ('FU-IM-WD-A1', 3, 'Waiting while others seem to get ahead', 'waiting_delays:others_seem_ahead'),
  ('FU-IM-WD-A2', 0, 'I feel anxious and can''t settle', NULL),
  ('FU-IM-WD-A2', 1, 'I feel bored and irritated', NULL),
  ('FU-IM-WD-A2', 2, 'I''m thinking about what I''m missing', NULL),
  ('FU-IM-WD-A2', 3, 'I''m not sure', NULL),
  ('FU-IM-WD-E1', 0, 'It helps me stay calm', NULL),
  ('FU-IM-WD-E1', 1, 'It helps a little', NULL),
  ('FU-IM-WD-E1', 2, 'It makes the wait feel longer', NULL),
  ('FU-IM-WD-E1', 3, 'I''m not sure', NULL),
  ('FU-IM-IS-U1', 0, 'Push harder and try to speed things up', NULL),
  ('FU-IM-IS-U1', 1, 'Switch to another plan or path', NULL),
  ('FU-IM-IS-U1', 2, 'Lose interest and drop it', NULL),
  ('FU-IM-IS-U1', 3, 'Keep going at a steady pace', NULL),
  ('FU-IM-IS-U1', 4, 'Not sure', NULL),
  ('FU-IM-IS-A1', 0, 'Seeing progress in my studies or work', 'instant_results:study_work_progress_speed'),
  ('FU-IM-IS-A1', 1, 'Getting money or rewards', 'instant_results:wants_quick_money_or_rewards'),
  ('FU-IM-IS-A1', 2, 'Being recognised or praised', 'instant_results:wants_quick_recognition'),
  ('FU-IM-IS-A1', 3, 'Fixing a problem in my relationships', 'instant_results:relationship_repair_speed'),
  ('FU-IM-IS-A2', 0, 'I feel I''m not getting anywhere', NULL),
  ('FU-IM-IS-A2', 1, 'Others seem to be getting results faster', NULL),
  ('FU-IM-IS-A2', 2, 'I get bored with slow steps', NULL),
  ('FU-IM-IS-A2', 3, 'I''m not sure why', NULL),
  ('FU-IM-IS-E1', 0, 'Often', NULL),
  ('FU-IM-IS-E1', 1, 'Sometimes', NULL),
  ('FU-IM-IS-E1', 2, 'Rarely', NULL),
  ('FU-IM-IS-E1', 3, 'I''m not sure', NULL),
  ('FU-IM-CG-U1', 0, 'I start strong, then slow down', NULL),
  ('FU-IM-CG-U1', 1, 'I keep going for a while, then stop', NULL),
  ('FU-IM-CG-U1', 2, 'I put it off until a later day', NULL),
  ('FU-IM-CG-U1', 3, 'I stick with it steadily', NULL),
  ('FU-IM-CG-U1', 4, 'Not sure', NULL),
  ('FU-IM-CG-A1', 0, 'Busy days or unexpected events', 'consistency_goals:busy_days_or_events'),
  ('FU-IM-CG-A1', 1, 'Tiredness or low energy', 'consistency_goals:tiredness_low_energy'),
  ('FU-IM-CG-A1', 2, 'Distractions like phone or social media', 'consistency_goals:phone_distraction'),
  ('FU-IM-CG-A1', 3, 'Losing motivation after a few setbacks', 'consistency_goals:setbacks_lose_motivation'),
  ('FU-IM-CG-A2', 0, 'I set goals that are too big', NULL),
  ('FU-IM-CG-A2', 1, 'I don''t see the results quickly enough', NULL),
  ('FU-IM-CG-A2', 2, 'I''m not sure the goal still matters to me', NULL),
  ('FU-IM-CG-A2', 3, 'I feel guilty and avoid thinking about it', NULL),
  ('FU-IM-CG-E1', 0, 'Mostly fine, I moved on', NULL),
  ('FU-IM-CG-E1', 1, 'Disappointed, but I can try again', NULL),
  ('FU-IM-CG-E1', 2, 'Regretful and stuck', NULL),
  ('FU-IM-CG-E1', 3, 'I''m not sure', NULL)
) AS o(node_code, ord, text, tag)
JOIN assessment_nodes n ON n.code = o.node_code
WHERE NOT EXISTS (SELECT 1 FROM assessment_options x WHERE x.node_id = n.id AND x.sort_order = o.ord::smallint);
