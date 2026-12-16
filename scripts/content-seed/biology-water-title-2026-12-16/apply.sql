-- APPROVAL-0312: rename the AP Biology 1.1 water-properties Reference entry (title only)
-- Guard: content hash md5((to_jsonb(e)-'reference_entry_id'-'created_at'-'updated_at'-'published_at')::text)
-- before b9cd20b3e28f2fd8fdfeb45a38ac87d7, after cad9a3a8564529bd1e64c47dbad237c2 (equal in both projects)

-- development: reference_entry_id c6234916-45d8-46f6-ba45-71ffdb93de5c
-- production:  reference_entry_id 68a88d89-2ec1-45b8-90f6-ccd97fd0df36
do $do$
declare n int;
begin
  update app.unit_reference_entries e set title='Cohesion, adhesion and surface tension of water'
  where reference_entry_id='<id>'
    and title='Properties from hydrogen bonds between adjacent water molecules'
    and md5((to_jsonb(e)-'reference_entry_id'-'created_at'-'updated_at'-'published_at')::text)='b9cd20b3e28f2fd8fdfeb45a38ac87d7';
  get diagnostics n=row_count; if n<>1 then raise exception 'guard failed (%)', n; end if;
end
$do$;
