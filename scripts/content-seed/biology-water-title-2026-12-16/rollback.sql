-- APPROVAL-0312 rollback: restore the old title (run per project with its id)
update app.unit_reference_entries e set title='Properties from hydrogen bonds between adjacent water molecules'
where reference_entry_id in ('c6234916-45d8-46f6-ba45-71ffdb93de5c','68a88d89-2ec1-45b8-90f6-ccd97fd0df36')
  and md5((to_jsonb(e)-'reference_entry_id'-'created_at'-'updated_at'-'published_at')::text)='cad9a3a8564529bd1e64c47dbad237c2';
