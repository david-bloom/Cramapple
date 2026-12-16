-- APPROVAL-0311: retire duplicate SOH-CAH-TOA hooks on AP Physics 1 topic 1.5 (keep the Sine entry's hook)
-- Run with :env set by substitution below; one block per environment.

-- development
do $do$
declare n int;
begin
  if (select md5(concat_ws('|',status,kind,hook_text,expands_to::text,when_to_use,caution,source_note,reference_entry_id::text)) from app.topic_memory_hooks where memory_hook_id='4bb9e14b-1b8c-4367-9687-68b653db8d1f') is distinct from 'b4d21b415c9cd0a9d4e2d18b250cfe59' then raise exception 'keep row changed'; end if;
  -- Cosine
  update app.topic_memory_hooks set status='retired' where memory_hook_id='d99a7241-57ec-43bd-84ba-5ed5c0b67170' and md5(concat_ws('|',status,kind,hook_text,expands_to::text,when_to_use,caution,source_note,reference_entry_id::text))='f9c78889c63ce816c2d5d5337ccb7090';
  get diagnostics n=row_count; if n<>1 then raise exception 'Cosine guard failed (%)', n; end if;
  -- Tangent
  update app.topic_memory_hooks set status='retired' where memory_hook_id='ef67d04c-8157-4e3a-a462-7bc58c83ba0d' and md5(concat_ws('|',status,kind,hook_text,expands_to::text,when_to_use,caution,source_note,reference_entry_id::text))='faae6115713707add6c482e99bc76a0b';
  get diagnostics n=row_count; if n<>1 then raise exception 'Tangent guard failed (%)', n; end if;
  if (select count(*) from public.topic_memory_hooks where hook_text='SOH-CAH-TOA') <> 1 then raise exception 'served count not 1'; end if;
end
$do$;

-- production
do $do$
declare n int;
begin
  if (select md5(concat_ws('|',status,kind,hook_text,expands_to::text,when_to_use,caution,source_note,reference_entry_id::text)) from app.topic_memory_hooks where memory_hook_id='7a22a619-bd05-46bc-b6af-1330d59ecb57') is distinct from '52aa8d816c826bef0586960c8ff7a7df' then raise exception 'keep row changed'; end if;
  -- Cosine
  update app.topic_memory_hooks set status='retired' where memory_hook_id='06e4677b-37f2-47b9-9dc9-db1fc5c3471b' and md5(concat_ws('|',status,kind,hook_text,expands_to::text,when_to_use,caution,source_note,reference_entry_id::text))='92555a01af1da0722303e8af4a193415';
  get diagnostics n=row_count; if n<>1 then raise exception 'Cosine guard failed (%)', n; end if;
  -- Tangent
  update app.topic_memory_hooks set status='retired' where memory_hook_id='1ae32c46-801c-4da8-abbb-fa0d6815d482' and md5(concat_ws('|',status,kind,hook_text,expands_to::text,when_to_use,caution,source_note,reference_entry_id::text))='c8cf064c9e3872056984e34b74832e30';
  get diagnostics n=row_count; if n<>1 then raise exception 'Tangent guard failed (%)', n; end if;
  if (select count(*) from public.topic_memory_hooks where hook_text='SOH-CAH-TOA') <> 1 then raise exception 'served count not 1'; end if;
end
$do$;
