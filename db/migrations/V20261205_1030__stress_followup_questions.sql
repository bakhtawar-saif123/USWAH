-- Owner: B2. DRAFT content for Stress. NOT clinically approved.
-- Adds screening items ST-G4 to G7 (7 per trait in total) and the Bloom follow-ups for Stress.
-- Follow-up options are unscored (weight 0, no issue, no sub-topic). Only A1 options carry a content_tag.
-- Chain is relinked in V20261205_1050.

-- Screening scenarios
INSERT INTO assessment_nodes (code, question_text, is_root, scale_source) VALUES
  ('ST-G4', 'Someone adds one more task to a list that is already full. How stressed would you feel?', false, 'Team-written (DRAFT)'),
  ('ST-G5', 'You are responsible for something important and unsure you will finish on time. How stressed would you feel?', false, 'Team-written (DRAFT)'),
  ('ST-G6', 'Several bills or costs come due in the same week, and you have not worked out how to cover them. How stressed would you feel?', false, 'Team-written (DRAFT)'),
  ('ST-G7', 'You have had many commitments to keep up with for several weeks and little time to rest. How stressed would you feel?', false, 'Team-written (DRAFT)')
ON CONFLICT (code) DO NOTHING;

INSERT INTO assessment_options (node_id, option_text, sort_order, next_node_id, issue_id, weight, sub_problem_id, distress_weight)
SELECT n.id, o.text, o.ord::smallint, NULL, o.issue::smallint, o.ord::smallint, NULL, 0::smallint
FROM (VALUES
  ('ST-G4', 'Not at all', 0, 3),
  ('ST-G4', 'Slightly tense', 1, 3),
  ('ST-G4', 'Moderately stressed', 2, 3),
  ('ST-G4', 'Quite stressed', 3, 3),
  ('ST-G4', 'Extremely stressed', 4, 3),
  ('ST-G5', 'Not at all', 0, 3),
  ('ST-G5', 'Slightly tense', 1, 3),
  ('ST-G5', 'Moderately stressed', 2, 3),
  ('ST-G5', 'Quite stressed', 3, 3),
  ('ST-G5', 'Extremely stressed', 4, 3),
  ('ST-G6', 'Not at all', 0, 3),
  ('ST-G6', 'Slightly tense', 1, 3),
  ('ST-G6', 'Moderately stressed', 2, 3),
  ('ST-G6', 'Quite stressed', 3, 3),
  ('ST-G6', 'Extremely stressed', 4, 3),
  ('ST-G7', 'Not at all', 0, 3),
  ('ST-G7', 'Slightly tense', 1, 3),
  ('ST-G7', 'Moderately stressed', 2, 3),
  ('ST-G7', 'Quite stressed', 3, 3),
  ('ST-G7', 'Extremely stressed', 4, 3)
) AS o(node_code, text, ord, issue)
JOIN assessment_nodes n ON n.code = o.node_code
WHERE NOT EXISTS (SELECT 1 FROM assessment_options x WHERE x.node_id = n.id AND x.sort_order = o.ord::smallint);

-- Bloom's follow-ups

