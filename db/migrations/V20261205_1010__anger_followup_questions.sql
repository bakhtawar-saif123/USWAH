-- Owner: B2. DRAFT content for Anger. NOT clinically approved.
-- Also adds the shared content_tag column. Runs first of the trait files, so the column exists before any follow-up option is inserted.
-- Adds screening items AN-G4 to G7 (7 per trait in total) and the Bloom follow-ups for Anger.
-- Follow-up options are unscored (weight 0, no issue, no sub-topic). Only A1 options carry a content_tag.
-- Chain is relinked in V20261205_1050.

-- Shared column for the Bloom follow-ups (used by all four trait files below).
-- Tag format: <sub_problem code>:<problem>, e.g. family_conflicts:sibling_comparison
ALTER TABLE assessment_options ADD COLUMN IF NOT EXISTS content_tag varchar(80);

-- Screening scenarios
INSERT INTO assessment_nodes (code, question_text, is_root, scale_source) VALUES
  ('AN-G4', 'You have been tired all day, and then someone makes a careless comment about something you care about. How angry would you feel?', false, 'Team-written (DRAFT)'),
  ('AN-G5', 'Something you rely on every day stops working because someone else was careless with it. How angry would you feel?', false, 'Team-written (DRAFT)'),
  ('AN-G6', 'Someone made a mistake that affected you, and when you mention it they laugh it off. How angry would you feel?', false, 'Team-written (DRAFT)'),
  ('AN-G7', 'Someone takes credit for work you did, in front of other people. How angry would you feel?', false, 'Team-written (DRAFT)')
ON CONFLICT (code) DO NOTHING;

INSERT INTO assessment_options (node_id, option_text, sort_order, next_node_id, issue_id, weight, sub_problem_id, distress_weight)
SELECT n.id, o.text, o.ord::smallint, NULL, o.issue::smallint, o.ord::smallint, NULL, 0::smallint
FROM (VALUES
  ('AN-G4', 'Not bothered at all', 0, 1),
  ('AN-G4', 'Slightly annoyed', 1, 1),
  ('AN-G4', 'Moderately angry', 2, 1),
  ('AN-G4', 'Quite angry', 3, 1),
  ('AN-G4', 'Extremely angry', 4, 1),
  ('AN-G5', 'Not bothered at all', 0, 1),
  ('AN-G5', 'Slightly annoyed', 1, 1),
  ('AN-G5', 'Moderately angry', 2, 1),
  ('AN-G5', 'Quite angry', 3, 1),
  ('AN-G5', 'Extremely angry', 4, 1),
  ('AN-G6', 'Not bothered at all', 0, 1),
  ('AN-G6', 'Slightly annoyed', 1, 1),
  ('AN-G6', 'Moderately angry', 2, 1),
  ('AN-G6', 'Quite angry', 3, 1),
  ('AN-G6', 'Extremely angry', 4, 1),
  ('AN-G7', 'Not bothered at all', 0, 1),
  ('AN-G7', 'Slightly annoyed', 1, 1),
  ('AN-G7', 'Moderately angry', 2, 1),
  ('AN-G7', 'Quite angry', 3, 1),
  ('AN-G7', 'Extremely angry', 4, 1)
) AS o(node_code, text, ord, issue)
JOIN assessment_nodes n ON n.code = o.node_code
WHERE NOT EXISTS (SELECT 1 FROM assessment_options x WHERE x.node_id = n.id AND x.sort_order = o.ord::smallint);

-- Bloom's follow-ups

