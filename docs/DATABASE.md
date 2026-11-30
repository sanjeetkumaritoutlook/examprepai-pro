# Database

See supabase/schema.sql. attempts uses user_id and id composite primary key, JSON payload and owner-only RLS. ai_quota stores per-user daily counters; security definer RPC atomically increments to 10. Guest history uses localStorage.
