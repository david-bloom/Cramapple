import { requireAuthedUser } from "../_shared/auth.ts";
import { jsonResponse, readJsonBody } from "../_shared/http.ts";
import { createServiceClient } from "../_shared/supabase.ts";
import { parseRatingBody, type RatingStore, recordRating } from "./rating.ts";

const service = createServiceClient();

function respond(req: Request, body: unknown, status = 200) {
  return jsonResponse(body, {
    status,
    headers: { "Cache-Control": "no-store" },
  }, req);
}

const store: RatingStore = {
  async getAttempt(attemptId) {
    const { data, error } = await service.schema("app").from("attempts")
      .select("user_id,status,graded_at").eq("id", attemptId).maybeSingle();
    return error ? null : data;
  },
  async getDelivery(deliveryId) {
    const { data, error } = await service.schema("app")
      .from("coaching_deliveries").select("attempt_id,state,prompt_version")
      .eq("id", deliveryId).maybeSingle();
    return error ? null : data;
  },
  async insert(row) {
    const { error } = await service.schema("app").from("feedback_ratings")
      .insert(row);
    if (!error) return "inserted";
    return error.code === "23505" ? "duplicate" : "error";
  },
};

async function handle(req: Request): Promise<Response> {
  if (req.method === "OPTIONS") return respond(req, {}, 200);
  if (req.method !== "POST") return respond(req, { ok: false }, 405);
  const user = await requireAuthedUser(req);
  if (!user) return respond(req, { ok: false }, 401);
  const rating = parseRatingBody(await readJsonBody(req));
  if (!rating) return respond(req, { ok: false }, 400);
  const outcome = await recordRating(rating, user.id, store);
  if (outcome.status !== 200 && outcome.status !== 409) {
    console.warn("feedback-rating:not_stored", {
      reason: outcome.reason,
      source: rating.source,
    });
  }
  return respond(req, { ok: outcome.status === 200 }, outcome.status);
}

Deno.serve((req) =>
  handle(req).catch((error) => {
    console.error(
      "feedback-rating:unhandled",
      error instanceof Error ? error.name : "unknown",
    );
    return respond(req, { ok: false }, 500);
  })
);
