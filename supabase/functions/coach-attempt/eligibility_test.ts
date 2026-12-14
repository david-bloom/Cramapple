import { assertEquals } from "jsr:@std/assert@1";
import {
  coachingEligibility,
  type CoachingPreflight,
  parseActiveSlices,
} from "./eligibility.ts";

Deno.test("slice flag defaults off and rejects unknown or malformed subjects", () => {
  assertEquals([...parseActiveSlices(null)], []);
  assertEquals([
    ...parseActiveSlices(
      "biology:mcq,ap-statistics:frq,ap-physics-2:mcq,ap-latin:mcq,biology,biology:frq:extra",
    ),
  ], ["biology:mcq", "ap-statistics:frq", "ap-physics-2:mcq"]);
});

const why = (input: CoachingPreflight) => {
  const result = coachingEligibility(input);
  return result.eligible ? "eligible" : result.reason;
};

function mcq(): CoachingPreflight {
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
        choice_text: "Use the full sample size",
        is_correct: true,
        rationale:
          "The sampling distribution uses all independent observations and the stated sample size when calculating variability.",
      },
      {
        choice_key: "B",
        choice_text: "Use half the sample size",
        is_correct: false,
        rationale:
          "Halving the sample size treats paired observations as independent and overstates the number of independent units.",
      },
    ],
  };
}

function frq(): CoachingPreflight {
  return {
    ...mcq(),
    subjectKey: "biology",
    itemType: "frq",
    pointsEarned: 1,
    pointsAvailable: 2,
    attemptPoints: 1,
    attemptPossible: 2,
    responseText: "The enzyme changes shape when the pH falls.",
    choices: [],
    criterionResults: [
      {
        criterion_key: "a",
        status: "earned",
        points_awarded: 1,
        evidence_quote: "The enzyme changes shape",
        decision_explanation: "Identifies the structural effect.",
        minimum_fix: null,
      },
      {
        criterion_key: "b",
        status: "not_yet_earned",
        points_awarded: 0,
        evidence_quote: "when the pH falls",
        decision_explanation:
          "The response does not connect the change to activity.",
        minimum_fix:
          "Connect the altered active site to a lower reaction rate.",
      },
    ],
    rubricCriteria: [
      {
        criterion_key: "a",
        learner_facing_text: "Identify the structural effect.",
        evidence_requirements: null,
      },
      {
        criterion_key: "b",
        learner_facing_text: "Connect the structural change to activity.",
        evidence_requirements: "Explain how the active site changes.",
      },
    ],
  };
}

Deno.test("eligible final MCQ miss has a trustworthy key and two authored reasons", () => {
  const result = coachingEligibility(mcq());
  assertEquals(result.eligible, true);
  if (result.eligible && result.kind === "mcq") {
    assertEquals(result.chosen.choice_key, "B");
    assertEquals(result.correct.choice_key, "A");
  }
});

Deno.test("MCQ key, response, and rationale faults fail closed", () => {
  assertEquals(
    why({ ...mcq(), responseText: "C" }),
    "mcq_key_or_choice_mismatch",
  );
  assertEquals(
    why({
      ...mcq(),
      choices: mcq().choices.map((c) => ({ ...c, is_correct: false })),
    }),
    "mcq_key_or_choice_mismatch",
  );
  assertEquals(
    why({
      ...mcq(),
      choices: mcq().choices.map((c) => ({ ...c, is_correct: true })),
    }),
    "mcq_key_or_choice_mismatch",
  );
  assertEquals(
    why({
      ...mcq(),
      choices: mcq().choices.map((c) =>
        c.choice_key === "B" ? { ...c, rationale: "Too short" } : c
      ),
    }),
    "rationale_too_thin",
  );
  assertEquals(
    why({ ...mcq(), pointsEarned: 1, attemptPoints: 1 }),
    "mcq_not_missed",
  );
  assertEquals(why({ ...mcq(), attemptPoints: 1 }), "score_mismatch");
});

Deno.test("FRQ positive partial grade requires a grounded gap and fix", () => {
  const result = coachingEligibility(frq());
  assertEquals(result.eligible, true);
  if (result.eligible && result.kind === "frq") {
    assertEquals(result.criterion.criterion_key, "b");
  }
});

Deno.test("uncertain and zero-point FRQs retain current grading feedback", () => {
  assertEquals(
    why({ ...frq(), graderStatus: "uncertain" }),
    "grader_not_final",
  );
  assertEquals(
    why({ ...frq(), pointsEarned: 0, attemptPoints: 0 }),
    "frq_zero_suppressed",
  );
  const criterionResults = frq().criterionResults.map((c) =>
    c.criterion_key === "b" ? { ...c, status: "unable_to_determine" } : c
  );
  assertEquals(why({ ...frq(), criterionResults }), "criterion_unreliable");
  assertEquals(
    why({
      ...frq(),
      criterionResults: frq().criterionResults.map((c) => ({
        ...c,
        points_awarded: 1,
      })),
    }),
    "criterion_score_mismatch",
  );
});

Deno.test("ungrounded student quote and unsupported subject fail closed", () => {
  const criterionResults = frq().criterionResults.map((c) =>
    c.criterion_key === "b"
      ? { ...c, evidence_quote: "I calculated the rate" }
      : c
  );
  assertEquals(why({ ...frq(), criterionResults }), "criterion_unreliable");
  assertEquals(
    why({ ...mcq(), subjectKey: "ap-latin" }),
    "subject_out_of_scope",
  );
  assertEquals(
    why({ ...mcq(), unresolvedItemReport: true }),
    "item_report_unresolved",
  );
});

Deno.test("MCQ selection resolves like the grader: response_parts key, then text", () => {
  // The seeded Dev attempt 16fae122 had response_text null and the key only
  // in response_parts; matching on response_text alone rejected every such miss.
  assertEquals(
    why({ ...mcq(), responseText: null, selectedChoice: "B" }),
    "eligible",
  );
  assertEquals(
    why({ ...mcq(), responseText: null, selectedChoice: "b" }),
    "eligible",
  );
  assertEquals(
    why({
      ...mcq(),
      responseText: null,
      selectedChoice: "Use half the sample size",
    }),
    "eligible",
  );
  assertEquals(
    why({ ...mcq(), responseText: null, selectedChoice: null }),
    "mcq_key_or_choice_mismatch",
  );
  assertEquals(
    why({ ...mcq(), responseText: "B", selectedChoice: "A" }),
    "mcq_key_or_choice_mismatch",
  );
});
