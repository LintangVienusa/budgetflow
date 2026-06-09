CREATE TABLE employees (
    user_id BIGINT PRIMARY KEY REFERENCES users(id) ON DELETE CASCADE,
    reimburse_available BIGINT NOT NULL DEFAULT 0,
    reimburse_locked BIGINT NOT NULL DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,

    CONSTRAINT check_reimburse_available_non_negative CHECK (reimburse_available >= 0),
    CONSTRAINT check_reimburse_locked_non_negative CHECK (reimburse_locked >= 0)
);