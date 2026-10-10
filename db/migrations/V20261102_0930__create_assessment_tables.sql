-- Owner: B1 (reviewed by B2)
-- Wave 1 / file 4: the dynamic branching assessment.
-- Questions are NODES. Each answer is an OPTION that points to the next node
-- (self-referencing tree). next_node_id = NULL means "assessment ends here".
-- Nothing about the question order is hard-coded in Java or Flutter.

CREATE TABLE assessment_nodes (
    id             uuid         PRIMARY KEY DEFAULT gen_random_uuid(),
    code           varchar(40)  NOT NULL UNIQUE,       -- readable key for seed scripts, e.g. ROOT, ANG_Q1
    question_text  text         NOT NULL,
    is_root        boolean      NOT NULL DEFAULT false,
    scale_source   varchar(60),                        -- validated scale the item was adapted from (for the report)
    created_at     timestamptz  NOT NULL DEFAULT now(),
    updated_at     timestamptz  NOT NULL DEFAULT now()
);

-- At most one root node.
CREATE UNIQUE INDEX assessment_nodes_one_root_uq ON assessment_nodes (is_root) WHERE is_root;

CREATE TRIGGER assessment_nodes_set_updated_at
    BEFORE UPDATE ON assessment_nodes
    FOR EACH ROW EXECUTE FUNCTION set_updated_at();

CREATE TABLE assessment_options (
    id               uuid        PRIMARY KEY DEFAULT gen_random_uuid(),
    node_id          uuid        NOT NULL REFERENCES assessment_nodes (id) ON DELETE CASCADE,
    option_text      text        NOT NULL,
    sort_order       smallint    NOT NULL DEFAULT 0,
    next_node_id     uuid        REFERENCES assessment_nodes (id),   -- NULL = end of assessment
    issue_id         smallint    REFERENCES issues (id),             -- which issue this answer points toward
    weight           smallint    NOT NULL DEFAULT 0,                 -- score added to that issue
    sub_problem_id   integer     REFERENCES sub_problems (id),       -- sub-problem tag this answer reveals
    distress_weight  smallint    NOT NULL DEFAULT 0,                 -- added to the user's risk score
    CONSTRAINT assessment_options_no_self_loop CHECK (next_node_id IS NULL OR next_node_id <> node_id),
    CONSTRAINT assessment_options_weight_chk   CHECK (weight >= 0 AND distress_weight >= 0),
    CONSTRAINT assessment_options_weight_issue_chk CHECK (weight = 0 OR issue_id IS NOT NULL),
    -- Needed so a response can prove the option belongs to the node that was asked.
    CONSTRAINT assessment_options_id_node_uq UNIQUE (id, node_id)
);

CREATE INDEX assessment_options_node_idx ON assessment_options (node_id, sort_order);
CREATE INDEX assessment_options_next_idx ON assessment_options (next_node_id);

CREATE TABLE assessments (
    id                uuid        PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id           uuid        NOT NULL REFERENCES users (id) ON DELETE CASCADE,
    kind              varchar(10) NOT NULL DEFAULT 'initial',
    status            varchar(12) NOT NULL DEFAULT 'in_progress',
    current_node_id   uuid        REFERENCES assessment_nodes (id),  -- lets the user resume after closing the app
    primary_issue_id  smallint    REFERENCES issues (id),
    risk_score        integer     NOT NULL DEFAULT 0,
    risk_flag         boolean     NOT NULL DEFAULT false,            -- true => show the support flow
    started_at        timestamptz NOT NULL DEFAULT now(),
    completed_at      timestamptz,
    created_at        timestamptz NOT NULL DEFAULT now(),
    updated_at        timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT assessments_kind_chk   CHECK (kind IN ('initial', 'reassess')),
    CONSTRAINT assessments_status_chk CHECK (status IN ('in_progress', 'completed')),
    CONSTRAINT assessments_completed_chk
        CHECK (status <> 'completed' OR (primary_issue_id IS NOT NULL AND completed_at IS NOT NULL))
);

CREATE INDEX assessments_user_idx ON assessments (user_id, started_at DESC);
-- A user can have only one unfinished assessment at a time.
CREATE UNIQUE INDEX assessments_one_open_per_user_uq ON assessments (user_id) WHERE status = 'in_progress';

CREATE TRIGGER assessments_set_updated_at
    BEFORE UPDATE ON assessments
    FOR EACH ROW EXECUTE FUNCTION set_updated_at();

CREATE TABLE assessment_responses (
    id             uuid        PRIMARY KEY DEFAULT gen_random_uuid(),
    assessment_id  uuid        NOT NULL REFERENCES assessments (id) ON DELETE CASCADE,
    node_id        uuid        NOT NULL REFERENCES assessment_nodes (id),
    option_id      uuid        NOT NULL,
    answered_at    timestamptz NOT NULL DEFAULT now(),
    -- The chosen option must belong to the question that was asked.
    CONSTRAINT assessment_responses_option_fk
        FOREIGN KEY (option_id, node_id) REFERENCES assessment_options (id, node_id),
    -- One answer per question; going back and re-answering is an UPDATE (upsert).
    CONSTRAINT assessment_responses_one_per_node_uq UNIQUE (assessment_id, node_id)
);

-- Final score per issue. This is the "before" snapshot used by the before/after chart.
CREATE TABLE assessment_scores (
    assessment_id  uuid     NOT NULL REFERENCES assessments (id) ON DELETE CASCADE,
    issue_id       smallint NOT NULL REFERENCES issues (id),
    score          integer  NOT NULL,
    PRIMARY KEY (assessment_id, issue_id)
);

-- Sub-problem tags found by this assessment (drives retrieval later).
CREATE TABLE assessment_sub_problems (
    assessment_id   uuid    NOT NULL REFERENCES assessments (id) ON DELETE CASCADE,
    sub_problem_id  integer NOT NULL REFERENCES sub_problems (id),
    PRIMARY KEY (assessment_id, sub_problem_id)
);
