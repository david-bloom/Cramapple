# Coaching via the Grader Engines: v2 Pilot Plan

Status: Proposed for Product Owner approval of the pilot design; revised 2026-12-13 after the [21-finding review](../qa/COACHING_VIA_GRADER_V2_PLAN_REVIEW_2026_12_13.md). This is a plan, not authorization to build, send student work to a new provider, turn on a flag, or release to Production.

## 1. Purpose and boundaries

Help a student use the grader's feedback to earn more points on later work. Coaching explains the **sanitized, final grader verdict**; it never regrades, changes points, or invents evidence. It is optional and follows grading. The Production app currently has a feedback card and local rating, but the coaching flag is off and `coach-attempt` / `feedback-rating` are not deployed. The live MCQ review reveals the correct answer and does not offer an MCQ retry. The live FRQ review may offer **Revise your answer**.

The first pilot slice is **Statistics only**. It covers graded MCQ misses and graded FRQs with at least one awarded point and at least one gap. Correct MCQs keep today's response; they do not require a model call. Biology and other subjects wait for a subject-specific grader-accuracy baseline and a separate expansion decision. Statistics has a deterministic verification profile, but that profile is not a guarantee that every rubric or verdict is correct. Only Statistics, Calculus AB, and Chemistry have verification profiles among the ten published subjects as of the 2026-12-13 review.

**Owner ruling, 2026-11-15, preserved:** uncertain FRQs (including any `unable_to_determine` criterion), graded zero-point FRQs, and any rejected or failed coaching show **exactly** the grading response they would show with coaching off. Do not add a review label, change score handling, hide existing feedback, or introduce a student-facing coaching failure message. A missed MCQ is 0/1 by design, so the zero-point FRQ rule does not suppress it. The pilot records zero-point FRQs in two groups: blank/no substantive attempt and substantive attempt awarded zero. Only the latter is a plausible missed coaching opportunity; the split does not authorize coaching either group.

## 2. Inputs and reliability

- FRQ input is the sanitized grading payload: criterion status and points, grounded `evidence_quote`, `decision_explanation`, `minimum_fix`, `highest_value_gap`, rubric requirements, and item part text. The grader remains the sole scoring authority.
- MCQ miss input is the final chosen choice, its authored rationale, stem, score, and topic. The correct key is already visible in the review UI. A **trustworthy MCQ grade** means the server persisted a graded result and the scoring key, chosen choice, and displayed item version agree; a detected key/version desync or unresolved item report suppresses coaching until repaired. The release design must identify the authoritative version fields and test this check; it cannot infer trust from a client-side “Correct answer” label. No MCQ coaching text may imply partial credit or contradict the key. The prior 2026-11-14 owner ruling that coaching **never names the correct answer** remains in force until David explicitly amends it. Its old justification (preserving a retry) is obsolete. The separate open decision is whether avoiding a key restatement improves explanation enough to retain a strict answer-naming check. Do not silently relax that ruling in code.
- Coaching history for v0 uses **attempt-derived, same-topic miss and correct counts only**, computed in code. Exclude uncertain and failed gradings, and do not let the model count attempts. Do not use `student_cell_state` tier, `due_reason`, or student-memory preferences in this slice. Production cell state covered 176 of 5,039 published item versions, all Statistics MCQs, and had eight rows last updated 2026-10-05 when reviewed on 2026-12-13; it is not a reliable cross-subject coaching input. The UI has one session mode; cell-state mechanics are not a separate Course Mode.
- Authored rationale and rubric content can themselves be wrong. Audit thin, misleading, and answer-revealing rationales separately from the coaching build. A coaching model must not fill a missing rationale with a plausible story.
- Post-checks reject contradictions to the grader's points/statuses, invented criterion keys, ungrounded student quotes, unsupported substantive claims, wrong chosen-choice references, incorrect history ordinals, and claims about the student's feelings or mastery. Use the existing `evidenceIsGrounded` check and, on a sample, the More help verifier code; More help is not a student-facing question-page surface under DECISION-0137.

## 3. Coaching behavior

### MCQ miss: final answer, then transfer

