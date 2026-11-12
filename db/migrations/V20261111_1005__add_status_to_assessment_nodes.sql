-- Owner: B1. Draft until the scholar approves. Shown to users only when 'approved'.
ALTER TABLE assessment_nodes
    ADD COLUMN status varchar(10) NOT NULL DEFAULT 'draft',
    ADD CONSTRAINT assessment_nodes_status_chk CHECK (status IN ('draft', 'approved'));