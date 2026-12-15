# AP Physics 1 Cheat Sheet v3 drafts: u2

DRAFTS FOR REVIEW. Generated from `proposed.json` by `cheat-sheet-v3-tools/drafts_md.py`; do not edit by hand.

## 2.1 Systems and Center of Mass

**Know**

```
- The system is the set of objects you choose to model together; only masses inside it enter the center-of-mass sum.
- As a mass-weighted average, it shifts toward larger masses or clusters of mass.
- Calculations are expected only for five or fewer particles in two dimensions, or for highly symmetrical systems.
```

**Know: mechanism**

```
Where the center of mass lands:

| Mass arrangement | Center of mass |
| Equal masses | Plain average of every mass's position, each mass counted once |
| Two unequal masses | Between them, closer to the larger mass |
| Symmetric distribution | On a line of symmetry |
```

**Score: steps**

```
1. Name the system and list each mass in it with its position.
2. Weight each position by its mass: x(cm) = Σmᵢxᵢ ÷ Σmᵢ, or the y version.
3. Interpret: say which masses pull the center of mass away from the geometric middle.
```

**Score: Weak**

```
Weak: “It is at x = 3 m, halfway between the endpoints 0 m and 6 m.” It skips step 2: it takes the geometric middle without weighting each position by its mass.
```

**Score: Full credit**

```
Full credit: (1) System: three equal-mass carts at x = 0 m, 6 m and 6 m. (2) x(cm) = (m·0 m + m·6 m + m·6 m) ÷ 3m = 4 m. (3) 4 m is past the 3 m midpoint, toward x = 6 m, because two of the three equal masses sit there.
```

**Link**

```
Topic 2.5 gives the acceleration of a system's center of mass from the forces exerted from outside the system you chose here.
```

## 2.2 Forces and Free-Body Diagrams

**Know**

```
- One free-body diagram per object or system: every force the environment exerts on it, each once.
- Labels: gravity as F_g, W or mg (never g alone); normal force F_N or N; tension F_T.
- AP Physics 1 expects the diagram to show forces, not force components.
```

**Know: mechanism**

```
| On the diagram | Not on the diagram |
| Gravity, normal, friction, tension, spring and applied forces | Velocity, acceleration, kinetic energy, momentum |
| The whole weight mg, straight down | Its components mg sin θ and mg cos θ |
| Forces exerted on this object | Forces this object exerts on others |
```

**Score: steps**

```
1. Choose one object or system and draw its dot.
2. Draw each force on it as one whole, labelled arrow from the dot in its physical direction.
3. Resolve forces into components only in the equations, with one axis along the acceleration.
```

**Score: Weak**

```
Weak: “Yes, add mg sin θ down the ramp, because it is the force pulling the block down.” It breaks step 2: a component drawn as an extra arrow double-counts gravity.
```

**Score: Full credit**

```
Full credit: No. (1) The diagram is for the block. (2) Draw the whole weight mg straight down, the normal force perpendicular to the ramp, and friction along the ramp if present. (3) mg sin θ is the weight's component along a ramp-parallel axis; it belongs in the equations, not as another arrow.
```

**Link**

```
Topic 2.5 turns this diagram into one force equation per axis; an extra arrow here becomes an extra term there.
```

## 2.3 Newton's Third Law

**Know**

```
- A third-law pair is one interaction: A on B and B on A, equal in magnitude, opposite in direction, on different objects.
- Tension in a string, cable or chain with mass is described only qualitatively.
- Forces at a distance are limited to gravitational forces in AP Physics 1.
```

**Know: mechanism**

```
Whether the pair enters a net-force equation depends on the system:

| The chosen system holds | The pair is | In the system's net force |
| Both objects | Internal | Cancels; drops out |
| One of the two objects | One force is external | Only the force on that object |
```

**Score: steps**

```
1. Name the interaction as “force by ___ on ___”.
2. Swap the two names to get the partner; put each force on the diagram of the object it acts on.
3. Use the system boundary to decide whether the pair is internal or external.
```

**Score: Weak**

```
Weak: “The partner is the book's weight, since both act along the same line around the book.” It breaks step 2: swapping the names in “book on table” gives “table on book”, not “Earth on book”.
```

**Score: Full credit**

