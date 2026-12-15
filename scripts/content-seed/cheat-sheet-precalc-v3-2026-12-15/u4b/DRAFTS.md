# AP Precalculus Cheat Sheet v3 drafts: u4b

DRAFTS FOR REVIEW. Generated from `proposed.json` by `cheat-sheet-v3-tools/drafts_md.py`; do not edit by hand.

## 4.8 Vectors

**Know**

```
- Course content; not assessed on the AP Exam.
- A vector has a magnitude and a direction; component form ⟨a, b⟩.
- Magnitude: ‖⟨a, b⟩‖ = √(a² + b²).
- Componentwise: ⟨a, b⟩ + ⟨c, d⟩ = ⟨a + c, b + d⟩; k⟨a, b⟩ = ⟨ka, kb⟩.
```

**Know: mechanism**

```
Signs carry direction; the magnitude drops them:

| Quantity | Signs matter? |
| Components a, b | Yes: left or right, down or up |
| Magnitude √(a² + b²) | No: squaring removes signs, so length ≥ 0 |
| Resultant u + v | Add components; ‖u + v‖ = ‖u‖ + ‖v‖ only when u and v point the same way (or one is the zero vector) |
```

**Score: steps**

```
1. Write each vector in components, keeping the signs.
2. For a resultant, add (or scale) matching components first.
3. Find magnitude or direction from the final components, with units in context.
```

**Score: Weak**

```
Weak: “The magnitude of ⟨3, −4⟩ is −1, because 3 + (−4) = −1.” It breaks step 3: it adds the components instead of squaring them, so the “length” comes out negative.
```

**Score: Full credit**

```
Full credit: (1) The displacement has components 3 and −4. (3) ‖⟨3, −4⟩‖ = √(3² + (−4)²) = √(9 + 16) = √25 = 5. The length is 5; the signs belong to the direction (3 right, 4 down).
```

**Link**

```
In 4.9 each component becomes a function of t, so a vector-valued function outputs one of these vectors for every input.
```

## 4.9 Vector-Valued Functions

**Know**

```
- Course content; not assessed on the AP Exam.
- r(t) = ⟨x(t), y(t)⟩: one input t, one vector output.
- Both components are evaluated at the same t; the pair x(t), y(t) is a set of parametric functions.
```

**Know: mechanism**

```
What the output means depends on what r models:

| r(t) models | ⟨x, y⟩ at t is | Its magnitude is |
| Position | the point (x, y) at time t | the distance from the origin |
| Velocity | the horizontal and vertical velocity components | the speed |
```

**Score: steps**

```
1. Substitute the same t into every component.
2. Write the result as one vector ⟨x, y⟩, not a single number.
3. Say what the vector means in context, with units.
```

**Score: Weak**

```
Weak: “r(3) = 3, because t is 3.” It skips steps 1 and 2: it never evaluates the components and reports a scalar.
```

**Score: Full credit**

```
Full credit: (1) For r(t) = ⟨t², 2t⟩: x(3) = 3² = 9 and y(3) = 2·3 = 6. (2) r(3) = ⟨9, 6⟩, a vector, not a scalar. (3) If r(t) gives position, the object is at the point (9, 6) when t = 3.
```

**Link**

```
A matrix function in 4.13 also returns a vector, and each output entry can combine several input entries.
```

## 4.10 Matrices

**Know**

```
- Course content; not assessed on the AP Exam.
- m × n means m rows and n columns; aᵢⱼ sits in row i, column j.
- In AB, entry (i, j) = row i of A times column j of B: multiply matching entries and add.
- AB and BA are generally different, and one may be undefined.
```

**Know: mechanism**

```
Dimensions decide whether an operation exists:

| Operation | Defined when | Result size |
| A + B or A − B | A and B are both m × n | m × n |
| kA (scalar) | always | same as A |
| AB | columns of A = rows of B | rows of A × columns of B |
```

**Score: steps**

```
1. Write the dimensions of each matrix.
2. Use the table to decide whether the operation is defined; if not, say so and stop.
3. If it is defined, compute entry by entry and give the result's dimensions.
```

**Score: Weak**

```
Weak: “Yes, a 2 × 3 and a 3 × 2 matrix can be added, because both contain six numbers.” It breaks step 2: addition needs the same dimensions, not the same number of entries.
```

**Score: Full credit**

```
Full credit: (1) The matrices are 2 × 3 and 3 × 2. (2) Addition needs identical dimensions, and 2 × 3 is not 3 × 2, so the sum is not defined. (Their product is a separate test: (2 × 3)(3 × 2) is defined and is 2 × 2.)
```

**Link**

```
4.11's determinant and inverse exist only for square n × n matrices, so the dimension check comes first there too.
```

## 4.11 The Inverse and Determinant of a Matrix

**Know**

```
- Course content; not assessed on the AP Exam.
- For A with rows (a, b) and (c, d): det A = ad − bc.
- If det A ≠ 0: A⁻¹ = (1/(ad − bc)) × the matrix with rows (d, −b) and (−c, a), and AA⁻¹ = A⁻¹A = I.
- Only square matrices can have inverses.
```

**Know: mechanism**

```
The determinant decides whether A can be reversed:

| det A | A⁻¹ | Effect on the plane |
| ≠ 0 | exists | areas scaled by the absolute value of det A; reversible |
| = 0 | does not exist | plane collapsed onto a line or a point; not reversible |
```

**Score: steps**

```
1. Check that the matrix is square (the formula here is for 2 × 2).
2. Compute det A = ad − bc.
3. If det A = 0, state that there is no inverse; otherwise build A⁻¹ and check AA⁻¹ = I.
```

