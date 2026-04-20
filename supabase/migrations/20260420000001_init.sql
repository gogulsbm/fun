-- Create fun_facts table and insert sample data for ReinventionX event
CREATE TABLE IF NOT EXISTS fun_facts (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    fact TEXT NOT NULL,
    category TEXT NOT NULL DEFAULT 'general',
    created_at TIMESTAMPTZ DEFAULT NOW()
);

INSERT INTO fun_facts (fact, category) VALUES
    ('Supabase was founded in 2020 and reached 1 million databases in just 2 years', 'supabase'),
    ('PostgreSQL has been in active development for over 35 years', 'postgres'),
    ('Supabase is 100% open source and built on top of PostgreSQL', 'supabase'),
    ('Edge Functions in Supabase run on Deno, a secure runtime for JavaScript', 'supabase'),
    ('pgvector extension enables AI/ML vector similarity search directly in Postgres', 'postgres'),
    ('Supabase Realtime uses Postgres logical replication for live data sync', 'supabase'),
    ('The name Supabase is a portmanteau of Super and Base', 'supabase'),
    ('ReinventionX 2026 is where this data was first inserted!', 'event');

SELECT 'Data inserted successfully!' AS status, COUNT(*) AS rows_inserted FROM fun_facts;
