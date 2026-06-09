CREATE TABLE managers (
    user_id BIGINT PRIMARY KEY REFERENCES users(id) ON DELETE CASCADE,
    budget_available BIGINT NOT NULL DEFAULT 0,
    budget_locked BIGINT NOT NULL DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,

    CONSTRAINT check_budget_available_non_negative CHECK (budget_available >= 0),
    CONSTRAINT check_budget_locked_non_negative CHECK (budget_locked >= 0)
);