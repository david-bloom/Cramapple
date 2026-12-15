# AP Calculus BC Cheat Sheet v3 drafts: u8

DRAFTS FOR REVIEW. Generated from `proposed.json` by `cheat-sheet-v3-tools/drafts_md.py`; do not edit by hand.

## 8.1 Finding the Average Value of a Function on an Interval

**Know**

```
- Average value of f on [a, b] = (1/(b − a)) ∫ from a to b f(x) dx: the mean height of f over the interval.
- It is in f's units.
- It is not the average rate of change (f(b) − f(a))/(b − a).
```

**Know: mechanism**

```
The two averages use different information:

| Asked for | Formula | Uses |
| Average value of f | (1/(b − a)) ∫ from a to b f(x) dx | every value of f on [a, b] |
| Average rate of change of f | (f(b) − f(a))/(b − a) | only the two endpoint values |
```

**Score: steps**

```
1. Check what is averaged: the values of f (average value) or the change in f (average rate of change).
2. For average value, write (1/(b − a)) ∫ from a to b f(x) dx, integral included, before evaluating.
```

**Score: Weak**

```
Weak: Asked for the average depth over [0, 4]: “(C(4) − C(0))/(4 − 0), since a change divided by the time is the average.” It breaks step 1: that is the average rate of change of the depth, from the endpoints only, so it earns no average-value credit.
```

**Score: Full credit**

```
Full credit: (1) “Average depth” averages the depth values C(t) over [0, 4], so the average value is asked. (2) Average depth = (1/(4 − 0)) ∫ from 0 to 4 C(t) dt = (1/4) ∫ from 0 to 4 C(t) dt: it uses the depth across the whole interval, not just C(0) and C(4).
```

**Link**

```
8.3 integrates rates in context; dividing that total change by the elapsed time gives this average value of the rate.
```

## 8.2 Connecting Position, Velocity, and Acceleration Using Integrals

**Know**

```
- Displacement on [a, b] = ∫ from a to b v(t) dt; change in velocity = ∫ from a to b a(t) dt.
- Total distance traveled = ∫ from a to b |v(t)| dt, the integral of speed.
- Position at b = x(a) + ∫ from a to b v(t) dt.
```

**Know: mechanism**

```
Distance equals |displacement| unless v changes sign (the particle changes direction):

| Sign of v on [a, b] | Distance vs displacement |
| v ≥ 0 throughout | distance = displacement |
| v ≤ 0 throughout | distance = −displacement |
| v changes sign | distance exceeds the size of the displacement; split at each sign change of v |
```

**Score: steps**

```
1. Decide what is asked: displacement, change in velocity, total distance, or a position.
2. Integrate v for displacement, a for change in velocity, |v| for distance (split where v changes sign); differentiate back to check leading constants.
3. For a position, add the initial position.
```

**Score: Weak**

```
Weak: v(t) = 3t², “s(t) = 2t³ + s₀; only one constant is off, so the final answer is still fine.” It breaks step 2: d/dt(2t³) = 6t² ≠ 3t², and a wrong leading constant can make the final position ineligible for credit, however clean the later arithmetic.
```

**Score: Full credit**

```
Full credit: v(t) = 3t², position asked. (1) A position: antidifferentiate v, then add the starting position. (2) An antiderivative of 3t² is t³; check: d/dt(t³) = 3t². (3) s(t) = t³ + s₀, where s₀ = s(0).
```

**Link**

```
8.3 uses the same start-plus-accumulated-change structure for volume, population, temperature and cost.
```

## 8.3 Using Accumulation Functions and Definite Integrals in Applied Contexts

**Know**

```
- ∫ from a to b r(t) dt = the net change, from t = a to t = b, in the quantity whose rate of change is r(t).
- Its units are the accumulated quantity's: (gallons per hour) × hours = gallons, not the rate's units.
```

**Know: mechanism**

```
Match the integral to what the question asks:

| Question asks for | Write |
| Change over [a, b] | ∫ from a to b r(t) dt |
| Amount at time b, given the amount at a | amount at a + ∫ from a to b r(t) dt |
| Net change with rate in R(t), rate out D(t) | ∫ from a to b (R(t) − D(t)) dt |
```

**Score: steps**

```
1. Write amount at b = amount at a + ∫ from a to b r(t) dt, in the amount's units.
2. In a later part, use the earlier part's value exactly as found: where the rubric allows follow-through, consistent use earns the later point.
```

**Score: Weak**

```
Weak: Part (b) gave an accumulated change of 12 (correct: 15); part (c) wrote 20 + 12 = 32. “Part (c) is wrong, since 32 is not the correct amount.” It misses step 2: where follow-through is allowed, part (c) is scored on using part (b)'s value consistently, and 20 + 12 does that.
```

**Score: Full credit**

