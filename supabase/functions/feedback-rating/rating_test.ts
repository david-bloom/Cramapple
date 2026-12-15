import { assertEquals } from "jsr:@std/assert@1";
import { parseRatingBody, type RatingStore, recordRating } from "./rating.ts";

const ATTEMPT = "0f4a3208-f956-42c3-9f0d-820da63ef3c7";
const OTHER_ATTEMPT = "2a1abd9a-5a17-4a93-8abe-7b5609ba1c9e";
const DELIVERY = "1f08df88-818f-462f-821d-af79191ea81a";
const USER = "d3cdeb3b-6d98-4ab5-8e77-78c431c2d764";

Deno.test("parseRatingBody accepts the live app's payloads only", () => {
  assertEquals(
    parseRatingBody({ attempt_id: ATTEMPT, value: 4, source: "composed" }),
    { attemptId: ATTEMPT, value: 4, source: "composed", coachingId: null },
  );
  // A composed rating ignores any coaching fields the browser sends.
  assertEquals(
    parseRatingBody({
      attempt_id: ATTEMPT,
      value: 1,
      source: "composed",
      coaching_id: DELIVERY,
      prompt_version: "forged",
    })?.coachingId,
    null,
  );
  assertEquals(
    parseRatingBody({
      attempt_id: ATTEMPT,
      value: 5,
      source: "coaching",
      coaching_id: DELIVERY,
      prompt_version: "coaching-v3-2026-12-14",
    }),
    { attemptId: ATTEMPT, value: 5, source: "coaching", coachingId: DELIVERY },
  );
  for (
    const bad of [
      null,
      [],
      "x",
      { attempt_id: "nope", value: 3, source: "composed" },
      { attempt_id: ATTEMPT, value: 0, source: "composed" },
      { attempt_id: ATTEMPT, value: 6, source: "composed" },
      { attempt_id: ATTEMPT, value: 2.5, source: "composed" },
      { attempt_id: ATTEMPT, value: "3", source: "composed" },
      { attempt_id: ATTEMPT, value: 3, source: "other" },
      { attempt_id: ATTEMPT, value: 3, source: "coaching" },
      {
        attempt_id: ATTEMPT,
        value: 3,
        source: "coaching",
        coaching_id: "demo",
      },
    ]
  ) assertEquals(parseRatingBody(bad), null);
});

function fakeStore(over: Partial<RatingStore> = {}) {
  const inserted: unknown[] = [];
  const store: RatingStore = {
    getAttempt: (id) =>
      Promise.resolve(
        id === ATTEMPT
          ? {
            user_id: USER,
            status: "graded",
            graded_at: "2026-12-14T23:00:00Z",
          }
          : null,
      ),
    getDelivery: (id) =>
      Promise.resolve(
        id === DELIVERY
          ? {
            attempt_id: ATTEMPT,
            state: "ready",
            prompt_version: "coaching-v3-2026-12-14",
          }
          : null,
      ),
    insert: (row) => {
      inserted.push(row);
      return Promise.resolve("inserted");
    },
    ...over,
  };
  return { store, inserted };
}

Deno.test("a composed rating on the caller's graded attempt is stored", async () => {
  const { store, inserted } = fakeStore();
  assertEquals(
    await recordRating(
      { attemptId: ATTEMPT, value: 3, source: "composed", coachingId: null },
      USER,
      store,
    ),
    { status: 200, reason: "stored" },
  );
  assertEquals(inserted, [{
    attempt_id: ATTEMPT,
    user_id: USER,
    value: 3,
    source: "composed",
    coaching_delivery_id: null,
    prompt_version: null,
  }]);
});

Deno.test("a coaching rating stores the delivery's own prompt version", async () => {
  const { store, inserted } = fakeStore();
  assertEquals(
    (await recordRating(
      {
        attemptId: ATTEMPT,
        value: 5,
        source: "coaching",
        coachingId: DELIVERY,
      },
      USER,
      store,
    )).status,
    200,
  );
  assertEquals(
    (inserted[0] as Record<string, unknown>).prompt_version,
    "coaching-v3-2026-12-14",
  );
});

Deno.test("someone else's, missing or ungraded attempts are not ratable", async () => {
  const composed = (attemptId: string) => ({
    attemptId,
    value: 2 as const,
    source: "composed" as const,
    coachingId: null,
  });
  const { store, inserted } = fakeStore();
  assertEquals(
    (await recordRating(composed(ATTEMPT), "someone-else", store)).status,
    404,
  );
  assertEquals(
    (await recordRating(composed(OTHER_ATTEMPT), USER, store)).status,
    404,
  );
  for (
    const attempt of [
      { user_id: USER, status: "submitted", graded_at: null },
      { user_id: USER, status: "graded", graded_at: null },
    ]
  ) {
    const { store: ungraded } = fakeStore({
      getAttempt: () => Promise.resolve(attempt),
    });
    assertEquals(
      (await recordRating(composed(ATTEMPT), USER, ungraded)).status,
      404,
    );
  }
  assertEquals(inserted.length, 0);
});

Deno.test("a coaching rating must name this attempt's delivered coaching", async () => {
  const coaching = {
    attemptId: ATTEMPT,
    value: 4 as const,
    source: "coaching" as const,
    coachingId: DELIVERY,
  };
  for (
    const delivery of [
      null,
      { attempt_id: OTHER_ATTEMPT, state: "ready", prompt_version: "v" },
      { attempt_id: ATTEMPT, state: "none", prompt_version: "v" },
      { attempt_id: ATTEMPT, state: "pending", prompt_version: "v" },
    ]
  ) {
    const { store, inserted } = fakeStore({
      getDelivery: () => Promise.resolve(delivery),
    });
    assertEquals(await recordRating(coaching, USER, store), {
      status: 422,
      reason: "coaching_not_delivered",
    });
    assertEquals(inserted.length, 0);
  }
});

Deno.test("a second rating is 409 and a store failure is 500", async () => {
  const rating = {
    attemptId: ATTEMPT,
    value: 1 as const,
    source: "composed" as const,
    coachingId: null,
  };
  const { store: dup } = fakeStore({
    insert: () => Promise.resolve("duplicate"),
  });
  assertEquals((await recordRating(rating, USER, dup)).status, 409);
  const { store: broken } = fakeStore({
    insert: () => Promise.resolve("error"),
  });
  assertEquals((await recordRating(rating, USER, broken)).status, 500);
});
