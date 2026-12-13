# TASK-0080 — Coaching v2 Production rollout

Status: **In progress; Production activation blocked by release evidence**, 2026-12-13.

## Authority and scope

David approved post-submission MCQ coaching that may name the correct answer when it explains the reasoning (DECISION-0141), and requested execution and Production service. The rollout audience is **all eligible students**, with **no randomized control group**, in Statistics, Biology, Chemistry, Calculus AB, Calculus BC, Precalculus, and Physics 1. Use the existing OpenAI provider. The owner accepted the per-subject and per-item-type safety gates in the governing [plan](../product/COACHING_VIA_GRADER_V2_PLAN_2026_11_14.md). Do not claim a causal score effect without a comparison group.

## Current state checked 2026-12-13

- Production Supabase `pcntajvbdfqhbeewmdry` has `evaluate-attempt` v87 but no deployed `coach-attempt` or `feedback-rating` function. The Lovable app's `VITE_COACHING` default is off, so students do not receive coaching.
- Lovable draft `drft_01m9rrrm9gecnt8gbkn57gbrcp` changes the feedback card to append validated coaching below composed feedback and removes the pending line. Its focused and full tests passed (1,401 tests), but the draft is **not accepted or published**. An unrelated dependency bump was removed from the draft.
- The local `coach-attempt/eligibility.ts` preflight and five focused tests cover seven-subject allowlisting, MCQ key and score agreement, thin rationales, uncertain and zero-point FRQ suppression, grounded evidence quotes, and criterion-score agreement. This is a pure module; **no callable endpoint exists yet**.
- Read-only Production content counts: published MCQ versions / FRQ versions are Biology 461/89, Calculus AB 736/93, Calculus BC 714/77, Chemistry approximately 418/69, Physics 1 266/62, Precalculus 568/87, Statistics 706/144. These are availability counts, not accuracy or coaching-quality evidence. All counted published MCQs had one correct key and nonempty rationales in the initial query. Rationale length under 60 characters occurs on 20 Biology, 155 Calculus AB, 199 Calculus BC, 32 Chemistry, 22 Physics 1, 69 Precalculus, and 850 Statistics choice rows; these need content review or per-attempt fallback. Counts can change with content publication.
- The existing offline coaching harness uses a stand-in FRQ grader and a different coaching provider and prompt. It does **not** qualify this OpenAI seven-subject release. Statistics, Calculus AB, and Chemistry have deterministic verification profiles; Biology, Calculus BC, Precalculus, and Physics 1 need explicit grader baselines.

## Release sequence and gates

1. Implement `coach-attempt` with authenticated attempt ownership, final-grading and subject checks, MCQ key/version consistency, FRQ `unable_to_determine` and zero-point suppression, source-grounded prompt, post-checks, bounded latency, and a silent `{status:"none"}` fallback. Use attempt ID only from the browser. Log internal reason, model usage, latency, and cost without exposing them in student copy. Add idempotency so repeated card loads do not regenerate or double bill. Keep server-side subject slices off by default.
2. Implement the assistance event for reading coaching before a later FRQ revision. Keep the original attempt's score unchanged. Decide whether to persist ratings; local-only ratings cannot support server-side pilot analysis. Build the separate grader reliability reason-code and billing-alert task described in the plan.
3. For **each subject and item type**, replay at least 20 MCQ misses or 20 FRQ cases as applicable using synthetic answers and real Development grader payloads. Include the planted faults and fallback fixtures in plan §5. For each FRQ slice, obtain at least 30 representative Development grader results and a subject-reviewer accuracy read. Report raw and accepted faults, fallback equivalence, latency, cost, coverage, and reason codes. Set the latency/cost and rollback ceilings before each release-candidate run.
4. Pass a signed-in Development browser flow for each ready slice: grading response intact, additive coaching, exact fallback, MCQ selector availability (no dead next-item promise), FRQ revision assistance, and flag-off response. Then deploy a dark Production function and frontend, verify authentication and flag-off parity, and activate only passing slices for all eligible students. Monitor fallbacks, grader failures, cost, and latency; disable the slice on a safety fault.

The user has already authorized rollout and selected the audience and provider. The remaining gates are verification work, not a request to reapprove the same rollout. Activation stays off until the actual slice evidence is recorded here.
