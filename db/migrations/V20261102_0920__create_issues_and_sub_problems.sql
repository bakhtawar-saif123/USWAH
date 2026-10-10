-- Owner: B1 and B2 TOGETHER (shared lookup tables: agree changes before merging)
-- Wave 1 / file 3: the three focus issues and their sub-problem taxonomy.
-- 'issues' is reference data, so it is seeded here. The sub-problem rows are
-- content (they come from the T007 taxonomy) and are loaded by seed scripts.

CREATE TABLE issues (
    id         smallint    PRIMARY KEY,
    code       varchar(20) NOT NULL UNIQUE,            -- stable key used in code and APIs
    name       varchar(60) NOT NULL,
    is_active  boolean     NOT NULL DEFAULT true
);

INSERT INTO issues (id, code, name) VALUES
    (1, 'anger',    'Anger'),
    (2, 'patience', 'Patience (Sabr)'),
    (3, 'stress',   'Stress and anxiety');

-- One row per answerable "slot" value, for example:
--   issue = anger, dimension = trigger,    code = family,   label = 'Family conflict'
--   issue = anger, dimension = expression, code = shouting, label = 'Shouting or arguing'
CREATE TABLE sub_problems (
    id         integer     GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    issue_id   smallint    NOT NULL REFERENCES issues (id),
    dimension  varchar(30) NOT NULL,
    code       varchar(40) NOT NULL,
    label      varchar(120) NOT NULL,
    CONSTRAINT sub_problems_uq UNIQUE (issue_id, dimension, code)
);
