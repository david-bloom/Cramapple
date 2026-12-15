# AP Calculus BC Cheat Sheet v3 drafts: u1b

DRAFTS FOR REVIEW. Generated from `proposed.json` by `cheat-sheet-v3-tools/drafts_md.py`; do not edit by hand.

## 1.9 Connecting Multiple Representations of Limits

**Know**

```
- Notation (lim x→c f(x) = L), a table, a graph and a sentence can all state one fact: as x approaches c, f(x) approaches L.
- The limit is about values near c, from both sides; f(c) may differ from L or be undefined.
```

**Know: mechanism**

```
Where the limit lim x→2 f(x) = 4 shows up in each form:

| Form | Evidence for the limit | Not evidence |
| Table (suggests it) | f(x) values near 4 for x near 2, both sides | the row x = 2 alone |
| Graph | curve heads to height 4 from both sides of x = 2 | the dot at x = 2 |
| Notation | lim x→2 f(x) = 4 | f(2) = 4 alone |
```

**Score: steps**

```
1. Read each given form as one sentence: as x → c, f(x) → L, using values on both sides of c.
2. Compare the c and L of the forms (or write them in the form asked), keeping the value at c separate from the limit.
```

**Score: Weak**

```
Weak: “No: the table shows a limit and the graph shows a hole.” It breaks step 2: it compares the hole, which is about f(2), with the table's limit instead of comparing the two limits.
```

**Score: Full credit**

```
Full credit: (1) Table: as x → 2, f(x) appears to approach 4. Graph: the curve approaches height 4 from both sides of x = 2. (2) Same c = 2 and L = 4, so they agree: lim x→2 f(x) = 4. The hole says only that f(2) is undefined or not 4, a separate fact.
```

**Link**

```
1.11 uses this split between the limit and f(c): continuity is exactly the case where they are equal.
```

## 1.10 Exploring Types of Discontinuities

**Know**

```
- f is discontinuous at x = c when continuity fails there; the type depends on what fails.
- Classify from three readings at c: the left-hand limit, the right-hand limit and f(c). A type with no limit evidence is not a full answer.
```

**Know: mechanism**

```
The three named types (an oscillation, like sin(1/x) at 0, fits no row):

| One-sided limits at c | Type |
| Finite and equal (limit exists), but f(c) undefined or ≠ limit | Removable |
| Finite but not equal | Jump |
| At least one one-sided limit is ∞ or −∞ | Vertical asymptote (infinite) |
```

**Score: steps**

```
1. Find the left-hand and right-hand limits at c, and f(c) when the two limits agree.
2. Match them to a row of the table, name the type, and cite the limit values as the evidence.
```

**Score: Weak**

```
Weak: “Removable, since the graph has a break there.” It skips step 1, so step 2 picks the wrong row: removable needs equal one-sided limits, and here they are 3 and 7.
```

**Score: Full credit**

```
Full credit: (1) At x = 5 the left-hand limit is 3 and the right-hand limit is 7. (2) Both are finite but not equal, so the two-sided limit does not exist: a jump discontinuity.
```

**Link**

```
1.13 removes discontinuities, which works only for the removable row, where the two-sided limit exists.
```

## 1.11 Defining Continuity at a Point

**Know**

```
- f is continuous at x = c when f(c) exists, lim x→c f(x) exists, and lim x→c f(x) = f(c).
- One failed condition is enough: f is not continuous at c.
- A connected-looking graph, or the limit alone, or f(c) alone, does not decide it.
```

**Know: mechanism**

```
What each failed condition looks like at x = c:

| Condition that fails | Typical picture |
| f(c) exists | hole, no point at x = c |
| lim x→c f(x) exists | one-sided limits differ, or f is unbounded |
| limit = f(c) | hole, with the point at a different height |
```

**Score: steps**

```
1. Show f(c) exists and give its value.
2. Show lim x→c f(x) exists (both one-sided limits agree) and give its value.
3. Compare them: equal means continuous at c; unequal, or a failed step, means not continuous.
```

**Score: Weak**

```
Weak: “Yes, since the graph looks connected there.” It skips steps 2 and 3: a picture stands in for the limit at x = 4 and its comparison with f(4).
```

