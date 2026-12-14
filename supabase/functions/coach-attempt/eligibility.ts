/** Pure, fail-closed preflight for the post-grade coaching pilot. */
import { evidenceIsGrounded } from "../_shared/grading-feedback.ts";

// Every AP subject the app serves (APPROVAL-0293 widened DECISION-0141's
// seven-subject pilot to all subjects). An unknown subject still fails closed.
export const COACHING_SUBJECT_KEYS = new Set([
  "ap-statistics",
  "biology",
  "ap-chemistry",
  "ap-calculus-ab",
  "ap-calculus-bc",
  "ap-precalculus",
  "ap-physics-1",
  "ap-physics-2",
  "ap-physics-c-em",
  "ap-physics-c-mechanics",
]);

export function parseActiveSlices(raw: string | null | undefined): Set<string> {
  return new Set(
    (raw ?? "").split(",").map((value) => value.trim()).filter((value) => {
      const [subject, kind, extra] = value.split(":");
      return !extra && COACHING_SUBJECT_KEYS.has(subject) &&
        ["mcq", "frq"].includes(kind);
    }),
  );
}

export type CoachingChoice = {
  choice_key: string;
  choice_text: string;
  is_correct: boolean;
  rationale: string | null;
};

export type CoachingCriterion = {
  criterion_key: string;
  status: string;
  points_awarded: number;
  evidence_quote: string | null;
  decision_explanation: string | null;
  minimum_fix: string | null;
};

export type CoachingRubricCriterion = {
  criterion_key: string;
  learner_facing_text: string | null;
  evidence_requirements: string | null;
};

export type CoachingPreflight = {
  subjectKey: string;
  itemType: string;
  stem: string;
  graderStatus: string;
  pointsEarned: number | null;
  pointsAvailable: number | null;
  attemptPoints: number | null;
  attemptPossible: number | null;
  responseText: string | null;
  /**
   * The MCQ selection exactly as the grader resolved it: response_parts'
   * selected key first, then response_text (evaluate-attempt/index.ts). The
   * live app writes response_text; older/API clients write response_parts.
   */
  selectedChoice?: string | null;
  criterionResults: CoachingCriterion[];
  rubricCriteria: CoachingRubricCriterion[];
  choices: CoachingChoice[];
  unresolvedItemReport: boolean;
};

export type CoachingEligibility =
  | { eligible: false; reason: string }
  | {
    eligible: true;
    kind: "mcq";
    chosen: CoachingChoice;
    correct: CoachingChoice;
  }
  | {
    eligible: true;
    kind: "frq";
    criterion: CoachingCriterion;
  };

const nonempty = (value: unknown) =>
  typeof value === "string" && value.trim().length > 0;

export function coachingEligibility(
  input: CoachingPreflight,
): CoachingEligibility {
  if (!COACHING_SUBJECT_KEYS.has(input.subjectKey)) {
    return { eligible: false, reason: "subject_out_of_scope" };
  }
  if (input.unresolvedItemReport) {
    return { eligible: false, reason: "item_report_unresolved" };
  }
  if (input.graderStatus !== "graded") {
    return { eligible: false, reason: "grader_not_final" };
  }
  const earned = input.pointsEarned;
  const possible = input.pointsAvailable;
  if (
    !Number.isInteger(earned) || !Number.isInteger(possible) ||
    earned === null || possible === null || possible <= 0 ||
    earned < 0 || earned > possible ||
    earned !== input.attemptPoints || possible !== input.attemptPossible
  ) {
    return { eligible: false, reason: "score_mismatch" };
  }

  if (input.itemType === "mcq") {
    if (earned !== 0 || possible !== 1) {
      return { eligible: false, reason: "mcq_not_missed" };
    }
    const correct = input.choices.filter((choice) => choice.is_correct);
    // Match the grader: a key (case-insensitive) or the full choice text.
    const selection = (input.selectedChoice ?? input.responseText)?.trim() ??
      "";
    const chosen = input.choices.filter((choice) =>
      selection.length > 0 &&
      (choice.choice_key.toUpperCase() === selection.toUpperCase() ||
        choice.choice_text === selection)
    );
    if (
      correct.length !== 1 || chosen.length !== 1 || chosen[0].is_correct ||
      input.choices.some((choice) =>
        !nonempty(choice.choice_key) || !nonempty(choice.choice_text)
      )
    ) {
      return { eligible: false, reason: "mcq_key_or_choice_mismatch" };
    }
    // A short or missing authored explanation gives the model too little
    // evidence to explain the mistake; today's feedback remains available.
    if (
      !nonempty(chosen[0].rationale) || !nonempty(correct[0].rationale) ||
      chosen[0].rationale!.trim().length < 60 ||
      correct[0].rationale!.trim().length < 60
    ) {
      return { eligible: false, reason: "rationale_too_thin" };
    }
    return {
      eligible: true,
      kind: "mcq",
      chosen: chosen[0],
      correct: correct[0],
    };
  }

  if (input.itemType === "frq") {
    if (earned === 0) return { eligible: false, reason: "frq_zero_suppressed" };
    if (earned === possible) return { eligible: false, reason: "frq_no_gap" };
    if (!nonempty(input.responseText)) {
      return { eligible: false, reason: "response_missing" };
    }
    if (
      !input.criterionResults.length ||
      input.criterionResults.some((criterion) =>
        !["earned", "partially_earned", "not_yet_earned"].includes(
          criterion.status,
        ) ||
        !nonempty(criterion.criterion_key) ||
        !Number.isInteger(criterion.points_awarded) ||
        criterion.points_awarded < 0 ||
        (nonempty(criterion.evidence_quote) &&
          !evidenceIsGrounded(criterion.evidence_quote!, input.responseText!))
      )
    ) {
      return { eligible: false, reason: "criterion_unreliable" };
    }
    if (
      input.criterionResults.reduce(
        (total, criterion) => total + criterion.points_awarded,
        0,
      ) !== earned
    ) {
      return { eligible: false, reason: "criterion_score_mismatch" };
    }
    const candidate = input.criterionResults.find((criterion) =>
      ["partially_earned", "not_yet_earned"].includes(criterion.status) &&
      input.rubricCriteria.some((rubric) =>
        rubric.criterion_key === criterion.criterion_key &&
        nonempty(rubric.learner_facing_text)
      ) &&
      nonempty(criterion.evidence_quote) &&
      nonempty(criterion.decision_explanation) &&
      nonempty(criterion.minimum_fix)
    );
    if (!candidate) return { eligible: false, reason: "grounded_gap_missing" };
    return { eligible: true, kind: "frq", criterion: candidate };
  }
  return { eligible: false, reason: "unsupported_item_type" };
}