INSERT INTO assessment_nodes (code, question_text, is_root, scale_source) VALUES
  ('FU-AN-FC-U1', 'When a family member makes you angry, what do you notice first?', false, 'Team (Bloom follow-up, DRAFT)'),
  ('FU-AN-FC-A1', 'What usually starts it with family?', false, 'Team (Bloom follow-up, DRAFT)'),
  ('FU-AN-FC-A2', 'What stops you from speaking up with family?', false, 'Team (Bloom follow-up, DRAFT)'),
  ('FU-AN-FC-E1', 'Looking back, how well does your usual way of handling it work?', false, 'Team (Bloom follow-up, DRAFT)'),
  ('FU-AN-PP-U1', 'When friends tease or push you, what do you usually do first?', false, 'Team (Bloom follow-up, DRAFT)'),
  ('FU-AN-PP-A1', 'What usually sets it off with friends?', false, 'Team (Bloom follow-up, DRAFT)'),
  ('FU-AN-PP-A2', 'When you hold it in, what is going on inside?', false, 'Team (Bloom follow-up, DRAFT)'),
  ('FU-AN-PP-E1', 'Looking back, how do you feel about how you handled it?', false, 'Team (Bloom follow-up, DRAFT)'),
  ('FU-AN-DU-U1', 'When someone treats you unfairly or disrespectfully, what do you usually do first?', false, 'Team (Bloom follow-up, DRAFT)'),
  ('FU-AN-DU-A1', 'Which kind of treatment bothers you most?', false, 'Team (Bloom follow-up, DRAFT)'),
  ('FU-AN-DU-A2', 'What keeps you silent when it happens?', false, 'Team (Bloom follow-up, DRAFT)'),
  ('FU-AN-DU-E1', 'How did your usual response work out last time?', false, 'Team (Bloom follow-up, DRAFT)'),
  ('FU-AN-FL-U1', 'When things go wrong or are out of your control, what do you usually do first?', false, 'Team (Bloom follow-up, DRAFT)'),
  ('FU-AN-FL-A1', 'What tends to set it off?', false, 'Team (Bloom follow-up, DRAFT)'),
  ('FU-AN-FL-A2', 'When you turn it inward, what do you tell yourself?', false, 'Team (Bloom follow-up, DRAFT)'),
  ('FU-AN-FL-E1', 'How well does your usual response help you move on?', false, 'Team (Bloom follow-up, DRAFT)')
ON CONFLICT (code) DO NOTHING;

