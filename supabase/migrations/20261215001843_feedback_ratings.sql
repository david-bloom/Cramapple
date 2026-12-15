-- "Helpful?" ratings on the /question feedback card (one per graded attempt).
-- Written only by the feedback-rating Edge Function with the service role,
-- after it checks that the attempt is the caller's own graded attempt and, for
-- a coaching rating, that the rated text is that attempt's delivered coaching.
-- Students never read or write this table directly.
create table app.feedback_ratings (
  id uuid primary key default gen_random_uuid(),
  attempt_id uuid not null references app.attempts(id) on delete cascade,
  user_id uuid not null references auth.users(id) on delete cascade,
  value smallint not null check (value between 1 and 5),
  source text not null check (source in ('coaching', 'composed')),
  coaching_delivery_id uuid references app.coaching_deliveries(id) on delete cascade,
  prompt_version text,
  created_at timestamptz not null default now(),
  constraint feedback_rating_one_per_attempt unique (attempt_id),
  constraint feedback_rating_source_payload check (
    (source = 'coaching' and coaching_delivery_id is not null and prompt_version is not null)
    or (source = 'composed' and coaching_delivery_id is null and prompt_version is null)
  )
);

create index feedback_ratings_coaching_delivery_idx
  on app.feedback_ratings (coaching_delivery_id)
  where coaching_delivery_id is not null;
create index feedback_ratings_user_idx on app.feedback_ratings (user_id);

alter table app.feedback_ratings enable row level security;
revoke all on app.feedback_ratings from public, anon, authenticated;
grant select, insert on app.feedback_ratings to service_role;