Explain why the **chosen distractor** is tempting or wrong using the authored rationale, and name the reasoning move the student can apply to a **different item**. Do not end by asking the student to retry the submitted MCQ; the answer is final and the key is shown. A short question can be used only as a reflection prompt, with no implication that the current item can be resubmitted for credit. The current three-rule prompt is a historical prototype, not a ready-to-ship prompt. The final prompt must be retested against this behavior.

The server's existing serving selector, not coaching text or a topic-count guess, decides whether a **different, eligible same-topic item** is available. Only after the selector returns one may the UI offer a concrete next-item action. If it returns none, coaching may give a general concept-level next move but must not promise another item or show a dead action. Do not use the count of More help items as a proxy for question availability. Test thin topics and exhausted item pools, including a result that becomes unavailable between suggestion and navigation.

The correct key is visible independently of coaching. Until the answer-naming decision is amended, the generated text must still pass the existing no-answer rule; the pilot must report how often that check suppresses coaching. The safety check for score/key consistency remains regardless of that decision. Do not set a 99% MCQ coverage floor from a prototype that passed only 14 of 20 cases after retry; report observed coverage and the reason for every fallback.

### FRQ with positive points and a gap

Name the criterion requirement, connect the student's **grounded** words to the awarded or missed point, explain why it matters, and give one next move from the rubric's `minimum_fix`. Preserve the composed grading feedback, including `minimum_fix`; coaching is **additive** and cannot replace or obscure it. If a student reads coaching and then uses **Revise your answer**, the revised graded submission is assisted under the timing principle in DECISION-0118/DECISION-0074. The release design must persist that assistance event before showing the revision action as an independent attempt. This does not retroactively change the first submission.

No model coaching is generated for uncertain or zero-point FRQs in v0. The zero-point count and its blank/substantive split are monitored. A restricted, quote-free coaching mode for substantive zeros is a **later experiment requiring a new owner decision**, not an implicit exception to the 2026-11-15 ruling.

### Interface and fallback

Render the grader's response first through the same path used when coaching is off. Show no **“Coaching on its way”** line or other pending indicator. Append validated coaching when it arrives within the latency ceiling; never replace the existing composed text. If coaching is skipped, fails a check, times out, or errors, keep the displayed grading response byte-for-byte equivalent to coaching off for the same attempt. Discard late text rather than inserting it after the student moves on. The existing live card predates these rules; its current `none` fallback is not proof that the full invariant holds.

| Internal tier | Trigger | Student-facing result |
|---|---|---|
| 0: coaching | Eligible graded attempt; generated text passes every check before the ceiling | Existing grading response plus validated coaching |
| 1: grader abstained | FRQ is uncertain because of `unable_to_determine` or deterministic unresolved criteria | Existing coaching-off grading response, unchanged |
| 2: graded, no coaching | Zero-point FRQ, ineligible correct MCQ, disabled flag, failed/rejected/late coaching | Existing coaching-off graded response, unchanged |
| 3: grading failed | Provider, malformed output, integrity, or request failure | Existing coaching-off grading-failure response, unchanged |

The tiers and reason codes are internal telemetry. They must not alter today's student copy, score presentation, or criterion detail. The fixture test compares the complete student-visible response on every no-coaching path with coaching off, including transient pending states and late arrivals.

## 4. Outcomes and pilot design

The near-term release gate is **safety and operational readiness**, not demonstrated score impact. The pilot is behind a flag, limited to Statistics and a named consenting/authorized cohort; the flag remains off for everyone else. Today's Production volume (44 attempts from two users in November and none in December as of the review) cannot support an outcome claim. A helpfulness rating or David's text preference is a secondary signal, not a learning or score gate. Ratings are currently stored on device only; server capture requires its own approved design.

Pre-register the outcome comparison **before pilot exposure**:

