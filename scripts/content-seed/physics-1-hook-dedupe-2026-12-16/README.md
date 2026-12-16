# Physics 1 topic 1.5: duplicate SOH-CAH-TOA hook removed (2026-12-16, APPROVAL-0311)

**Problem.** The SOH-CAH-TOA memory hook was stored three times, once each on the Sine, Cosine and Tangent Reference entries for AP Physics 1 topic 1.5. Neither `public.topic_memory_hooks` nor `get_topic_point_guides` de-duplicates hooks, so students saw the same hook three times. This was accepted at promotion in APPROVAL-0154 (2026-10-11), with a front-end de-duplication planned as a follow-up that was never built.

**Fix (data, not front end).** Keep the hook on the Sine entry; set the Cosine and Tangent hooks to `status = 'retired'`. Nothing is deleted, and no text, entry or schema changes. Both serving paths filter on `status = 'published'`, so one hook is now served.

**Guard.** `apply.sql`: one block per project. The block checks the kept row's hash, updates each retired row only when its before-hash matches and exactly one row changes, and checks that exactly one SOH-CAH-TOA hook is served afterwards. Hook ids differ between projects; the before-hashes are in `rollback_snapshot.json`.

## Applied
- **Development:** clean. Read-back: Sine published, Cosine and Tangent retired; 1 SOH-CAH-TOA hook served; published hooks 13 → 11.
- **Production:** clean, with the same read-back.
- **Rollback:** `rollback.sql` sets the two rows back to `published` (their `published_at` is kept).
- **Not verified:** signed-in render.
