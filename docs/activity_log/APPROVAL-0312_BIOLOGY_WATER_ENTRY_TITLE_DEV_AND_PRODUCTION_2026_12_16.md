# APPROVAL-0312: AP Biology 1.1 water-properties Reference entry renamed, Development and Production

**Date:** 2026-12-16.

**Authorization:** David, in chat: "Fix the Biology water entry title".

**What is written** (in Development, then Production): one `app.unit_reference_entries` title, "Properties from hydrogen bonds between adjacent water molecules" → "Cohesion, adhesion and surface tension of water". No other field, row, schema or app change.

**Why:** adhesion is attraction between water and another substance, not a water-water hydrogen bond. APPROVAL-0308 fixed the body and left the title.

**Guard:** matched on the old title and the before content hash `b9cd20b3…` (equal in both projects); exactly one row; Production's after-hash checked against Development's.

**Evidence:** `scripts/content-seed/biology-water-title-2026-12-16/`.

**Rollback:** `rollback.sql`.

## Execution record (2026-12-16)
- **Development:** ran clean; after-hash `cad9a3a8…`.
- **Production:** ran clean; after-hash `cad9a3a8…`; published AP Biology entries still 95.
- **Not verified:** signed-in render.
