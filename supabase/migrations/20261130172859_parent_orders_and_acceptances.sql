-- DECISION-0140 / APPROVAL-0289 (Development only). Parent pays by default.
-- Design: docs/product/PARENT_PAYS_DEFAULT_PURCHASE_DESIGN_2026_11_30.md §4.1.
--
-- app.parent_orders: one row per parent purchase, whether the parent started
-- it (initiated_by = 'parent') or a student asked for it ('student', with a
-- short request code for cramapple.com/p/<code>). The row carries no Stripe
-- session until the parent has typed their own email and accepted; the
-- outcome (trial started, paid, refused, canceled) is read from the linked
-- trial order or checkout session, never stored twice.
--
-- app.legal_acceptances: append-only record of who accepted which document
-- version, for what (DECISION-0138 item 6). Placeholders only until David
-- approves wording.
--
-- app.trial_orders: who started the order, and the parent order it belongs
-- to. A parent-started order has no student acknowledgment at checkout (the
-- student accepts at first sign-in, DECISION-0138 superseded list).

begin;

create table app.parent_orders (
  id uuid primary key default gen_random_uuid(),
  initiated_by text not null check (initiated_by in ('parent', 'student')),
  request_code text unique check (request_code ~ '^[a-hjkmnp-z2-9]{8}$'),
  student_email text not null,
  student_email_norm text not null check (student_email_norm = lower(btrim(student_email_norm))),
  student_first_name text check (char_length(student_first_name) between 1 and 60),
  offer text not null check (offer in ('single', 'bundle_2', 'bundle_3')),
  subject_keys text[] not null check (cardinality(subject_keys) between 1 and 3),
  promo_code text check (char_length(promo_code) <= 64),
  parent_email_norm text check (parent_email_norm = lower(btrim(parent_email_norm))),
  -- Set when the parent accepts and a Stripe page is made.
  billing_mode text check (billing_mode in ('trial', 'pay_now')),
  stage text not null default 'requested'
    check (stage in ('requested', 'checkout_open', 'withdrawn')),
  trial_order_id uuid unique references app.trial_orders(id),
  checkout_session_id text unique,
  student_ack_version text,
  student_ack_at timestamptz,
  parent_acceptance_version text,
  parent_accepted_at timestamptz,
  student_notice_status text not null default 'not_due'
    check (student_notice_status in ('not_due', 'pending', 'sent', 'delayed', 'failed')),
  expires_at timestamptz not null,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),

  -- The payer is never the learner (G1).
  check (parent_email_norm is null or parent_email_norm <> student_email_norm),
  -- A student-asked order carries the student's acknowledgment and a link code.
  check (initiated_by = 'parent'
    or (request_code is not null and student_ack_version is not null and student_ack_at is not null)),
  -- A Stripe page exists only after the parent accepted.
  check (stage <> 'checkout_open'
    or (parent_email_norm is not null and billing_mode is not null
        and parent_accepted_at is not null and parent_acceptance_version is not null
        and (trial_order_id is not null or checkout_session_id is not null)))
);

create index parent_orders_student_email_idx on app.parent_orders (student_email_norm, created_at desc);

alter table app.parent_orders enable row level security;
alter table app.parent_orders force row level security;
create policy parent_orders_service_all on app.parent_orders
  for all to service_role using (true) with check (true);
revoke all on app.parent_orders from public, anon, authenticated;
grant select, insert, update on app.parent_orders to service_role;

create table app.legal_acceptances (
  id uuid primary key default gen_random_uuid(),
  actor_role text not null check (actor_role in ('parent', 'student')),
  email_hash text check (email_hash ~ '^[0-9a-f]{64}$'),
  user_id uuid references auth.users(id) on delete set null,
  document text not null check (document in ('purchase_acceptance', 'link_acknowledgment', 'invite_acceptance', 'first_sign_in')),
  version text not null check (char_length(version) between 1 and 80),
  source text not null check (source in ('parent_purchase', 'parent_link', 'student_link', 'parent_invite', 'student_first_sign_in')),
  parent_order_id uuid references app.parent_orders(id),
  accepted_at timestamptz not null default now(),
  ip inet,
  user_agent text check (char_length(user_agent) <= 500),
  check (email_hash is not null or user_id is not null)
);

create index legal_acceptances_order_idx on app.legal_acceptances (parent_order_id);
create index legal_acceptances_user_idx on app.legal_acceptances (user_id);

alter table app.legal_acceptances enable row level security;
alter table app.legal_acceptances force row level security;
create policy legal_acceptances_service_insert on app.legal_acceptances
  for insert to service_role with check (true);
create policy legal_acceptances_service_select on app.legal_acceptances
  for select to service_role using (true);
revoke all on app.legal_acceptances from public, anon, authenticated;
grant select, insert on app.legal_acceptances to service_role;

-- Append-only, even for the service role.
create function app.legal_acceptances_append_only()
returns trigger language plpgsql set search_path = '' as $$
begin
  raise exception 'legal_acceptances is append-only';
end;
$$;
create trigger legal_acceptances_no_update_delete
  before update or delete on app.legal_acceptances
  for each row execute function app.legal_acceptances_append_only();

alter table app.trial_orders
  add column initiated_by text not null default 'student'
    check (initiated_by in ('student', 'parent')),
  add column parent_order_id uuid unique references app.parent_orders(id);

alter table app.trial_orders
  alter column student_ack_version drop not null,
  alter column student_ack_at drop not null,
  alter column student_ack_source drop not null;

alter table app.trial_orders
  add constraint trial_orders_student_ack_unless_parent check (
    initiated_by = 'parent'
    or (student_ack_version is not null and student_ack_at is not null and student_ack_source is not null)
  ),
  add constraint trial_orders_parent_initiated_is_parent_share check (
    initiated_by = 'student' or (purchase_type = 'parent_share' and parent_order_id is not null)
  );

commit;
