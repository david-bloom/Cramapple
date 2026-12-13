import { requireAuthedUser } from "../_shared/auth.ts";
import { sha256Text } from "../_shared/encoding.ts";
import { jsonResponse, readJsonBody } from "../_shared/http.ts";
import { createServiceClient } from "../_shared/supabase.ts";
import { summarizeSelectedChoice } from "../evaluate-attempt/mcq-feedback.ts";
import {
  type CoachingCriterion,
  coachingEligibility,
  type CoachingPreflight,
  type CoachingRubricCriterion,
  parseActiveSlices,
} from "./eligibility.ts";
import {
  COACHING_PROMPT_VERSION,
  generateCoaching,
  modelBudgetMs,
  SERVER_DEADLINE_MS,
} from "./model.ts";

// The endpoint can deploy dark. Each subject/item-type slice activates only
// after its own safety gate; absent or malformed secret values enable nothing.
const activeSlices = parseActiveSlices(Deno.env.get("COACHING_ACTIVE_SLICES"));
const service = createServiceClient();
const uuid = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;
const none = { status: "none" as const };

function respond(req: Request, body: unknown, status = 200) {
  return jsonResponse(body, {
    status,
    headers: { "Cache-Control": "no-store" },
  }, req);
}

async function loadContext(attemptId: string, userId: string) {
  const { data: attempt, error: attemptError } = await service.schema("app")
    .from("attempts")
    .select(
      "id,user_id,status,graded_at,score_points,score_possible,content_item_version_id,exam_pack_version_id",
    )
    .eq("id", attemptId).maybeSingle();
  if (
    attemptError || !attempt || attempt.user_id !== userId ||
    attempt.status !== "graded" || !attempt.graded_at
  ) return null;

  const { data: response, error: responseError } = await service.schema("app")
    .from("response_versions")
    .select("id,response_text,response_parts,is_submitted")
    .eq("attempt_id", attemptId).eq("is_submitted", true)
    .order("version_number", { ascending: false }).limit(1).maybeSingle();
  if (responseError || !response) return null;

  const { data: grade, error: gradeError } = await service.schema("app")
    .from("grading_results")
    .select("status,points_earned,points_available,criterion_results")
    .eq("attempt_id", attemptId).eq("response_version_id", response.id)
    .order("updated_at", { ascending: false }).limit(1).maybeSingle();
  if (gradeError || !grade) return null;

  const { data: version, error: versionError } = await service.schema("app")
    .from("content_item_versions").select("id,content_item_id,status,stem")
    .eq("id", attempt.content_item_version_id).maybeSingle();
  if (versionError || !version || version.status !== "published") return null;

  const { data: item, error: itemError } = await service.schema("app")
    .from("content_items").select("id,item_type,status,exam_pack_version_id")
    .eq("id", version.content_item_id).maybeSingle();
  if (
    itemError || !item || item.status !== "published" ||
    item.exam_pack_version_id !== attempt.exam_pack_version_id
  ) return null;

  const { data: packVersion, error: packVersionError } = await service.schema(
    "app",
  )
    .from("exam_pack_versions").select("exam_pack_id")
    .eq("id", attempt.exam_pack_version_id).maybeSingle();
  if (packVersionError || !packVersion) return null;
  const { data: pack, error: packError } = await service.schema("app")
    .from("exam_packs").select("subject_id")
    .eq("id", packVersion.exam_pack_id).maybeSingle();
  if (packError || !pack) return null;
  const { data: subject, error: subjectError } = await service.schema("app")
    .from("subjects").select("subject_key")
    .eq("id", pack.subject_id).maybeSingle();
  if (subjectError || !subject) return null;

  // Use the canonical study-access rule (entitlements, staff roles, sample
  // access, subject-key normalization) rather than a copy that can drift.
  const { data: hasAccess, error: accessError } = await service.schema("app")
    .rpc("has_study_subject_access", {
      _user_id: userId,
      _subject_key: subject.subject_key,
    });
  if (accessError || hasAccess !== true) return null;

  const [
    { data: choices, error: choicesError },
    { data: rubricCriteria, error: rubricError },
    { data: reports, error: reportsError },
  ] = await Promise.all([
    item.item_type === "mcq"
      ? service.schema("app").from("mcq_choices")
        .select("choice_key,choice_text,is_correct,rationale")
        .eq("content_item_version_id", version.id)
      : Promise.resolve({ data: [], error: null }),
    item.item_type === "frq"
      ? service.schema("app").from("frq_criteria")
        .select("criterion_key,learner_facing_text,evidence_requirements")
        .eq("content_item_version_id", version.id)
      : Promise.resolve({ data: [], error: null }),
    service.schema("app").from("question_issue_reports")
      .select("id").eq("content_item_version_id", version.id)
      .is("resolved_at", null).limit(1),
  ]);
  if (choicesError || rubricError || reportsError) return null;

  const preflight: CoachingPreflight = {
    subjectKey: subject.subject_key,
    itemType: item.item_type,
    stem: version.stem ?? "",
    graderStatus: grade.status,
    pointsEarned: grade.points_earned,
    pointsAvailable: grade.points_available,
    attemptPoints: attempt.score_points,
    attemptPossible: attempt.score_possible,
    responseText: response.response_text,
    selectedChoice: (response.response_parts &&
        typeof response.response_parts === "object"
      ? summarizeSelectedChoice(
        response.response_parts as Record<string, unknown>,
      )
      : null) ?? response.response_text?.trim() ?? null,
    criterionResults: Array.isArray(grade.criterion_results)
      ? grade.criterion_results as CoachingCriterion[]
      : [],
    rubricCriteria: Array.isArray(rubricCriteria)
      ? rubricCriteria as CoachingRubricCriterion[]
      : [],
    choices: Array.isArray(choices) ? choices : [],
    unresolvedItemReport: Array.isArray(reports) && reports.length > 0,
  };
  return { preflight, responseVersionId: response.id };
}

