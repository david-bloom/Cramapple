import { assertEquals } from "jsr:@std/assert@1";
import { coachingEligibility, type CoachingPreflight } from "./eligibility.ts";
import {
  checkGeneratedCoaching,
  generateCoaching,
  MIN_MODEL_MS,
  modelBudgetMs,
  normalizeQuote,
  SERVER_DEADLINE_MS,
} from "./model.ts";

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

Deno.test("server appends the verified authored quote to the explanation", () => {
  const input = context();
  const eligible = coachingEligibility(input);
  if (!eligible.eligible) throw new Error("fixture ineligible");
  const explanation =
    "You chose B. On another problem, identify the independent units first.";
  const expected = `${explanation} Why B doesn't work: "${reason}"`;
  const check = (raw: unknown) => checkGeneratedCoaching(raw, input, eligible);
  assertEquals(check({ explanation, source_quote: reason }), {
    text: expected,
  });
  // Stray wrapping quotes, curly quotes and ellipses are model noise, not
  // changes to the authored words: they are stripped before the verbatim check.
  for (
    const noisy of [
      `"${reason}"`,
      `\u201C${reason}\u201D`,
      `'${reason}'`,
      `${reason}...`,
    ]
  ) {
    assertEquals(check({ explanation, source_quote: noisy }), {
      text: expected,
    });
  }
  // A quote from the correct choice's rationale is labelled as such.
  const part = correctReason.slice(0, 60).trim();
  assertEquals(check({ explanation, source_quote: part }), {
    text: `${explanation} Why A works: "${part}"`,
  });
  // A missing full stop is added before the label.
  assertEquals(
    check({ explanation: "Count independent units", source_quote: reason }),
    { text: `Count independent units. Why B doesn't work: "${reason}"` },
  );
  for (
    const bad of [
      { explanation, source_quote: "an invented quote that is not authored" },
      { explanation, source_quote: reason.replace("paired", "matched") },
      { explanation, source_quote: "too short" },
      { explanation: "   ", source_quote: reason },
      { explanation: "x".repeat(400), source_quote: reason },
      { text: `"${reason}"`, source_quote: reason },
      { explanation: "Try it again.", source_quote: reason },
      { explanation: "Resubmit.", source_quote: reason },
      { explanation: "Choice B is correct.", source_quote: reason },
      { explanation: "Choice A is wrong.", source_quote: reason },
      { explanation: "The student halved n.", source_quote: reason },
      { explanation: "You earned 0 of 1 points.", source_quote: reason },
    ]
  ) assertEquals(check(bad), null);
});

Deno.test("FRQ quotes come only from the grader's decision explanation", () => {
  const decision =
    "The response names the sample but never states the population the inference applies to.";
  const frq: CoachingPreflight = {
    ...context(),
    itemType: "frq",
    pointsEarned: 1,
    pointsAvailable: 2,
    attemptPoints: 1,
    attemptPossible: 2,
    responseText: "The sample mean was 4.2.",
    choices: [],
    rubricCriteria: [
      {
        criterion_key: "c1",
        learner_facing_text: "Reports the sample statistic.",
        evidence_requirements: null,
      },
      {
        criterion_key: "c2",
        learner_facing_text: "States the population.",
        evidence_requirements: null,
      },
    ],
    criterionResults: [
      {
        criterion_key: "c1",
        status: "earned",
        points_awarded: 1,
        evidence_quote: "The sample mean was 4.2.",
        decision_explanation: "The sample mean is reported.",
        minimum_fix: null,
      },
      {
        criterion_key: "c2",
        status: "not_yet_earned",
        points_awarded: 0,
        evidence_quote: "The sample mean was 4.2.",
        decision_explanation: decision,
        minimum_fix: "Name the population.",
      },
    ],
  };
  const eligible = coachingEligibility(frq);
  if (!eligible.eligible || eligible.kind !== "frq") {
    throw new Error(`fixture ineligible: ${JSON.stringify(eligible)}`);
  }
  const explanation = "Say which population your conclusion is about.";
  const quote = decision.slice(0, 70);
  assertEquals(
    checkGeneratedCoaching({ explanation, source_quote: quote }, frq, eligible),
    { text: `${explanation} From your grade: "${quote}"` },
  );
  assertEquals(
    checkGeneratedCoaching(
      { explanation, source_quote: "The sample mean was 4.2." },
      frq,
      eligible,
    ),
    null,
  );
  assertEquals(normalizeQuote(`  \u2018${quote}\u2019 `), quote);
});

Deno.test("subject-matter absolutes pass; judgments of the student do not", () => {
  const input = context();
  const eligible = coachingEligibility(input);
  if (!eligible.eligible) throw new Error("fixture ineligible");
  const check = (explanation: string) =>
    checkGeneratedCoaching(
      { explanation, source_quote: reason },
      input,
      eligible,
    );
  for (
    const ok of [
      "The standard error always uses the number of independent units.",
      "Never count a paired observation twice when finding n.",
      "A click of the counter is one unit, not two.",
    ]
  ) {
    assertEquals(check(ok), {
      text: `${ok} Why B doesn't work: "${reason}"`,
    });
  }
  for (
    const bad of [
      "You always rush the sample size.",
      "You never check independence.",
      "You're always halving n.",
      "Click here for the next question.",
      "That was a careless slip.",
    ]
  ) assertEquals(check(bad), null);
});

Deno.test("OpenAI request uses structured output and sends only the bounded source", async () => {
  const input = context();
  const eligible = coachingEligibility(input);
  if (!eligible.eligible) throw new Error("fixture ineligible");
  let requestBody: Record<string, unknown> | null = null;
  const explanation =
    "You chose B. On another problem, identify the independent units first.";
  const fetcher: typeof fetch = (_url, init) => {
    requestBody = JSON.parse(String(init?.body));
    return Promise.resolve(
      new Response(
        JSON.stringify({
          output_text: JSON.stringify({ explanation, source_quote: reason }),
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
    timeoutMs: 2000,
    fetcher,
  });
  assertEquals(result.text, `${explanation} Why B doesn't work: "${reason}"`);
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

Deno.test("model call gets only the time left and is skipped when too little remains", () => {
  assertEquals(modelBudgetMs(0), SERVER_DEADLINE_MS - 300);
  assertEquals(modelBudgetMs(1500), SERVER_DEADLINE_MS - 300 - 1500);
  assertEquals(
    modelBudgetMs(SERVER_DEADLINE_MS - 300 - MIN_MODEL_MS),
    MIN_MODEL_MS,
  );
  assertEquals(
    modelBudgetMs(SERVER_DEADLINE_MS - 300 - MIN_MODEL_MS + 1),
    null,
  );
  assertEquals(modelBudgetMs(5000), null);
});

Deno.test("a provider timeout aborts and surfaces as a fallback", async () => {
  const input = context();
  const eligible = coachingEligibility(input);
  if (!eligible.eligible) throw new Error("fixture ineligible");
  const fetcher: typeof fetch = (_url, init) =>
    new Promise((_resolve, reject) => {
      init?.signal?.addEventListener(
        "abort",
        () => reject(init.signal!.reason),
      );
    });
  let failed = false;
  try {
    await generateCoaching({
      preflight: input,
      eligible,
      apiKey: "k",
      modelId: "m",
      idempotencyKey: "i",
      userHash: "u",
      timeoutMs: 20,
      fetcher,
    });
  } catch {
    failed = true;
  }
  assertEquals(failed, true);
});