INSERT INTO assessment_nodes (code, question_text, is_root, scale_source) VALUES
  ('FU-ST-AW-U1', 'When your workload piles up, what do you usually do first?', false, 'Team (Bloom follow-up, DRAFT)'),
  ('FU-ST-AW-A1', 'What adds the most pressure?', false, 'Team (Bloom follow-up, DRAFT)'),
  ('FU-ST-AW-A2', 'What is behind freezing or switching off?', false, 'Team (Bloom follow-up, DRAFT)'),
  ('FU-ST-AW-E1', 'How well does your usual way of handling the workload work?', false, 'Team (Bloom follow-up, DRAFT)'),
  ('FU-ST-FR-U1', 'When your family expects things from you, how do you usually respond?', false, 'Team (Bloom follow-up, DRAFT)'),
  ('FU-ST-FR-A1', 'What weighs on you most?', false, 'Team (Bloom follow-up, DRAFT)'),
  ('FU-ST-FR-A2', 'What stops you from saying how you feel?', false, 'Team (Bloom follow-up, DRAFT)'),
  ('FU-ST-FR-E1', 'How is carrying these responsibilities affecting you?', false, 'Team (Bloom follow-up, DRAFT)'),
  ('FU-ST-FN-U1', 'When money is tight, what do you usually do first?', false, 'Team (Bloom follow-up, DRAFT)'),
  ('FU-ST-FN-A1', 'What worries you most about money?', false, 'Team (Bloom follow-up, DRAFT)'),
  ('FU-ST-FN-A2', 'What is behind avoiding money matters?', false, 'Team (Bloom follow-up, DRAFT)'),
  ('FU-ST-FN-E1', 'How well does your usual approach help with the worry?', false, 'Team (Bloom follow-up, DRAFT)'),
  ('FU-ST-CR-U1', 'When you think about your future or your high standards, what do you usually do?', false, 'Team (Bloom follow-up, DRAFT)'),
  ('FU-ST-CR-A1', 'Where does the pressure mostly come from?', false, 'Team (Bloom follow-up, DRAFT)'),
  ('FU-ST-CR-A2', 'What is behind avoiding or losing motivation?', false, 'Team (Bloom follow-up, DRAFT)'),
  ('FU-ST-CR-E1', 'How helpful are your high standards for you?', false, 'Team (Bloom follow-up, DRAFT)')
ON CONFLICT (code) DO NOTHING;