**Score: Full credit**

```
Full credit: (1) f(4) = 7, so f(4) exists. (2) Not yet shown: that lim x→4 f(x) exists (left- and right-hand limits agree). (3) Not yet shown: that this limit equals 7. So no: these facts do not establish continuity at x = 4 (nor rule it out); a connected-looking graph is not that evidence.
```

**Link**

```
1.12 extends this to a whole interval (known continuity rules cover ordinary points, this check the special ones), and 2.4 shows f must pass it at c to be differentiable there.
```

## 1.12 Confirming Continuity over an Interval

**Know**

```
- Polynomial, rational, power, exponential, logarithmic and trig functions are continuous on their domains.
- That settles an interval only if every point of the interval is in the domain: scan it for domain restrictions, holes, jumps, asymptotes and the endpoints before concluding.
```

**Know: mechanism**

```
What to check at each special point in the interval:

| Special point | Check or result |
| Not in the domain (e.g., denominator 0) | f is not continuous on the interval |
| Interior piecewise boundary | left-hand limit = right-hand limit = f(c) |
| Closed endpoint | the one-sided limit from inside equals f(endpoint) |
```

**Score: steps**

```
1. Name the interval and the function type, and list its special points.
2. Check each special point that lies in the interval; conclude continuous on the interval only if every one passes.
```

**Score: Weak**

```
Weak: “Yes: 1/(x − 3) is rational, and rational functions are continuous.” It skips step 2: x = 3 is not in the domain, and it lies in [1, 5].
```

**Score: Full credit**

```
Full credit: (1) f(x) = 1/(x − 3) on [1, 5] is rational, so continuous on its domain; special point x = 3 (denominator 0). (2) x = 3 is in [1, 5] and f(3) is undefined, so f is not continuous on [1, 5]; it is continuous at every other point of [1, 5].
```

**Link**

```
1.16 cannot apply the IVT until this check shows f is continuous on the whole closed interval.
```

## 1.13 Removing Discontinuities

**Know**

```
- Only a discontinuity where the two-sided limit exists (one finite value) is removable; a jump or a vertical asymptote is not.
- The limit comes first; the new f(c) or the parameter is then set from it.
```

**Know: mechanism**

```
The equation to solve in each case:

| Situation at x = c | Equation |
| lim x→c f(x) = L, but f(c) undefined or ≠ L | define f(c) = L |
| Piecewise f with a parameter k at boundary c | left-hand limit = right-hand limit = f(c), solve for k |
```

**Score: steps**

```
1. Find lim x→c f(x) from both sides (for a piecewise function, the one-sided limit of each piece at the boundary).
2. Set f(c), or the parameter expression, equal to that limit and solve.
3. State that f(c) now equals the limit, so f is continuous at c.
```

**Score: Weak**

```
Weak: “k = 2, since that matches the x-value of the discontinuity.” It skips step 1: no limit is found, so k is set from the input 2 instead of the limit.
```

**Score: Full credit**

```
Full credit: (1) For x ≠ 2, (x² − 4)/(x − 2) = (x − 2)(x + 2)/(x − 2) = x + 2, so lim x→2 f(x) = 2 + 2 = 4. (2) Set k = 4. (3) Now f(2) = 4 equals the limit, so f is continuous at x = 2.
```

**Link**

```
2.4 often starts piecewise differentiability questions with this same boundary equation, since f must be continuous at c to be differentiable there.
```

## 1.14 Connecting Infinite Limits and Vertical Asymptotes

**Know**

```
- lim x→c⁺ f(x) = ∞ means f(x) grows without bound as x approaches c from the right; ∞ describes behavior, it is not a real-number limit.
- If either one-sided limit at c is ∞ or −∞, the line x = c is a vertical asymptote.
```

**Know: mechanism**

```
Notation and the graph near x = c:

| Notation | Graph near x = c |
| lim x→c⁻ f(x) = ∞ | rises without bound just left of c |
| lim x→c⁺ f(x) = −∞ | falls without bound just right of c |
| lim x→c⁻ f(x) = lim x→c⁺ f(x) = ∞ | rises on both sides; written lim x→c f(x) = ∞ |
```

