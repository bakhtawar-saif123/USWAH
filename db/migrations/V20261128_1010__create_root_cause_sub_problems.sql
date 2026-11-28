-- Owner: B1 (reviewed by B2). Part of T007.
-- The 16 root-cause sub-topics (4 per trait), as in Uswah_Final_Assessment_Questionnaire.pdf.
INSERT INTO sub_problems (issue_id, dimension, code, label) VALUES
    (1, 'root_cause', 'peer_pressure', 'Peer pressure & taunts'),
    (1, 'root_cause', 'family_conflicts', 'Family conflicts'),
    (1, 'root_cause', 'disrespect_unfair', 'Disrespect & unfair treatment'),
    (1, 'root_cause', 'failure_control', 'Failure & lack of control'),
    (2, 'root_cause', 'instant_results', 'Seeking instant results'),
    (2, 'root_cause', 'impulsive_reactions', 'Impulsive decisions & reactions'),
    (2, 'root_cause', 'waiting_delays', 'Difficulty waiting & delays'),
    (2, 'root_cause', 'consistency_goals', 'Lack of consistency in long-term goals'),
    (3, 'root_cause', 'academic_work', 'Academic & work pressure'),
    (3, 'root_cause', 'family_responsibilities', 'Family responsibilities & expectations'),
    (3, 'root_cause', 'financial', 'Financial concerns'),
    (3, 'root_cause', 'future_career', 'Future/career pressure & high standards'),
    (4, 'root_cause', 'future_uncertainty', 'Future uncertainty & important decisions'),
    (4, 'root_cause', 'career_studies', 'Career/job & studies/exams'),
    (4, 'root_cause', 'family_relationships', 'Family & relationships'),
    (4, 'root_cause', 'fear_judgement', 'Fear of failure/judgement & overthinking')
ON CONFLICT (issue_id, dimension, code) DO NOTHING;
