-- APPROVAL-0311 rollback: republish the two retired SOH-CAH-TOA hooks

-- development
update app.topic_memory_hooks set status='published' where memory_hook_id in ('d99a7241-57ec-43bd-84ba-5ed5c0b67170','ef67d04c-8157-4e3a-a462-7bc58c83ba0d') and status='retired';

-- production
update app.topic_memory_hooks set status='published' where memory_hook_id in ('06e4677b-37f2-47b9-9dc9-db1fc5c3471b','1ae32c46-801c-4da8-abbb-fa0d6815d482') and status='retired';
