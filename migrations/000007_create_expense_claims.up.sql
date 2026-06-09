CREATE TYPE claim_status AS ENUM ('pending', 'approved', 'rejected');

CREATE TABLE expense_claims (
    id BIGSERIAL PRIMARY KEY,
    public_id UUID DEFAULT gen_random_uuid() NOT NULL UNIQUE,
    project_id BIGINT NOT NULL REFERENCES projects(id) ON DELETE CASCADE,
    employee_id BIGINT NOT NULL REFERENCES users(id) ON DELETE RESTRICT,
    receipt_url TEXT NOT NULL,
    status claim_status DEFAULT 'pending' NOT NULL,
    reviewed_at TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,

    CONSTRAINT unique_project_employee_claim UNIQUE (project_id, employee_id)
);

CREATE INDEX idx_expense_claims_status ON expense_claims(status);