**Score: steps**

```
1. Check the side or sides of c that are given or asked about, and write each one-sided limit with its side and sign (∞ or −∞).
2. If either side is infinite, state the vertical asymptote x = c.
```

**Score: Weak**

```
Weak: “The limit as x approaches 2 does not exist.” It breaks step 1: “does not exist” drops the sides and the sign (∞ on both sides), so the step 2 asymptote never follows.
```

**Score: Full credit**

```
Full credit: (1) As x → 2 from either side, (x − 2)² → 0 through positive values, so f(x) = 1/(x − 2)² grows without bound: lim x→2⁻ f(x) = lim x→2⁺ f(x) = ∞, written lim x→2 f(x) = ∞. (2) x = 2 is a vertical asymptote.
```

**Link**

```
1.15 is the mirror image: x grows without bound, and a finite limit gives a horizontal asymptote y = L.
```

## 1.15 Connecting Limits at Infinity and Horizontal Asymptotes

**Know**

```
- lim x→∞ f(x) = L (L finite) means y = L is a horizontal asymptote to the right; x → −∞ gives the left.
- Each end is checked on its own; the two limits need not match.
- End behavior means x → ∞ or x → −∞, not x → 0.
```

**Know: mechanism**

```
Vertical and horizontal asymptotes side by side:

| | Vertical asymptote | Horizontal asymptote |
| Written as | x = c | y = L |
| Limit | x → c⁻ or x → c⁺, f(x) → ±∞ | x → ±∞, f(x) → L |
| Describes | behavior near a finite input | long-run output |
```

**Score: steps**

```
1. Turn the wording into an end: “long run” or “as t increases without bound” means t → ∞ (−∞ for the left end).
2. Write the limit with that end; if it is a finite L, state the horizontal asymptote y = L on that end.
```

**Score: Weak**

```
Weak: “Correct, since it evaluates a limit of A(t).” It breaks step 1: t → 0 describes A near t = 0, not as time increases without bound.
```

**Score: Full credit**

```
Full credit: (1) “Long-run behavior as time increases without bound” means t → ∞, so lim t→0 A(t) answers a different question. (2) The correct expression is lim t→∞ A(t); if it equals a finite L, then y = L is a horizontal asymptote of A.
```

**Link**

```
4.7 evaluates limits at infinity of the indeterminate form ∞/∞ with L’Hospital’s Rule.
```

## 1.16 Working with the Intermediate Value Theorem

**Know**

```
- The IVT proves existence only: at least one c in (a, b) with f(c) = d; it does not find c or count how many.
- Without continuity on the closed interval [a, b] there is no IVT: a jump or asymptote inside can skip d.
- Typical target: d = 0, when f(a) and f(b) have opposite signs, so f has a zero in (a, b).
```

**Know: mechanism**

```
The continuity check must say why, not just assert it:

| What you know | Reason to write |
| Problem states f is continuous on [a, b] | given |
| f is differentiable for all x | differentiable, therefore continuous |
| f is a type continuous on its domain (1.12) | [a, b] lies in its domain |
```

**Score: steps**

```
1. State that f is continuous on [a, b], and why.
2. Show with the actual numbers that d is strictly between f(a) and f(b).
3. Conclude: by the IVT, there is at least one c in (a, b) with f(c) = d.
```

**Score: Weak**

```
Weak: “Correct; the Mean Value Theorem guarantees the value exists.” It breaks step 3: the MVT concludes something about g′(c), not g(c) = 0, and it also skips steps 1 and 2.
```

**Score: Full credit**

```
Full credit: (1) g is continuous on [0, 6] (given). (2) g(0) = −3 < 0 < 9 = g(6), so 0 is strictly between g(0) and g(6). (3) By the Intermediate Value Theorem, there is at least one c in (0, 6) with g(c) = 0. The MVT is the wrong theorem: it matches a rate, not a value.
```

**Link**

```
5.1’s Mean Value Theorem is a different theorem: continuous on [a, b] and differentiable on (a, b), with a conclusion about f′(c), not f(c).
```
