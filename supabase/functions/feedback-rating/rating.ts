// "Helpful?" rating capture for the /question feedback card.
//
// Contract (the live app's src/lib/coaching.ts submitFeedbackRating):
//   POST { attempt_id, value: 1-5, source: "coaching" | "composed",
//          coaching_id?, prompt_version? }
//   200 { ok: true }   stored
//   409 { ok: false }  this attempt already has a rating (the app treats it as success)
//   4xx { ok: false }  not stored; the app keeps its local copy and does not retry
//
// The browser's word is never trusted for anything but the rating itself: the
// attempt must be the caller's own graded attempt, and a "coaching" rating must
// name that attempt's delivered coaching. The stored prompt_version is read
// from the delivery row, not from the request.

const UUID = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;

export type RatingRequest = {
  attemptId: string;
  value: 1 | 2 | 3 | 4 | 5;
  source: "coaching" | "composed";
  coachingId: string | null;
};

/** The request body as a rating, or null for anything malformed. */
export function parseRatingBody(body: unknown): RatingRequest | null {
  if (!body || typeof body !== "object" || Array.isArray(body)) return null;
  const b = body as Record<string, unknown>;
  if (typeof b.attempt_id !== "string" || !UUID.test(b.attempt_id)) {
    return null;
  }
  if (
    typeof b.value !== "number" || !Number.isInteger(b.value) ||
    b.value < 1 || b.value > 5
  ) return null;
  if (b.source !== "coaching" && b.source !== "composed") return null;
  let coachingId: string | null = null;
  if (b.source === "coaching") {
    if (typeof b.coaching_id !== "string" || !UUID.test(b.coaching_id)) {
      return null;
    }
    coachingId = b.coaching_id;
  }
  return {
    attemptId: b.attempt_id,
    value: b.value as RatingRequest["value"],
    source: b.source,
    coachingId,
  };
}

export type RatingStore = {
  getAttempt(
    attemptId: string,
  ): Promise<
    { user_id: string; status: string; graded_at: string | null } | null
  >;
  getDelivery(
    deliveryId: string,
  ): Promise<
    { attempt_id: string; state: string; prompt_version: string } | null
  >;
  insert(row: {
    attempt_id: string;
    user_id: string;
    value: number;
    source: "coaching" | "composed";
    coaching_delivery_id: string | null;
    prompt_version: string | null;
  }): Promise<"inserted" | "duplicate" | "error">;
};

export type RatingOutcome =
  | { status: 200; reason: "stored" }
  | { status: 409; reason: "already_rated" }
  | { status: 404; reason: "attempt_not_ratable" }
  | { status: 422; reason: "coaching_not_delivered" }
  | { status: 500; reason: "store_failed" };

export async function recordRating(
  rating: RatingRequest,
  userId: string,
  store: RatingStore,
): Promise<RatingOutcome> {
  const attempt = await store.getAttempt(rating.attemptId);
  if (
    !attempt || attempt.user_id !== userId || attempt.status !== "graded" ||
    !attempt.graded_at
  ) return { status: 404, reason: "attempt_not_ratable" };

  let promptVersion: string | null = null;
  if (rating.source === "coaching") {
    const delivery = await store.getDelivery(rating.coachingId!);
    if (
      !delivery || delivery.attempt_id !== rating.attemptId ||
      delivery.state !== "ready"
    ) return { status: 422, reason: "coaching_not_delivered" };
    promptVersion = delivery.prompt_version;
  }

  const result = await store.insert({
    attempt_id: rating.attemptId,
    user_id: userId,
    value: rating.value,
    source: rating.source,
    coaching_delivery_id: rating.coachingId,
    prompt_version: promptVersion,
  });
  if (result === "duplicate") return { status: 409, reason: "already_rated" };
  if (result === "error") return { status: 500, reason: "store_failed" };
  return { status: 200, reason: "stored" };
}