async function handle(req: Request): Promise<Response> {
  const requestStartedAt = Date.now();
  if (req.method === "OPTIONS") return respond(req, {}, 200);
  if (req.method !== "POST") return respond(req, none, 405);
  if (activeSlices.size === 0) return respond(req, none);
  const user = await requireAuthedUser(req);
  if (!user) return respond(req, none, 401);
  const body = await readJsonBody(req);
  const attemptId = body && typeof body === "object"
    ? (body as Record<string, unknown>).attempt_id
    : null;
  if (typeof attemptId !== "string" || !uuid.test(attemptId)) {
    return respond(req, none, 400);
  }

  const loaded = await loadContext(attemptId, user.id);
  if (!loaded) return respond(req, none);
  const { preflight, responseVersionId } = loaded;
  if (!activeSlices.has(`${preflight.subjectKey}:${preflight.itemType}`)) {
    return respond(req, none);
  }
  const eligible = coachingEligibility(preflight);
  if (!eligible.eligible) {
    console.info("coach-attempt:fallback", {
      reason: eligible.reason,
      subject: preflight.subjectKey,
      item_type: preflight.itemType,
    });
    return respond(req, none);
  }

  const modelId = Deno.env.get("COACHING_OPENAI_MODEL") ??
    Deno.env.get("OPENAI_MODEL");
  const apiKey = Deno.env.get("OPENAI_API_KEY");
  if (!modelId || !apiKey) {
    console.error("coach-attempt:provider_not_configured");
    return respond(req, none);
  }

  // Decide before reserving: a skipped call leaves no reservation, so a later
  // load of the same graded answer can still be coached.
  const timeoutMs = modelBudgetMs(Date.now() - requestStartedAt);
  if (timeoutMs === null) {
    console.info("coach-attempt:fallback", {
      reason: "deadline_budget_exhausted",
      subject: preflight.subjectKey,
      item_type: preflight.itemType,
    });
    return respond(req, none);
  }

  // The unique reservation fences duplicate browser loads before a provider
  // request starts. A duplicate in pending/failed state silently falls back.
  const { data: reservation, error: reserveError } = await service.schema("app")
    .from("coaching_deliveries")
    .insert({
      attempt_id: attemptId,
      response_version_id: responseVersionId,
      state: "pending",
      subject_key: preflight.subjectKey,
      item_type: preflight.itemType,
      prompt_version: COACHING_PROMPT_VERSION,
    }).select("id").single();
  if (reserveError || !reservation) {
    if (reserveError?.code === "23505") {
      const { data: prior } = await service.schema("app")
        .from("coaching_deliveries")
        .select("id,state,coaching_text,prompt_version")
        .eq("attempt_id", attemptId).eq(
          "response_version_id",
          responseVersionId,
        )
        .maybeSingle();
      if (prior?.state === "ready" && prior.coaching_text) {
        return respond(req, {
          status: "ready",
          text: prior.coaching_text,
          coaching_id: prior.id,
          prompt_version: prior.prompt_version,
          tier: 0,
        });
      }
    }
    return respond(req, none);
  }

  const startedAt = Date.now();
  try {
    const generated = await generateCoaching({
      preflight,
      eligible,
      apiKey,
      modelId,
      idempotencyKey:
        `coaching:${attemptId}:${responseVersionId}:${COACHING_PROMPT_VERSION}`,
      userHash: await sha256Text(user.id),
      timeoutMs,
    });
    // Late text silently remains coaching-off (see SERVER_DEADLINE_MS).
    if (Date.now() - requestStartedAt > SERVER_DEADLINE_MS) {
      throw new Error("coaching_deadline_exceeded");
    }
    const inputPriceRaw = Deno.env.get("OPENAI_INPUT_PRICE_PER_1M");
    const outputPriceRaw = Deno.env.get("OPENAI_OUTPUT_PRICE_PER_1M");
    const inputPrice = Number(inputPriceRaw);
    const outputPrice = Number(outputPriceRaw);
    const cost = inputPriceRaw && outputPriceRaw &&
        Number.isFinite(inputPrice) && Number.isFinite(outputPrice) &&
        inputPrice > 0 && outputPrice > 0
      ? ((generated.input_tokens ?? 0) * inputPrice +
        (generated.output_tokens ?? 0) * outputPrice) / 1_000_000
      : null;
    const { error: commitError } = await service.schema("app")
      .from("coaching_deliveries").update({
        state: "ready",
        coaching_text: generated.text,
        reason_code: null,
        model_id: modelId,
        input_tokens: generated.input_tokens,
        output_tokens: generated.output_tokens,
        latency_ms: Date.now() - startedAt,
        estimated_cost_usd: cost,
        updated_at: new Date().toISOString(),
      }).eq("id", reservation.id);
    if (commitError) throw new Error("delivery_commit_failed");
    return respond(req, {
      status: "ready",
      text: generated.text,
      coaching_id: reservation.id,
      prompt_version: COACHING_PROMPT_VERSION,
      tier: 0,
    });
  } catch (error) {
    const reason = error instanceof Error &&
        /^(provider_http_\d+|provider_empty|postcheck_rejected|delivery_commit_failed|coaching_deadline_exceeded)$/
          .test(error.message)
      ? error.message
      : "provider_or_network_error";
    console.warn("coach-attempt:fallback", {
      reason,
      subject: preflight.subjectKey,
      item_type: preflight.itemType,
    });
    await service.schema("app").from("coaching_deliveries").update({
      state: "none",
      reason_code: reason,
      coaching_text: null,
      model_id: modelId,
      latency_ms: Date.now() - startedAt,
      updated_at: new Date().toISOString(),
    }).eq("id", reservation.id);
    return respond(req, none);
  }
}

Deno.serve((req) =>
  handle(req).catch((error) => {
    console.error(
      "coach-attempt:unhandled",
      error instanceof Error ? error.name : "unknown",
    );
    return respond(req, none);
  })
);