```
Full credit: (1) The interaction is the book pushing down on the table. (2) Swapping names gives the table pushing up on the book: equal in size, opposite in direction, acting on a different object; the weight is a separate interaction. (3) In the book's own net-force equation, only the table-on-book member of this pair appears, beside the weight; for a book-and-table system the pair is internal and cancels.
```

**Link**

```
Unit 4 rests on these pairs: they cancel inside a system, so the system's momentum is conserved when the net external force on it is zero.
```

## 2.4 Newton's First Law

**Know**

```
- In an inertial frame, velocity stays constant (rest included) exactly when the net force is zero.
- Zero net force means the forces balance, not that there are none.
```

**Know: mechanism**

```
Decide axis by axis:

| Along this axis, acceleration is | So along this axis |
| Zero (rest or constant velocity) | Net force = 0: the forces balance |
| Not zero | Net force ≠ 0: use the second law, not equilibrium |

A block can be balanced vertically while it accelerates horizontally.
```

**Score: steps**

```
1. State whether the acceleration along each axis is zero.
2. Where it is zero, set the net force along that axis to zero and name the forces that balance.
3. Conclude that the forces are balanced, not absent.
```

**Score: Weak**

```
Weak: “There are no horizontal forces because the velocity is constant.” It breaks steps 2 and 3: the pull and friction disappear instead of balancing.
```

**Score: Full credit**

```
Full credit: (1) The sled moves right at constant velocity, so its horizontal acceleration is zero. (2) The net horizontal force is zero: the pull's horizontal part is balanced by friction. (3) The forces are balanced, not absent, so the velocity stays constant.
```

**Link**

```
Topic 2.7 uses this balance to find the static friction needed when nothing slides.
```

## 2.5 Newton's Second Law

**Know**

```
- The net external force on the chosen object or system equals its mass times its acceleration, axis by axis.
- The forces, the mass and the acceleration must all belong to that same object or system.
```

**Know: mechanism**

```
Blocks A and B, connected and accelerating together: two valid equations, never a mix:

| Equation for | Forces in it | Mass |
| Block A alone | Only forces exerted on A | m(A) |
| A and B together | Only external forces; forces between A and B are internal | m(A) + m(B) |

The shared acceleration links the equations; it does not merge their force lists.
```

**Score: steps**

```
1. Choose one object or system and list only the forces exerted on it (its free-body diagram).
2. Sum those forces along each axis, one axis along the acceleration.
3. Set each sum equal to the mass of that same object or system times its acceleration.
```

**Score: Weak**

```
Weak: “Friction on B plus tension on A equals m(A)·a; that is fine because the blocks share an acceleration.” It breaks step 3: forces on two objects are matched to one block's mass.
```

**Score: Full credit**

```
Full credit: The equation mixes objects. (1) Choose block A alone, with only the forces on A, or both blocks as one system, with only the external forces on both, such as friction on B. (3) Use m(A) for A alone, or m(A) + m(B) for the system; the shared acceleration is a constraint, not permission to mix force lists.
```

**Link**

```
Topic 2.9 reuses this equation along the radius: net inward force = mv²/r.
```

## 2.6 Gravitational Force

**Know**

```
- Gravity is attractive and acts along the line joining the two centers of mass; model it as a force or as a field.
- Near Earth's surface, g = 10 N/kg.
- Apparent weight is the normal-force magnitude (what a scale reads); it can differ from mg when the system accelerates, as in an elevator speeding up or slowing down.
```

**Know: mechanism**

```
Which mass is which:

| Relation | The mass in it is |
| g = F_g/m | The test object's; g does not depend on it |
| g = GM/r² | The planet's: more M at the same r gives a larger g |
| Weight = mg | The object's, times the local field |
```

**Score: steps**

```
1. Name what is asked: gravitational force, field strength, weight or apparent weight.
2. Pick the matching relation and say which mass is the object's and which is the planet's.
3. For apparent weight, find the normal force from Newton's second law, not from mg alone.
```

**Score: Weak**

```
Weak: “Dividing by mass in g = F_g/m makes g smaller when the planet's mass is larger.” It breaks step 2: that m is the test object's mass, not the planet's.
```

**Score: Full credit**

```
Full credit: (1) Asked: the planet's gravitational field strength. (2) The m in g = F_g/m is the test object's mass; for the planet, g = GM/r², so a larger planet mass M at the same radius gives a larger g.
```

**Link**

