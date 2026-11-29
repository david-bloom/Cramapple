-- DECISION-0138 / APPROVAL-0289, parent purchase design section 6 item 3.
-- Does the student with this email already hold paid or beta access to any of
-- these subjects? Used before a parent is quoted or charged. Service role only.
create or replace function app.trial_email_has_paid_access(p_email text, p_subject_keys text[])
returns boolean
language sql stable security definer set search_path = ''
as $$
  select exists (
    select 1
    from auth.users u
    join app.subject_entitlements e on e.user_id = u.id
    join app.subjects s on s.id = e.subject_id
    where lower(btrim(u.email)) = lower(btrim(p_email))
      and (e.all_subjects or s.subject_key = any (p_subject_keys))
      and e.access_tier in ('paid', 'beta')
      and e.status = 'active'
      and e.starts_at <= now()
      and (e.ends_at is null or e.ends_at > now())
  );
$$;

revoke all on function app.trial_email_has_paid_access(text, text[]) from public, anon, authenticated;
grant execute on function app.trial_email_has_paid_access(text, text[]) to service_role;
