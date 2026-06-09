CREATE TYPE payout_status AS ENUM ('pending', 'completed', 'failed');

CREATE TABLE payouts (
     id BIGSERIAL PRIMARY KEY,
     public_id UUID DEFAULT gen_random_uuid() NOT NULL UNIQUE,
     employee_id BIGINT NOT NULL REFERENCES users(id) ON DELETE RESTRICT,
     amount BIGINT NOT NULL CHECK (amount >= 0),
     fee BIGINT DEFAULT 0 NOT NULL CHECK (fee >= 0),
     net_amount BIGINT NOT NULL CHECK (net_amount >= 0),
     status payout_status DEFAULT 'pending' NOT NULL,
     reviewed_at TIMESTAMP WITH TIME ZONE,
     created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
     updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE INDEX idx_payouts_employee_id ON payouts(employee_id);
CREATE INDEX idx_payouts_status ON payouts(status);