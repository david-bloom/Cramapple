# APPROVAL-0311: Physics 1 topic 1.5 duplicate SOH-CAH-TOA hook retired, Development and Production

**Date:** 2026-12-16.

**Authorization:** David, in chat: "Fix the Physics 1 duplicate 1.5 hook".

**What is written** (in Development, then Production): in `app.topic_memory_hooks`, the SOH-CAH-TOA hooks on the AP Physics 1 1.5 Cosine and Tangent Reference entries go from `published` to `retired`. The hook on the Sine entry stays published. No text, Reference entry, schema or app change, and nothing deleted.

**Why data, not front end:** APPROVAL-0154 accepted the duplicate on 2026-10-11, planning a front-end de-duplication by `hookText` that was never built. Both serving paths (`public.topic_memory_hooks`, `get_topic_point_guides`) filter on `status = 'published'`, so retiring the copies fixes it in one place.

**Guard:** one block per project. The kept row's hash is checked; each update is guarded on its before-hash and must change exactly one row; the block checks that exactly one SOH-CAH-TOA hook is served afterwards.

**Evidence:** `scripts/content-seed/physics-1-hook-dedupe-2026-12-16/`.

**Rollback:** `rollback.sql` (republish the two rows); before-state in `rollback_snapshot.json`.

## Execution record (2026-12-16)
- **Development:** ran clean. Sine published, Cosine and Tangent retired; 1 SOH-CAH-TOA hook served; published hooks 13 → 11.
- **Production:** ran clean, with the same read-back.
- **Not verified:** signed-in render.