INSERT INTO assessment_options (node_id, option_text, sort_order, next_node_id, issue_id, weight, sub_problem_id, distress_weight, content_tag)
SELECT n.id, o.text, o.ord::smallint, NULL, NULL, 0::smallint, NULL, 0::smallint, o.tag
FROM (VALUES
  ('FU-AN-FC-U1', 0, 'My body reacts (heat, tight chest, clenched hands)', NULL),
  ('FU-AN-FC-U1', 1, 'My thoughts (they''re being unfair, they never listen)', NULL),
  ('FU-AN-FC-U1', 2, 'I want to walk away or shut the door', NULL),
  ('FU-AN-FC-U1', 3, 'I raise my voice or say something sharp', NULL),
  ('FU-AN-FC-U1', 4, 'Not sure', NULL),
  ('FU-AN-FC-A1', 0, 'Being compared with a sibling or relative', 'family_conflicts:sibling_comparison'),
  ('FU-AN-FC-A1', 1, 'Being interrupted or not being heard', 'family_conflicts:not_being_heard'),
  ('FU-AN-FC-A1', 2, 'Being blamed for something I didn''t do', 'family_conflicts:unfair_blame'),
  ('FU-AN-FC-A1', 3, 'A relative''s tone or the way they speak to me', 'family_conflicts:harsh_tone'),
  ('FU-AN-FC-A2', 0, 'I''m afraid it will make things worse', NULL),
  ('FU-AN-FC-A2', 1, 'I feel I must respect them, so I stay quiet', NULL),
  ('FU-AN-FC-A2', 2, 'I don''t think they would listen', NULL),
  ('FU-AN-FC-A2', 3, 'I''m not sure what I feel yet', NULL),
  ('FU-AN-FC-E1', 0, 'It settles things quickly', NULL),
  ('FU-AN-FC-E1', 1, 'It settles things, but I feel bad later', NULL),
  ('FU-AN-FC-E1', 2, 'It makes things worse', NULL),
  ('FU-AN-FC-E1', 3, 'I''m not sure', NULL),
  ('FU-AN-PP-U1', 0, 'My face or body heats up', NULL),
  ('FU-AN-PP-U1', 1, 'I think about how it makes me look', NULL),
  ('FU-AN-PP-U1', 2, 'I go quiet and pull away from the group', NULL),
  ('FU-AN-PP-U1', 3, 'I snap back or joke harshly', NULL),
  ('FU-AN-PP-U1', 4, 'Not sure', NULL),
  ('FU-AN-PP-A1', 0, 'Being teased about my looks, family or background', 'peer_pressure:teased_about_looks_or_background'),
  ('FU-AN-PP-A1', 1, 'Being pushed to do something I don''t want to do', 'peer_pressure:pressured_to_do_something_unwanted'),
  ('FU-AN-PP-A1', 2, 'Being ignored or left out', 'peer_pressure:excluded_by_friends'),
  ('FU-AN-PP-A1', 3, 'Someone I respect joins in', 'peer_pressure:respected_person_joins_in'),
  ('FU-AN-PP-A2', 0, 'I don''t want to look weak', NULL),
  ('FU-AN-PP-A2', 1, 'I''m scared of losing the friendship', NULL),
  ('FU-AN-PP-A2', 2, 'I''m not sure how to say no politely', NULL),
  ('FU-AN-PP-A2', 3, 'I keep replaying it afterwards', NULL),
  ('FU-AN-PP-E1', 0, 'Proud that I held my ground', NULL),
  ('FU-AN-PP-E1', 1, 'Relieved it passed quickly', NULL),
  ('FU-AN-PP-E1', 2, 'Regretful, I said or did too much', NULL),
  ('FU-AN-PP-E1', 3, 'Still unsure how I should have responded', NULL),
  ('FU-AN-DU-U1', 0, 'I replay it over and over in my mind', NULL),
  ('FU-AN-DU-U1', 1, 'My anger rises quickly', NULL),
  ('FU-AN-DU-U1', 2, 'I stay silent and let it go', NULL),
  ('FU-AN-DU-U1', 3, 'I respond right away, sometimes harshly', NULL),
  ('FU-AN-DU-U1', 4, 'Not sure', NULL),
  ('FU-AN-DU-A1', 0, 'Being talked over or ignored', 'disrespect_unfair:talked_over_or_ignored'),
  ('FU-AN-DU-A1', 1, 'Being blamed for something I didn''t do', 'disrespect_unfair:blamed_unfairly'),
  ('FU-AN-DU-A1', 2, 'Being spoken to with contempt', 'disrespect_unfair:spoken_to_with_contempt'),
  ('FU-AN-DU-A1', 3, 'Rules applied to me but not to others', 'disrespect_unfair:unequal_rules'),
  ('FU-AN-DU-A2', 0, 'I think nothing will change', NULL),
  ('FU-AN-DU-A2', 1, 'I''m worried about the consequences', NULL),
  ('FU-AN-DU-A2', 2, 'I feel I should be able to handle it alone', NULL),
  ('FU-AN-DU-A2', 3, 'I don''t know what to say in the moment', NULL),
  ('FU-AN-DU-E1', 0, 'It made the situation better', NULL),
  ('FU-AN-DU-E1', 1, 'It made no difference', NULL),
  ('FU-AN-DU-E1', 2, 'It made things worse', NULL),
  ('FU-AN-DU-E1', 3, 'I''m not sure; it''s hard to tell', NULL),
  ('FU-AN-FL-U1', 0, 'I blame myself and feel I''m useless', NULL),
  ('FU-AN-FL-U1', 1, 'I blame someone or something else', NULL),
  ('FU-AN-FL-U1', 2, 'I shut down and stop trying', NULL),
  ('FU-AN-FL-U1', 3, 'I lash out, slam a door or throw something', NULL),
  ('FU-AN-FL-U1', 4, 'Not sure', NULL),
  ('FU-AN-FL-A1', 0, 'A mistake I made that others can see', 'failure_control:public_mistake'),
  ('FU-AN-FL-A1', 1, 'A plan that falls apart', 'failure_control:plan_fell_apart'),
  ('FU-AN-FL-A1', 2, 'A situation I can''t fix', 'failure_control:situation_cannot_fix'),
  ('FU-AN-FL-A1', 3, 'Hearing that I didn''t do well', 'failure_control:criticised_for_results'),
  ('FU-AN-FL-A2', 0, 'I should have known better', NULL),
  ('FU-AN-FL-A2', 1, 'I''m not good enough', NULL),
  ('FU-AN-FL-A2', 2, 'Nothing I do ever works', NULL),
  ('FU-AN-FL-A2', 3, 'I''m not sure what I''m feeling', NULL),
  ('FU-AN-FL-E1', 0, 'It helps me move on quickly', NULL),
  ('FU-AN-FL-E1', 1, 'It helps a little, but I stay stuck', NULL),
  ('FU-AN-FL-E1', 2, 'It makes me feel worse', NULL),
  ('FU-AN-FL-E1', 3, 'I''m not sure', NULL)
) AS o(node_code, ord, text, tag)
JOIN assessment_nodes n ON n.code = o.node_code
WHERE NOT EXISTS (SELECT 1 FROM assessment_options x WHERE x.node_id = n.id AND x.sort_order = o.ord::smallint);