```
Full credit: Part (c), initial amount 20, part (b)'s accumulated change 12 (a slip; correct: 15). (1) Amount = initial amount + accumulated change. (2) With part (b)'s value: 20 + 12 = 32. Where the rubric allows follow-through, this earns the credit in (c): the slip is not charged again there.
```

**Link**

```
8.4 to 8.12 use the same idea, summing slices across an interval, to get areas and volumes.
```

## 8.4 Finding the Area Between Curves Expressed as Functions of x

**Know**

```
- Area = ∫ from a to b (top − bottom) dx, using vertical slices; a and b are often the x-values where the curves meet.
- With the right order, top − bottom is never negative on [a, b], so the area integral cannot come out negative.
```

**Know: mechanism**

```
A vertical slice's height is top − bottom wherever the x-axis lies:

| Position of the region | Slice height |
| Both curves above the x-axis | top − bottom |
| Both curves below, or one on each side | still top − bottom: no extra signs or absolute values |
| Between y = f(x) ≥ 0 and the x-axis | f(x) − 0 |
```

**Score: steps**

```
1. Solve f(x) = g(x): a region enclosed by the curves runs between intersections, not to the ends of a stated domain.
2. Test an x between consecutive bounds to find the top and bottom curves there.
3. Integrate (top − bottom) dx from a to b.
```

**Score: Weak**

```
Weak: Region enclosed by f(x) = x² and g(x) = 2x, given on [0, 3]: “Bounds 0 and 3, from the given interval.” It breaks step 1: the curves meet at x = 2, so integrating to 3 covers the wrong region.
```

**Score: Full credit**

```
Full credit: Region enclosed by f(x) = x² and g(x) = 2x. (1) x² = 2x gives x = 0 and x = 2: bounds 0 and 2, not 0 and 3. (2) At x = 1, 2x = 2 > x² = 1, so g is on top. (3) Area = ∫ from 0 to 2 (2x − x²) dx = 4 − 8/3 = 4/3.
```

**Link**

```
8.5 switches to horizontal slices, (right − left) dy, and 8.6 splits the integral where the top curve changes.
```

## 8.5 Finding the Area Between Curves Expressed as Functions of y

**Know**

```
- Area = ∫ from c to d (right − left) dy, using horizontal slices; c and d are y-values.
- Each boundary must be written as x = (an expression in y).
```

**Know: mechanism**

```
Choose the slice that crosses the region with the same two boundaries:

| Across the whole region | Slice | Integrate |
| Same top curve and same bottom curve | vertical | (top − bottom) dx, x-bounds |
| Same right curve and same left curve | horizontal | (right − left) dy, y-bounds |
```

**Score: steps**

```
1. Write each curve as x in terms of y and solve for the y-bounds where they meet.
2. Test a y between the bounds to find the right and left curves.
3. Integrate (right − left) dy from c to d.
```

**Score: Weak**

```
Weak: Region bounded by x = y² and x = 4: “∫ (top − bottom) dx, reusing 8.4's setup; same region, equally valid.” It skips step 1: no y-bounds, no right − left in y; a dx setup works only after splitting x = y² into y = √x and y = −√x, which the reused setup never does.
```

**Score: Full credit**

```
Full credit: Region bounded by x = y² and x = 4. (1) Both are already x in terms of y; y² = 4 gives y = −2 and y = 2. (2) At y = 0, 4 > 0², so x = 4 is on the right. (3) Area = ∫ from −2 to 2 (4 − y²) dy = 16/3 − (−16/3) = 32/3.
```

**Link**

```
8.9 to 8.12 need the same x-in-terms-of-y curves and y-bounds when a region revolves about a vertical line.
```

## 8.6 Finding the Area Between Curves That Intersect at More Than Two Points

**Know**

```
- Where the curves cross inside [a, b], the top and bottom curves swap.
- Area = sum over the subintervals of ∫ (top − bottom) dx, equivalently ∫ from a to b |f(x) − g(x)| dx.
```

**Know: mechanism**

```
Why one integral of f − g fails:

- ∫ from a to b (f(x) − g(x)) dx is a net signed value: pieces where g is on top count as negative and cancel the others.
- Splitting at every crossing (or integrating |f − g|) makes every piece count as positive area.
```

**Score: steps**

```
1. Find every intersection in the interval (solve f(x) = g(x)).
2. Test each subinterval to find its top and bottom curves.
3. Add ∫ (top − bottom) dx over each subinterval.
```

**Score: Weak**

```
Weak: Curves meet at x = 0, 2, 4 and 6. “Split at x = 4 only, one subtraction order on [0, 4].” It breaks step 1: it skips x = 2, where the top and bottom curves can swap.
```

**Score: Full credit**

