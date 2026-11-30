-- Rollback for 20261130172859_parent_orders_and_acceptances.sql (Development only).
-- Refuses if any trial order is parent-initiated or lacks a student
-- acknowledgment, since NOT NULL could not be restored.
begin;

do $$
begin
  if exists (select 1 from app.trial_orders where initiated_by = 'parent' or student_ack_version is null) then
    raise exception 'parent-initiated trial orders exist; settle or delete them first';
  end if;
end $$;

alter table app.trial_orders
  drop constraint trial_orders_parent_initiated_is_parent_share,
  drop constraint trial_orders_student_ack_unless_parent,
  drop column parent_order_id,
  drop column initiated_by;

alter table app.trial_orders
  alter column student_ack_version set not null,
  alter column student_ack_at set not null,
  alter column student_ack_source set not null;

drop table app.legal_acceptances;
drop function app.legal_acceptances_append_only();
drop table app.parent_orders;

commit;