- Assign students consistently to coaching or today's composed-response control, with the allocation recorded server-side. Keep assignment stable across attempts to reduce cross-arm contamination. The release design must approve the randomization, data capture, privacy treatment, and cohort.
- Primary transfer outcome: for every eligible MCQ miss, score **1** if the student's first different, served and answered item on the same topic within seven days is correct, and **0** otherwise (including no available item or no return). Report selector availability, offer rate, navigation, and answer rate separately. Analyze assignment to coaching (intention to treat), and report the answered-item comparison as a conditional secondary view so attrition cannot masquerade as learning.
- FRQ secondary outcome: points recovered on the first revised submission of the same FRQ, with revision uptake and assistance recorded. Compare arms; do not infer a benefit from revisers alone, because who revises may differ by arm.
- These are **transfer and revision proxies**, not AP exam scores. Do not claim an AP score gain without later evidence linking them to exam performance.
- Planning target for a 50% to 60% next-item correctness difference: **at least 385 independent analyzable misses per arm** is an optimistic floor (two-sided 5% test, about 80% power). Repeated misses per student increase the needed total. Use a provisional recruitment target of **at least 800 eligible misses per arm from at least 100 students per arm**, then adjust upward using the observed within-student correlation and attrition before looking at outcomes. If that target cannot be reached, report descriptive results and uncertainty; do not present a null difference as evidence of no effect. The target is for the eventual outcome decision, **not** a prerequisite for a safety-gated v0 pilot.

Prespecify the analysis window, exclusions, subject/topic balance, and how missing next items or non-returning students count. Do not quietly exclude zero-point FRQs or unavailable next items from the student-experience denominator. Compare outcomes only after the pre-registered target is met.

## 5. Pre-launch safety gate

The pilot cannot begin until the owner approves the release design, provider and student-response data path, cohort, randomization, and Production changes. Before requesting **Production release** approval, run a Statistics-only offline replay with synthetic responses and real grader payloads, including blank and substantive zero-point FRQs, uncertain gradings, thin rationales, answer-key faults, bad quotes, points contradictions, missing next items, and coaching timeouts. Run at least 30 Statistics FRQs through the real **Development** grader for an availability and grader-accuracy baseline, after approval for any required synthetic student account. Do not replay real student responses or send them to a new model provider without explicit approval.

The safety report must show:

1. **Zero accepted** texts that contradict a grade, criterion, or answer key; zero accepted ungrounded student quotes or unsupported substantive claims; every planted fault blocked. Report both the raw failures and the post-check outcome.
2. A subject reviewer reads the factual flags and a fixed sample of accepted texts. A 60-case read is a qualitative safety screen, not evidence of a 1% error rate. David's preference can inform copy, not the go decision by itself.
3. Complete no-coaching equivalence for uncertain, zero-point, disabled, failed-check, timeout, provider-error, and grading-failure fixtures; no pending indicator and no loss of `minimum_fix`.
4. Measured coaching latency, per-attempt cost, and coverage with reason codes. Set ceilings **before** running the release candidate; the former 3-second total and 4-second post-grade figures are inconsistent and are not both gates. Report MCQ answer-naming check fallout under the current ruling. Do not claim a 90% FRQ or 99% MCQ coverage threshold without evidence that the revised checks can meet it.
5. A live signed-in Development pass through the actual Statistics MCQ and FRQ surfaces, including selector availability, assisted FRQ revision, flag-off fallback, and the complete grading response. Source inspection alone is insufficient.

If any safety item fails, keep the flag off and today's response. A passing offline screen qualifies the design for a **limited-pilot approval request**; it does not itself authorize Production deployment or flag enablement. Once live, monitor fallbacks, grader failures, costs, latency, assistance recording, and the offered-next-item funnel. Define a rollback trigger and owner in the release task.

## 6. Reliability work independent of coaching

Create a separate grading reliability task for reason codes, a retry on `output_malformed`/`output_empty`, filling existing `raw_model_response` and token-count columns on failure, and a provider billing alert with a named threshold, channel, and owner. The reason codes needed to attribute pilot fallback and availability must be in place before the coaching pilot. Audit authored MCQ rationales as a separate content task. These improve today's grading and feedback even if coaching never ships. `evaluate-attempt`, data storage, alerting, rationale edits, and deployment each retain their normal approvals.

Proposed grading reason codes: `provider_unavailable`, `provider_timeout`, `output_malformed`, `output_empty`, `request_invalid`, `integrity_failed`, `grader_abstained`, `deterministic_unresolved`, and `unsupported_rubric`. `unsupported_rubric` is **not** a human-review queue: unsupported item types stay out of student serving until automated grading is qualified. No student submission is routed to a human grader. The existing student-facing “reviewer follow-up” copy in deterministic routes is a separate repair; the coaching layer must not change the grading response to disguise it.

