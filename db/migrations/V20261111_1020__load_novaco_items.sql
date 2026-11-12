-- Owner: B2 (content). Reviewed by B1.
-- Novaco Anger Scale and Provocation Inventory (WPS), 25 items, 0-4 scale. Issue 1 = Anger.
-- Permission: confirmed by the team. Record the reference and date in D16 (docs/DECISIONS.md).
-- Items are unapproved until the approval column exists and the scholar signs off.
DROP TABLE IF EXISTS draft_items;
CREATE TEMP TABLE draft_items (seq int, code text, qtext text);

INSERT INTO draft_items VALUES
  (1,  'NAS_01', 'You unpack an appliance you have just bought, plug it in, and discover that it doesn''t work.'),
  (2,  'NAS_02', 'Being overcharged by a repairman who has you over a barrel.'),
  (3,  'NAS_03', 'Being singled out for correction, when the actions of others go unnoticed.'),
  (4,  'NAS_04', 'Getting your car stuck in the mud or snow.'),
  (5,  'NAS_05', 'You are talking to someone and they don''t answer you.'),
  (6,  'NAS_06', 'Someone pretends to be something they are not.'),
  (7,  'NAS_07', 'While you are struggling to carry four cups of coffee to your table at a cafeteria, someone bumps into you, spilling the coffee.'),
  (8,  'NAS_08', 'You have hung up your clothes, but someone knocks them to the floor and fails to pick them up.'),
  (9,  'NAS_09', 'You are hounded by a salesperson from the moment that you walk into a store.'),
  (10, 'NAS_10', 'You have made arrangements to go somewhere with a person who backs off at the last minute and leaves you hanging.'),
  (11, 'NAS_11', 'Being joked about or teased.'),
  (12, 'NAS_12', 'Your car is stalled at a traffic light, and the guy behind you keeps blowing his horn.'),
  (13, 'NAS_13', 'You accidentally make the wrong kind of turn in a parking lot. As you get out of your car someone yells at you, ''Where did you learn to drive?''' ),
  (14, 'NAS_14', 'Someone makes a mistake and blames it on you.'),
  (15, 'NAS_15', 'You are trying to concentrate, but a person near you is tapping their foot.'),
  (16, 'NAS_16', 'You lend someone an important book or tool and they fail to return it.'),
  (17, 'NAS_17', 'You have had a busy day, and the person you live with starts to complain about how you forgot to do something that you forgot to do.'),
  (18, 'NAS_18', 'You are trying to discuss something important with your mate or partner who isn''t giving you a chance to express your feelings.'),
  (19, 'NAS_19', 'You are in a discussion with someone who persists in arguing about a topic they know very little about.'),
  (20, 'NAS_20', 'Someone sticks his or her nose into an argument between you and someone else.'),
  (21, 'NAS_21', 'You need to get somewhere quickly, but the car in front of you is going 25 mph in a 40 mph zone, and you can''t pass.'),
  (22, 'NAS_22', 'Stepping on a gob of chewing gum.'),
  (23, 'NAS_23', 'Being mocked by a small group of people as you pass them.'),
  (24, 'NAS_24', 'In a hurry to get somewhere, you tear a good pair of slacks on a sharp object.'),
  (25, 'NAS_25', 'You use your last quarter to make a phone call, but you are disconnected before you finish dialing and the quarter is lost.');

INSERT INTO assessment_nodes (code, question_text, is_root, scale_source)
SELECT code, qtext, false, 'Novaco NAS-PI (WPS)'
FROM draft_items
ON CONFLICT (code) DO NOTHING;

INSERT INTO assessment_options
    (node_id, option_text, sort_order, next_node_id, issue_id, weight, sub_problem_id, distress_weight)
SELECT
    n.id,
    (ARRAY['Very little or no annoyance', 'A little irritated', 'Moderately upset',
           'Quite angry', 'Very angry'])[g.v + 1],
    g.v,
    nx.id,
    1,          -- issue 1 = Anger
    g.v,
    NULL,       -- sub-problems pending T007
    0
FROM draft_items d
JOIN assessment_nodes n ON n.code = d.code
LEFT JOIN draft_items nd ON nd.seq = d.seq + 1
LEFT JOIN assessment_nodes nx ON nx.code = nd.code
CROSS JOIN generate_series(0, 4) AS g(v)
WHERE NOT EXISTS (SELECT 1 FROM assessment_options o WHERE o.node_id = n.id);
DROP TABLE IF EXISTS draft_items;