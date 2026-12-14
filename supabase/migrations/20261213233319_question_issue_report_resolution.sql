-- A student's question report suppresses post-grade coaching on that item
-- version until staff resolve it. Before this column there was no way to clear
-- a report, so even a spurious one blocked coaching on the version for good.
-- Additive and nullable: report-question inserts with an explicit column list.
alter table app.question_issue_reports
  add column resolved_at timestamptz,
  add column resolution_note text;

comment on column app.question_issue_reports.resolved_at is
  'Set by staff when the report is handled (fixed, or judged not an error). Null = open; an open report suppresses coaching on its content_item_version_id.';

create index question_issue_reports_open_version_idx
  on app.question_issue_reports (content_item_version_id)
  where resolved_at is null;