```
Full credit: Curves meet at x = 0, 2, 4 and 6. (1) Every intersection is a boundary: [0, 2], [2, 4], [4, 6]. (2) Test a point in each (say x = 1, 3, 5) to find its top curve. (3) Area = ∫ from 0 to 2 + ∫ from 2 to 4 + ∫ from 4 to 6 of (top − bottom) dx, each piece with its own order.
```

**Link**

```
8.11 and 8.12 need the same check: where boundary curves cross, retest which one is farther from the line of rotation.
```

## 8.7 Volumes with Cross Sections: Squares and Rectangles

**Know**

```
- Volume = ∫ from a to b A(x) dx, where A(x) is the area of the cross section at x.
- Square with side s: A = s². Rectangle with base s and height h: A = s·h.
- s is the base region's width at the slice.
```

**Know: mechanism**

```
The slice direction sets the base length and the variable:

| Cross sections perpendicular to | Base length s | Integrate in |
| x-axis | top − bottom at x | dx, x-bounds |
| y-axis | right − left at y | dy, y-bounds |
```

**Score: steps**

```
1. Find the base length s of a slice from the region.
2. Write the cross-sectional area A from s: s² for a square, s·h for a rectangle.
3. Integrate A over the region's bounds.
```

**Score: Weak**

```
Weak: “A(x) = 4 − x², the base length of the square.” It skips step 2: it integrates the side length, not the area s², so it is not a volume.
```

**Score: Full credit**

```
Full credit: Base: the region between y = x² and y = 4; square cross sections perpendicular to the x-axis. (1) x² = 4 gives x = ±2; s = 4 − x². (2) A(x) = (4 − x²)². (3) V = ∫ from −2 to 2 (16 − 8x² + x⁴) dx = 2(32 − 64/3 + 32/5) = 512/15.
```

**Link**

```
8.8 keeps the same base length and swaps in a triangle or semicircle area formula.
```

## 8.8 Volumes with Cross Sections: Triangles and Semicircles

**Know**

```
With s = the base length in the region:

- Semicircle with diameter s: radius s/2, A = (1/2)π(s/2)² = πs²/8.
- Equilateral triangle with side s: A = (√3/4)s².
- Isosceles right triangle with leg s: A = s²/2; with hypotenuse s: A = s²/4.
```

**Know: mechanism**

```
Each area is (constant) × s², so V = constant × ∫ s² dx (dy for slices perpendicular to the y-axis). The traps are which length s is:

| Question says | Trap |
| semicircle with diameter in the base | using s as the radius: 4 times too big |
| triangle with hypotenuse in the base | using the leg formula s²/2: 2 times too big |
```

**Score: steps**

```
1. Name the shape and which of its lengths lies in the base (diameter, side, leg or hypotenuse).
2. Write A(x) from that shape's formula, with s = the region's width at x.
3. Integrate A(x) over the bounds.
```

**Score: Weak**

```
Weak: “A(x) = π(6 − x)², since 6 − x is the base length.” It breaks step 1: 6 − x is the diameter, so the radius is (6 − x)/2; with the semicircle's 1/2 dropped too, the area is 8 times too big.
```

**Score: Full credit**

```
Full credit: Semicircular cross sections perpendicular to the x-axis, diameter 6 − x. (1) Semicircle, diameter s = 6 − x, radius (6 − x)/2. (2) A(x) = (1/2)π((6 − x)/2)² = π(6 − x)²/8. (3) V = ∫ from a to b π(6 − x)²/8 dx, with a and b the base's x-bounds.
```

**Link**

```
8.9 replaces a given cross section with the circle swept out by revolving the region; the area is integrated the same way.
```

## 8.9 Volume with Disc Method: Revolving Around the x- or y-Axis

**Know**

```
- Disc method: every slice reaches from the axis to the curve, so it is a solid circle (no hole).
- About the x-axis: V = π ∫ from a to b [R(x)]² dx; about the y-axis: V = π ∫ from c to d [R(y)]² dy.
- R is a radius, perpendicular to the axis, not a diameter.
```

**Know: mechanism**

```
For a region above the x-axis or right of the y-axis:

| Axis | Slice | Radius R | Integrate in |
| x-axis | vertical | the curve's y-value, f(x) | dx |
| y-axis | horizontal | the curve's x-value, written in y | dy |
```

**Score: steps**

```
1. Draw a radius from the axis to the curve, perpendicular to the axis, and write R.
2. Square it: the integrand is R².
3. Attach π and the bounds: V = π ∫ from a to b R² dx (dy about the y-axis).
```

**Score: Weak**

```
Weak: “V = ∫ from a to b (f(x))² dx.” It skips step 3: π is missing. That costs the constant-and-limits point only; the radius and integrand still earn theirs.
```

**Score: Full credit**

```
Full credit: A region under y = f(x) revolved about the x-axis. (1) R = f(x), from the x-axis to the curve. (2) Integrand (f(x))². (3) V = π ∫ from a to b (f(x))² dx.
```