**Score: Weak**

```
Weak: “Yes, every matrix has an inverse if its entries are nonzero.” It skips steps 2 and 3: it ignores the determinant, and nonzero entries do not make det A nonzero.
```

**Score: Full credit**

```
Full credit: (Illustrative matrix, chosen for this model answer.) (1) A is 2 × 2, so it is square. (2) det A = 0 is given; for example, rows (1, 2) and (2, 4) have no zero entry, yet 1·4 − 2·2 = 0. (3) det A = 0, so A has no inverse, and inverse-based solving or reversal is not valid.
```

**Link**

```
When det A ≠ 0, 4.13 uses A⁻¹ as the matrix function that undoes v ↦ Av: A⁻¹(Av) = v.
```

## 4.12 Linear Transformations and Matrices

**Know**

```
- Course content; not assessed on the AP Exam.
- A 2 × 2 matrix A sends each vector v to Av.
- The columns of A are the images of ⟨1, 0⟩ and ⟨0, 1⟩.
- A(u + v) = Au + Av and A(kv) = kAv; A⟨0, 0⟩ = ⟨0, 0⟩, so a matrix never translates.
```

**Know: mechanism**

```
| Matrix (rows) | Effect on the plane |
| (2, 0), (0, 3) | horizontal ×2, vertical ×3 |
| (k, 0), (0, k), k > 0 | dilation by k |
| (1, 0), (0, −1) | reflection over the x-axis |
| (0, −1), (1, 0) | rotation 90° counterclockwise |
| (cos θ, −sin θ), (sin θ, cos θ) | rotation θ counterclockwise |
```

**Score: steps**

```
1. Multiply A by both ⟨1, 0⟩ and ⟨0, 1⟩.
2. Compare each output with its input.
3. Name the effect (scale, reflect, rotate) from those outputs, not from a guess at the entries.
```

**Score: Weak**

```
Weak: “It translates every point right and up.” It breaks step 3: a matrix keeps ⟨0, 0⟩ fixed, so it cannot translate; the outputs show stretching, not shifting.
```

**Score: Full credit**

```
Full credit: (1) A⟨1, 0⟩ = ⟨2, 0⟩ and A⟨0, 1⟩ = ⟨0, 3⟩. (2) Each output lies along its input's axis, 2 and 3 times as long. (3) A scales horizontal components by 2 and vertical components by 3: A⟨x, y⟩ = ⟨2x, 3y⟩. It adds no translation; ⟨0, 0⟩ stays fixed.
```

**Link**

```
4.13 chains transformations: applying B and then A is the single matrix AB.
```

## 4.13 Matrices as Functions

**Know**

```
- Course content; not assessed on the AP Exam.
- An m × n matrix A gives the function v ↦ Av: inputs are n-entry column vectors, outputs are m-entry column vectors.
- Composition: A(Bv) = (AB)v, so B acts first; AB and BA generally differ.
```

**Know: mechanism**

```
Columns of A fix the input size; rows fix the output size:

| A is | Input v | Output Av |
| 2 × 2 | 2 entries | 2 entries |
| 2 × 3 | 3 entries | 2 entries |
| 3 × 2 | 2 entries | 3 entries |
```

**Score: steps**

```
1. Read A's dimensions, m × n.
2. Match the input to the columns: with A on the left (Av), v needs n entries.
3. State the output: a vector with m entries, not a scalar.
```

**Score: Weak**

```
Weak: “A 2-entry vector, because A has 2 rows.” It breaks step 2: the rows set the output size; the input has to match the columns.
```

**Score: Full credit**

```
Full credit: (1) A is 2 × 3. (2) In Av, A's 3 columns must match v's entries, so v is a 3-entry column vector: (2 × 3)(3 × 1). (3) Av is 2 × 1, a vector with 2 entries.
```

**Link**

```
4.14 uses v ↦ Av as a model: each multiplication moves a state vector one step forward in time.
```

## 4.14 Matrices Modeling Contexts

**Know**

```
- Course content; not assessed on the AP Exam.
- The same numbers can model different situations; the labels, not the entries, set the meaning.
- Transition model with column state vectors: next state = A × current state; after k steps, Aᵏ × starting state.
```

**Know: mechanism**

```
With column state vectors (next = A × now):

| Piece | Means |
| Entry aᵢⱼ | the fraction of category j that moves to category i in one step |
| Column j of A | where category j goes; its entries add to 1 when nothing enters or leaves |
| Input vector | the count in each category now |
| Output Av | the count in each category one step later |
```

**Score: steps**

```
1. Label what each row, column and vector entry represents, with units.
2. Check the dimensions and multiply in the order the labels require.
3. Interpret each output entry in context: category, units or counts, and time step.
```

**Score: Weak**

```
Weak: “⟨40, 60⟩. Nothing else; the vector is the final answer.” It skips step 3: the numbers never say what 40 and 60 count.
```

**Score: Full credit**

```
Full credit: (Illustrative numbers, chosen for this model answer.) (1) The state vector counts customers at stores X and Y this week, ⟨50, 50⟩; A has rows (0.6, 0.2) and (0.4, 0.8), and column j says where store j's customers go next week. (2) A is 2 × 2 and the vector has 2 entries: A⟨50, 50⟩ = ⟨0.6·50 + 0.2·50, 0.4·50 + 0.8·50⟩ = ⟨40, 60⟩. (3) Next week, 40 customers shop at store X and 60 at store Y.
```

**Link**

```
Repeated multiplication by A is the matrix version of a geometric sequence (2.1): one factor per step, k factors after k steps.
```