```
Topic 6.6 applies Gm₁m₂/r² as the only inward force on an object in a circular orbit, with the circular-motion equation from topic 2.9.
```

## 2.7 Kinetic and Static Friction

**Know**

```
- Sliding: kinetic friction μₖF_N, opposite the relative motion, independent of contact area.
- Not sliding: static friction takes whatever value prevents slipping, up to μₛF_N; it can be zero.
- μₛ is typically greater than μₖ.
```

**Know: mechanism**

```
Static friction: compare the needed value with the maximum μₛF_N:

| Needed static friction is | Result |
| Less than μₛF_N | No slipping; friction equals the needed value |
| Equal to μₛF_N | At the threshold of slipping |
| More than μₛF_N | The surfaces slip; switch to kinetic friction |
```

**Score: steps**

```
1. Decide whether the surfaces slide.
2. Sliding: use μₖF_N. Not sliding: find the static friction needed from the net-force equation.
3. Compare the needed value with μₛF_N.
```

**Score: Weak**

```
Weak: “It is μₛF_N because the box is static.” It skips step 2: it uses the maximum instead of the value needed to balance P.
```

**Score: Full credit**

```
Full credit: (1) The box stays at rest, so no sliding: static friction. (2) Horizontal acceleration is zero, so static friction has magnitude P, opposite the push. (3) P is below the slipping threshold, so P < μₛF_N; the maximum is a limit, not the automatic value.
```

**Link**

```
In topic 2.9, static friction can supply the inward net force on a level curve, found as a needed value just as here; on a banked curve that needs friction, the analysis is qualitative only.
```

## 2.8 Spring Forces

**Know**

```
- For an ideal spring, Δx is the stretch or compression from its relaxed length, never the spring's total length.
- The minus sign in F = −kΔx makes the spring force a restoring force: opposite Δx, back toward the relaxed length.
```

**Know: mechanism**

```
Ideal spring, no other force along its line, so equilibrium is the relaxed length:

| Object's position | Spring force on the object |
| Right of equilibrium | Points left, magnitude k × distance |
| Left of equilibrium | Points right, magnitude k × distance |
| At equilibrium | Zero |
| Displacement doubled | Force magnitude doubled |
```

**Score: steps**

```
1. Mark the relaxed length (equilibrium when only the spring acts along its line) and find Δx from that mark.
2. Draw the spring force opposite Δx, back toward that mark, with magnitude k times the size of Δx.
3. Use that force in the net-force equation when the object accelerates.
```

**Score: Weak**

```
Weak: “To the right, because the spring has been stretched to the right.” It breaks step 2: the force is drawn along the displacement instead of opposite it.
```

**Score: Full credit**

```
Full credit: (1) The object is displaced to the right of equilibrium. (2) The spring force on it points left, back toward equilibrium: a restoring force, opposite the displacement.
```

**Link**

```
Unit 7's oscillations start from this restoring force: a force opposite the displacement and proportional to it.
```

## 2.9 Circular Motion

**Know**

```
- Circular motion needs a centripetal acceleration v²/r toward the center; a tangential acceleration changes the speed.
- Centripetal force is not an extra force: real forces or their components supply the inward net force.
- Banked curves that need friction: qualitative only. Kepler's first and second laws: not expected.
```

**Know: mechanism**

```
| Situation | Inward net force comes from |
| Top of a vertical loop, riding inside the track | Gravity and the normal force, both downward |
| Same point, at the minimum speed √(gr) to keep contact | Gravity alone |
| Conical pendulum | A component of the tension |
| Banked curve, no friction needed | A component of the normal force |
```

**Score: steps**

```
1. Mark the center and take toward it as positive.
2. Draw real forces only and resolve them along the radius.
3. Set the net inward force equal to mv²/r.
```

**Score: Weak**

```
Weak: “Upward, because normal force usually points up from a surface.” It skips step 1: at the top of the loop the center is below the object.
```

**Score: Full credit**

```
Full credit: (1) At the top the center is below the object, so inward is downward. (2) The track pushes perpendicular to its surface, from the track toward the object: downward, toward the center; gravity also points down. (3) So F_N + mg = mv²/r, both terms inward.
```

**Link**

```
Topic 6.6 makes gravity the only inward force on an object in a circular orbit, the case behind T² = (4π²/GM)R³.
```