Do not choose the former `uncertainty_reason` prefix storage option until the live page is checked for display of that field. A prefix may leak an internal code into student copy and break the unchanged-response rule. Prefer a separate internal field or event if the display check finds exposure. The columns for raw model response and token counts already exist; the work is to populate them on failure paths, not to add duplicate columns.

## 7. Sequence and approvals

1. Record the accepted plan decisions and resolve the open owner choices below. Keep the 2026-11-14 no-answer ruling in force until explicitly amended. Update the canonical decision log without colliding with open decision IDs.
2. Run read-only Statistics content/selector coverage counts and the MCQ rationale audit. Define the exact prompt, allowed sources, post-checks, and exemplars. Do not infer exemplar approval from a prototype packet.
3. Build and test pure coaching checks and the tier resolver offline. Replay synthetic cases and real Development grader outputs; obtain the subject review and signed-in Development evidence in section 5.
4. Write a separate release task covering the `coach-attempt` endpoint, flag, provider, data flow, assistance event, next-item action, measurement assignment, rating capture if used, cost ceilings, alerting, and rollback. Request the relevant owner approvals **after** that design is reviewable.
5. If approved and safety-gated, run the Statistics pilot behind the flag. Make the outcome decision only after the pre-registered sample target is met. Expansion to Biology or another subject requires its own grader baseline and approval.

Open Product Owner choices for release design: (a) retain or amend the MCQ no-answer ruling now that the key is visible; (b) name the pilot cohort and approve randomized assignment; (c) select the coaching provider and student-response data path; (d) set the actual latency/cost ceilings, rollback threshold, and operational owner; (e) approve the assistance event and server-side rating capture if ratings will inform later copy; (f) choose and approve exemplars and a subject reviewer. Praise/encouragement remains prototype-only until its contradictory historical status is reconciled in a numbered decision.

This plan documents the proposed direction and the evidence needed for a pilot. It does **not** approve a Production flag change, new Edge Function, migration, student-data transfer, or release.

## 8. Review disposition and historical evidence

The review's findings are disposed of as follows. “Open” means the plan names a required decision or verification; it does not claim that work is done.

| Finding | Disposition in this proposal |
|---|---|
| F1 | MCQ is final; next move is a different same-topic item only if the real selector returns one. |
| F2 | v0 history uses attempt-derived topic counts; cell state is excluded. |
| F3 | A pre-registered transfer/revision comparison replaces text preference as the outcome decision. |
| F4 | Statistics-only first slice; other subjects need grader baselines. |
| F5 | Zero-point FRQ ruling stays; report blank and substantive zeros separately. |
| F6 | No human-grading route; unsupported rubric types are excluded from serving. Existing copy repair is separate. |
| F7 | More help click rate removed under DECISION-0137; verifier code may still be reused. |
| F8 | No pending line; coaching is appended and existing `minimum_fix` remains visible. |
| F9 | Current volume is inadequate; cohort and clustered sample target are stated. |
| F10 | A coached FRQ revision is assisted; event persistence is a release requirement. |
| F11 | Conflicting latency and unsupported coverage floors retired; ceilings set before release-candidate test. |
| F12 | Correct MCQs have no model call; MCQ trust and key consistency are checked. Answer-naming policy remains **open**. |
| F13 | Prior rulings retained; numbered-decision reconciliation and praise status remain **open**. |
| F14 | Current published app state replaces the obsolete unmerged-draft description. |
| F15 | Stale source line anchors removed; implementation must verify current module locations. |
| F16 | Former “not in checkout” claims removed; earlier prototype figures are dated as historical. |
| F17 | Raw-response/token columns are recognized as existing; failure-path population is separate work. |
| F18 | Wrong section reference removed. |
| F19 | Alert threshold/channel/owner and provider/subject reviewer are named as **open** release choices. |
| F20 | Grading reliability and rationale audit are separate tasks, ahead of the coaching pilot. |
| F21 | Cell-state mechanics are described without implying a live Course Mode. |

The 2026-11-14 prototype measured about 1.9 seconds median generation on 20 synthetic cases; 2 of 10 FRQ texts quoted words absent from the response. A 20-MCQ prompt/check test passed 14 after one retry; five authored rationales were model-flagged as answer revealing. A scripted history test found that code-computed counts were reliable while model-computed ordinals were not. These are **historical feasibility signals**, not current Production rates or certification. The review's Production counts are dated 2026-12-13 and should be remeasured before implementation.
