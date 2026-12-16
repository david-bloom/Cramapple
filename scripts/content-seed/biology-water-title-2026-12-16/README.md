# AP Biology 1.1: water-properties Reference entry renamed (2026-12-16, APPROVAL-0312)

**Problem.** The entry's title, "Properties from hydrogen bonds between adjacent water molecules", says all three properties come from water-water hydrogen bonds. Adhesion is attraction between water and another substance. APPROVAL-0308 corrected the body and items but left the title (see `../source-defect-remediation-2026-12-16/README.md`).

**Fix.** Title only: "Cohesion, adhesion and surface tension of water", which follows the CED's own list (1.1.A.2 "cohesion, adhesion, and surface tension") and makes no claim about cause. Body, items, status and topic codes are unchanged.

**Guard.** The update matches the old title and the before content hash `b9cd20b3…` (equal in both projects) and must change exactly one row. Production also checks its after-hash equals Development's.

## Applied
- **Development:** clean. After-hash `cad9a3a8…`.
- **Production:** clean. After-hash `cad9a3a8…`, equal to Development. Published AP Biology entries still 95.
- **Rollback:** `rollback.sql`.
- **Not verified:** signed-in render.
- **Note:** the October loader `../ap-biology-reference-u1-u3-2026-10-10/out/load_ap_biology_u1.sql` keys on title (`on conflict … do nothing`) and still holds the pre-APPROVAL-0308 text. Re-running it would add a stale second row under the old title. It is not run by CI; do not replay it.
