CREATE TYPE topup_status AS ENUM ('pending', 'approved', 'rejected');

CREATE TABLE budget_topups (
    id BIGINT PRIMARY KEY,
    manager_id BIGINT REFERENCES users(id) ON DELETE SET NULL,
    amount BIGINT NOT NULL CHECK (amount > 0),
    status topup_status DEFAULT 'pending' NOT NULL,
    reviewed_at TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE INDEX idx_budget_topups_manager_id ON budget_topups(manager_id);
CREATE INDEX idx_budget_topups_status ON budget_topups(status);