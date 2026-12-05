-- Owner: B2. DRAFT. Links content items to problem tags, and records what each user has already seen.
-- Problem tags are scoped to one sub-topic: the tag must start with that sub-topic's code (checked below).
-- Content is shown per sub-topic; the problem tag only ranks items within it.
-- Depends on: V20261102_0940 (content_items, content_item_sub_problems), V20261128_1010 (sub_problems codes).

-- Problem tags for approved content items (many items can share one tag).
CREATE TABLE content_problem_tags (
    content_item_id  uuid         NOT NULL REFERENCES content_items (id) ON DELETE CASCADE,
    sub_problem_id   integer      NOT NULL REFERENCES sub_problems (id),
    problem_tag      varchar(80)  NOT NULL,            -- format: <sub_problem code>:<problem>, e.g. family_conflicts:sibling_comparison
    PRIMARY KEY (content_item_id, problem_tag),
    CONSTRAINT content_problem_tags_format_chk CHECK (position(':' IN problem_tag) > 0)
);
CREATE INDEX content_problem_tags_lookup_idx ON content_problem_tags (sub_problem_id, problem_tag);

-- The tag must belong to the sub-topic it is stored under.
CREATE OR REPLACE FUNCTION content_problem_tags_guard() RETURNS trigger AS $$
BEGIN
    IF split_part(NEW.problem_tag, ':', 1) <> (SELECT code FROM sub_problems WHERE id = NEW.sub_problem_id) THEN
        RAISE EXCEPTION 'problem_tag % does not belong to sub_problem %', NEW.problem_tag, NEW.sub_problem_id;
    END IF;
    RETURN NEW;
END;
$$ LANGUAGE plpgsql;

CREATE TRIGGER content_problem_tags_guard_trg
    BEFORE INSERT OR UPDATE ON content_problem_tags
    FOR EACH ROW EXECUTE FUNCTION content_problem_tags_guard();

-- Items each user has already been shown, per sub-topic. Used to avoid repeating the same material.
CREATE TABLE user_seen_content (
    user_id          uuid         NOT NULL REFERENCES users (id) ON DELETE CASCADE,
    sub_problem_id   integer      NOT NULL REFERENCES sub_problems (id),
    content_item_id  uuid         NOT NULL REFERENCES content_items (id) ON DELETE CASCADE,
    seen_at          timestamptz  NOT NULL DEFAULT now(),
    PRIMARY KEY (user_id, content_item_id)
);
CREATE INDEX user_seen_content_user_sp_idx ON user_seen_content (user_id, sub_problem_id);