INSERT INTO assessment_options (node_id, option_text, sort_order, next_node_id, issue_id, weight, sub_problem_id, distress_weight, content_tag)
SELECT n.id, o.text, o.ord::smallint, NULL, NULL, 0::smallint, NULL, 0::smallint, o.tag
FROM (VALUES
  ('FU-ST-AW-U1', 0, 'Start on the hardest task right away', NULL),
  ('FU-ST-AW-U1', 1, 'Make a list and plan', NULL),
  ('FU-ST-AW-U1', 2, 'Freeze and don''t know where to start', NULL),
  ('FU-ST-AW-U1', 3, 'Put it off and switch to something easier', NULL),
  ('FU-ST-AW-U1', 4, 'Not sure', NULL),
  ('FU-ST-AW-A1', 0, 'Too many deadlines at once', 'academic_work:too_many_deadlines'),
  ('FU-ST-AW-A1', 1, 'Standards I feel I must meet', 'academic_work:self_imposed_standards'),
  ('FU-ST-AW-A1', 2, 'Comparing myself with classmates or colleagues', 'academic_work:comparing_classmates_colleagues'),
  ('FU-ST-AW-A1', 3, 'Unclear expectations from teachers or managers', 'academic_work:unclear_expectations'),
  ('FU-ST-AW-A2', 0, 'I''m afraid of doing it wrong', NULL),
  ('FU-ST-AW-A2', 1, 'I''m exhausted and have nothing left', NULL),
  ('FU-ST-AW-A2', 2, 'I don''t know how to begin', NULL),
  ('FU-ST-AW-A2', 3, 'I''m not sure', NULL),
  ('FU-ST-AW-E1', 0, 'It helps me get things done', NULL),
  ('FU-ST-AW-E1', 1, 'It helps, but I end up exhausted', NULL),
  ('FU-ST-AW-E1', 2, 'It leaves me behind schedule', NULL),
  ('FU-ST-AW-E1', 3, 'I''m not sure', NULL),
  ('FU-ST-FR-U1', 0, 'I take it on without saying anything', NULL),
  ('FU-ST-FR-U1', 1, 'I agree, then feel overwhelmed', NULL),
  ('FU-ST-FR-U1', 2, 'I push back or refuse', NULL),
  ('FU-ST-FR-U1', 3, 'I explain how I feel', NULL),
  ('FU-ST-FR-U1', 4, 'Not sure', NULL),
  ('FU-ST-FR-A1', 0, 'Financial or household duties', 'family_responsibilities:household_financial_duties'),
  ('FU-ST-FR-A1', 1, 'Looking after younger or older family members', 'family_responsibilities:caring_for_family_members'),
  ('FU-ST-FR-A1', 2, 'Expectations about my studies or career', 'family_responsibilities:study_career_expectations'),
  ('FU-ST-FR-A1', 3, 'Being compared with other family members', 'family_responsibilities:compared_with_family'),
  ('FU-ST-FR-A2', 0, 'I don''t want to disappoint my family', NULL),
  ('FU-ST-FR-A2', 1, 'I feel it''s my duty', NULL),
  ('FU-ST-FR-A2', 2, 'I''m worried about arguments', NULL),
  ('FU-ST-FR-A2', 3, 'I''m not sure how to explain it', NULL),
  ('FU-ST-FR-E1', 0, 'I manage well', NULL),
  ('FU-ST-FR-E1', 1, 'I manage, but I''m tired', NULL),
  ('FU-ST-FR-E1', 2, 'It is affecting my health or studies', NULL),
  ('FU-ST-FR-E1', 3, 'I''m not sure', NULL),
  ('FU-ST-FN-U1', 0, 'Worry constantly', NULL),
  ('FU-ST-FN-U1', 1, 'Look for ways to save or earn', NULL),
  ('FU-ST-FN-U1', 2, 'Avoid looking at the numbers', NULL),
  ('FU-ST-FN-U1', 3, 'Ask someone for help', NULL),
  ('FU-ST-FN-U1', 4, 'Not sure', NULL),
  ('FU-ST-FN-A1', 0, 'Not having enough for basic needs', 'financial:basic_needs_not_met'),
  ('FU-ST-FN-A1', 1, 'Debts or bills I can''t pay', 'financial:debts_and_bills'),
  ('FU-ST-FN-A1', 2, 'Money I need to send home or support others', 'financial:sending_money_home'),
  ('FU-ST-FN-A1', 3, 'Not being able to afford my studies', 'financial:cannot_afford_studies'),
  ('FU-ST-FN-A2', 0, 'It makes me feel ashamed', NULL),
  ('FU-ST-FN-A2', 1, 'I''m scared of what I''ll find', NULL),
  ('FU-ST-FN-A2', 2, 'I don''t know where to start', NULL),
  ('FU-ST-FN-A2', 3, 'I''m not sure', NULL),
  ('FU-ST-FN-E1', 0, 'It helps me feel more in control', NULL),
  ('FU-ST-FN-E1', 1, 'It helps a little', NULL),
  ('FU-ST-FN-E1', 2, 'It doesn''t help; the worry stays', NULL),
  ('FU-ST-FN-E1', 3, 'I''m not sure', NULL),
  ('FU-ST-CR-U1', 0, 'Set even higher goals', NULL),
  ('FU-ST-CR-U1', 1, 'Feel I''ll never be good enough', NULL),
  ('FU-ST-CR-U1', 2, 'Plan step by step', NULL),
  ('FU-ST-CR-U1', 3, 'Push the thoughts away', NULL),
  ('FU-ST-CR-U1', 4, 'Not sure', NULL),
  ('FU-ST-CR-A1', 0, 'Myself', 'future_career:self_pressure'),
  ('FU-ST-CR-A1', 1, 'My family''s expectations', 'future_career:family_expectations'),
  ('FU-ST-CR-A1', 2, 'What others around me achieve', 'future_career:others_achievements'),
  ('FU-ST-CR-A1', 3, 'Uncertainty about the job market', 'future_career:job_market_uncertainty'),
  ('FU-ST-CR-A2', 0, 'I feel overwhelmed by the size of my goals', NULL),
  ('FU-ST-CR-A2', 1, 'I''m afraid of failing', NULL),
  ('FU-ST-CR-A2', 2, 'I''ve lost interest in what I''m working towards', NULL),
  ('FU-ST-CR-A2', 3, 'I''m not sure', NULL),
  ('FU-ST-CR-E1', 0, 'They motivate me well', NULL),
  ('FU-ST-CR-E1', 1, 'They motivate me, but also drain me', NULL),
  ('FU-ST-CR-E1', 2, 'They mostly make me feel stuck', NULL),
  ('FU-ST-CR-E1', 3, 'I''m not sure', NULL)
) AS o(node_code, ord, text, tag)
JOIN assessment_nodes n ON n.code = o.node_code
WHERE NOT EXISTS (SELECT 1 FROM assessment_options x WHERE x.node_id = n.id AND x.sort_order = o.ord::smallint);
