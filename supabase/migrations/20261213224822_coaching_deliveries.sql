-- Coaching is generated only after a final grade. The service role owns every
-- read/write; students receive only the validated text through coach-attempt.
create table app.coaching_deliveries (
  id uuid primary key default gen_random_uuid(),
  attempt_id uuid not null references app.attempts(id) on delete cascade,
  response_version_id uuid not null references app.response_versions(id) on delete cascade,
  state text not null check (state in ('pending', 'ready', 'none')),
  reason_code text,
  coaching_text text,
  subject_key text not null,
  item_type text not null check (item_type in ('mcq', 'frq')),
  model_id text,
  prompt_version text not null,
  input_tokens integer check (input_tokens is null or input_tokens >= 0),
  output_tokens integer check (output_tokens is null or output_tokens >= 0),
  latency_ms integer check (latency_ms is null or latency_ms >= 0),
  estimated_cost_usd numeric(12, 8) check (estimated_cost_usd is null or estimated_cost_usd >= 0),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  constraint coaching_delivery_one_per_response unique (attempt_id, response_version_id),
  constraint coaching_delivery_state_payload check (
    (state = 'ready' and nullif(btrim(coaching_text), '') is not null and reason_code is null)
    or (state <> 'ready' and coaching_text is null)
  )
);

create index coaching_deliveries_response_version_idx
  on app.coaching_deliveries (response_version_id);

alter table app.coaching_deliveries enable row level security;
revoke all on app.coaching_deliveries from public, anon, authenticated;
grant select, insert, update on app.coaching_deliveries to service_role;
