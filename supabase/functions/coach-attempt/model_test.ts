import { assertEquals } from "jsr:@std/assert@1";
import { coachingEligibility, type CoachingPreflight } from "./eligibility.ts";
import { checkGeneratedCoaching, generateCoaching } from "./model.ts";

const reason =
  "Halving the sample size treats paired observations as independent and overstates the number of independent units.";
const correctReason =
  "The sampling distribution uses all independent observations and the stated sample size when calculating variability.";

function context(): CoachingPreflight {
  return {
    subjectKey: "ap-statistics",
    itemType: "mcq",
    stem: "Which sample size belongs in the standard error?",
    graderStatus: "graded",
    pointsEarned: 0,
    pointsAvailable: 1,
    attemptPoints: 0,
    attemptPossible: 1,
    responseText: "B",
    unresolvedItemReport: false,
    criterionResults: [],
    rubricCriteria: [],
    choices: [
      {
        choice_key: "A",
        choice_text: "Full sample",
        is_correct: true,
        rationale: correctReason,
      },
      {
        choice_key: "B",
        choice_text: "Half sample",
        is_correct: false,
        rationale: reason,
      },
    ],
  };
}

Deno.test("generated explanation must contain a verbatim authored quote", () => {
  const input = context();
  const eligible = coachingEligibility(input);
  if (!eligible.eligible) throw new Error("fixture ineligible");
  const text =
    `You chose B. "${reason}" On another problem, identify the independent units first.`;
  assertEquals(
    checkGeneratedCoaching({ text, source_quote: reason }, input, eligible),
    { text },
  );
  assertEquals(
    checkGeneratedCoaching(
      { text: "Try it again.", source_quote: reason },
      input,
      eligible,
    ),
    null,
  );
  assertEquals(
    checkGeneratedCoaching(
      { text: `"${reason}" Resubmit.`, source_quote: reason },
      input,
      eligible,
    ),
    null,
  );
  assertEquals(
    checkGeneratedCoaching(
      { text, source_quote: "an invented quote that is not authored" },
      input,
      eligible,
    ),
    null,
  );
  assertEquals(
    checkGeneratedCoaching(
      { text: `Choice B is correct. "${reason}"`, source_quote: reason },
      input,
      eligible,
    ),
    null,
  );
  assertEquals(
    checkGeneratedCoaching(
      { text: `Choice A is wrong. "${reason}"`, source_quote: reason },
      input,
      eligible,
    ),
    null,
  );
});

Deno.test("OpenAI request uses structured output and sends only the bounded source", async () => {
  const input = context();
  const eligible = coachingEligibility(input);
  if (!eligible.eligible) throw new Error("fixture ineligible");
  let requestBody: Record<string, unknown> | null = null;
  const text =
    `You chose B. "${reason}" On another problem, identify the independent units first.`;
  const fetcher: typeof fetch = (_url, init) => {
    requestBody = JSON.parse(String(init?.body));
    return Promise.resolve(
      new Response(
        JSON.stringify({
          output_text: JSON.stringify({ text, source_quote: reason }),
          usage: { input_tokens: 123, output_tokens: 41 },
        }),
        { status: 200 },
      ),
    );
  };
  const result = await generateCoaching({
    preflight: input,
    eligible,
    apiKey: "test-key",
    modelId: "test-model",
    idempotencyKey: "stable-id",
    userHash: "user-hash",
    fetcher,
  });
  assertEquals(result.text, text);
  assertEquals(result.input_tokens, 123);
  assertEquals(
    (requestBody as Record<string, unknown> | null)?.model,
    "test-model",
  );
  assertEquals((requestBody as Record<string, unknown> | null)?.store, false);
  const serialized = JSON.stringify(requestBody);
  assertEquals(serialized.includes("Half sample"), true);
  assertEquals(serialized.includes("test-key"), false);
});
