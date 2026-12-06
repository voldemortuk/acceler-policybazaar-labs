-- schema_v1.sql
-- Current production schema for a small insurance policy service.
-- Dialect: PostgreSQL 14+. All data is synthetic.

CREATE TABLE customers (
    id              bigserial PRIMARY KEY,
    full_name       text        NOT NULL,
    email           text        NOT NULL,
    phone           varchar(15),
    legacy_crm_id   varchar(32),
    created_at      timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE policies (
    id              bigserial PRIMARY KEY,
    customer_id     bigint      NOT NULL REFERENCES customers (id),
    policy_number   varchar(20) NOT NULL UNIQUE,
    product_type    varchar(20) NOT NULL,
    premium         numeric(12, 2) NOT NULL,
    status          varchar(12) NOT NULL DEFAULT 'active',
    start_date      date        NOT NULL,
    end_date        date        NOT NULL,
    created_at      timestamptz NOT NULL DEFAULT now()
);

CREATE INDEX idx_policies_customer_id ON policies (customer_id);

CREATE TABLE claims (
    id              bigserial PRIMARY KEY,
    policy_id       bigint      NOT NULL REFERENCES policies (id),
    claim_number    varchar(20) NOT NULL UNIQUE,
    description     varchar(2000),
    amount_claimed  numeric(12, 2) NOT NULL,
    status          varchar(12) NOT NULL DEFAULT 'open',
    filed_at        timestamptz NOT NULL DEFAULT now()
);

-- Largest table in production (tens of millions of rows).
CREATE TABLE payments (
    id              bigserial PRIMARY KEY,
    policy_id       bigint      NOT NULL REFERENCES policies (id),
    amount          numeric(12, 2) NOT NULL,
    method          varchar(16) NOT NULL,
    paid_at         timestamptz NOT NULL DEFAULT now()
);

CREATE TABLE quote_cache (
    id              bigserial PRIMARY KEY,
    customer_id     bigint      REFERENCES customers (id),
    product_type    varchar(20) NOT NULL,
    quoted_premium  numeric(12, 2) NOT NULL,
    expires_at      timestamptz NOT NULL
);