**Link**

```
8.10 keeps πR² but measures R to a line of rotation that is not a coordinate axis.
```

## 8.10 Volume with Disc Method: Revolving Around Other Axes

**Know**

```
- R = the distance from the curve to the line of rotation, measured perpendicular to that line.
- Line y = k: R(x) = |f(x) − k|, integrate dx. Line x = h: R(y) = |g(y) − h|, integrate dy.
- Still a disc only when every slice reaches the line (no hole).
```

**Know: mechanism**

```
Write R as larger coordinate minus smaller, so it is never negative:

| Line of rotation | R |
| y = k below the curve | f(x) − k |
| y = k above the curve | k − f(x) |
| x = h left of the curve | g(y) − h |
| x = h right of the curve | h − g(y) |
```

**Score: steps**

```
1. Write R as the distance from the curve to the line: larger coordinate minus smaller.
2. Check that every slice reaches the line; if not, there is a hole (a washer, 8.12).
3. Square inside π and integrate over the bounds.
```

**Score: Weak**

```
Weak: “R = f(x), the height of the region.” It breaks step 1: f(x) is the distance to y = 0, not to the line y = −3.
```

**Score: Full credit**

```
Full credit: Region under y = f(x), above y = 0, revolved about y = −3. (1) R = f(x) − (−3) = f(x) + 3. (2) The region stops at y = 0, 3 above the line, so each slice has a hole of radius 3. (3) V = π ∫ from a to b ((f(x) + 3)² − 3²) dx.
```

**Link**

```
8.12 uses the same distance-to-the-line rule for both radii of a washer.
```

## 8.11 Volume with Washer Method: Revolving Around the x- or y-Axis

**Know**

```
- Washer method: a slice that does not reach the axis has a hole of inner radius r (r = 0 gives a disc).
- V = π ∫ from a to b ([R(x)]² − [r(x)]²) dx, with R the outer radius and r the inner radius.
- Square each radius, then subtract: R² − r², not (R − r)².
```

**Know: mechanism**

```
For a region above the x-axis or to the right of the y-axis:

| Axis | Outer R | Inner r | Integrate in |
| x-axis | top curve | bottom curve | dx |
| y-axis | right curve, x in terms of y | left curve, x in terms of y | dy |
```

**Score: steps**

```
1. Identify the outer radius R (farther curve) and the inner radius r (nearer curve).
2. Write the slice area π(R² − r²): square each, then subtract.
3. Integrate over the bounds; if written r² − R², resolve it with a leading minus sign or swapped bounds.
```

**Score: Weak**

```
Weak: R = x + 1, r = x: “V = π ∫ from a to b (x² − (x + 1)²) dx,” integrated as written. It breaks step 3: the reversed order gives a negative value that is never resolved, which costs the limits-and-constant point.
```

**Score: Full credit**

```
Full credit: (1) R = x + 1 (outer), r = x (inner). (2) Slice area = π((x + 1)² − x²) = π(2x + 1). (3) V = π ∫ from a to b (2x + 1) dx. Written as −π ∫ from a to b (x² − (x + 1)²) dx, or with the bounds swapped, it earns full credit too.
```

**Link**

```
8.12 keeps R² − r² but measures both radii from a shifted line of rotation.
```

## 8.12 Volume with Washer Method: Revolving Around Other Axes

**Know**

```
- R and r are distances to the line of rotation, not coordinate values.
- Outer R reaches the boundary farther from the line; inner r reaches the nearer one.
- V = π ∫ from a to b (R² − r²) dx (or dy), each radius squared separately.
```

**Know: mechanism**

```
Which curve is outer depends on the side the line is on:

| Line y = k | Outer R | Inner r |
| below the region | top − k | bottom − k |
| above the region | k − bottom | k − top |
```

**Score: steps**

```
1. Locate the line relative to the region; pick the farther and nearer boundaries.
2. Write R and r as distances to the line, including the shift.
3. Integrate π(R² − r²) over the bounds.
```

**Score: Weak**

```
Weak: “Integrand f(x)² − g(x)²; outer minus inner, so it is correct.” It breaks step 2: neither radius includes the shift to y = −2, so the integrand is not of the form R² − r² and loses the form point.
```

**Score: Full credit**

```
Full credit: Region between y = f(x) (outer) and y = g(x) (inner), revolved about y = −2. (1) The line is below the region; f is farther, g nearer. (2) R = f(x) − (−2) = f(x) + 2, r = g(x) + 2. (3) V = π ∫ from a to b ((f(x) + 2)² − (g(x) + 2)²) dx.
```

**Link**

```
For a horizontal line of rotation, the bounds and the top and bottom curves found for area in 8.4 are the ones that set both radii here.
```
