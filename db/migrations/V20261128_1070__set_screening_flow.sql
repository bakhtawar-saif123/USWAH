-- Owner: B1. Fixed part of the order: SAF-1 > SAF-2 > the 12 screening scenarios, traits mixed.
-- Root-cause and tie-break nodes keep next_node_id = NULL on purpose: the app (the AI picks only an ID from
-- the approved bank) chooses what comes next. NULL there does not mean "end".
UPDATE assessment_options o
   SET next_node_id = (SELECT id FROM assessment_nodes WHERE code = v.next_code)
  FROM assessment_nodes n, (VALUES
  ('SAF-1', 'SAF-2'),
  ('SAF-2', 'AN-G1'),
  ('AN-G1', 'IM-G1'),
  ('IM-G1', 'ST-G1'),
  ('ST-G1', 'AX-G1'),
  ('AX-G1', 'AN-G2'),
  ('AN-G2', 'IM-G2'),
  ('IM-G2', 'ST-G2'),
  ('ST-G2', 'AX-G2'),
  ('AX-G2', 'AN-G3'),
  ('AN-G3', 'IM-G3'),
  ('IM-G3', 'ST-G3'),
  ('ST-G3', 'AX-G3')
) AS v(code, next_code)
 WHERE o.node_id = n.id AND n.code = v.code;
