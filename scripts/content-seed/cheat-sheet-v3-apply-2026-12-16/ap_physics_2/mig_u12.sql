do $mig$
declare n int; total int := 0;
begin
update app.topic_explainers set core_idea = $v3$- Magnetic fields come from dipoles, never monopoles: north and south always occur together.
- Field lines form closed loops; outside a bar magnet they point away from north and toward south.
- Like poles repel, unlike poles attract; a dipole's field weakens with distance.
- A compass, a small dipole, tends to align with the local field.$v3$, what_students_need_to_understand = $v3$Dipoles come from moving charge (electron motion). Materials differ in dipole alignment:

| Material | In an external B |
| Ferromagnetic (iron, nickel, cobalt) | Aligns; can stay magnetized |
| Paramagnetic (aluminum, titanium, magnesium) | Weak; lost when the field is removed |
| All materials (diamagnetism) | Usually weak alignment opposite the field |$v3$, how_this_becomes_points = $v3$1. Treat every magnet, and every piece of one, as a dipole with both a north and a south pole.
2. Draw closed field loops: out of north and into south outside the magnet, back through it inside.
3. Read relative strength from line spacing, and align a compass with the local field.$v3$, answer_move = $v3$Full credit: (1) Each half is a smaller dipole with its own north and south pole; cutting a magnet produces no monopoles. (2) Each piece's field lines still form closed loops, leaving its north end and returning to its south end.$v3$, common_point_loss = $v3$Weak: “One piece becomes a north pole and the other becomes a south pole.” It breaks step 1: it turns each piece into a monopole instead of a smaller dipole.$v3$, practice_bridge = $v3$12.2 and 12.3 show moving charge as the source of magnetic fields: first a single moving charge, then the current in a wire.$v3$, quick_take = null where subject_key='ap_physics_2' and status='published' and topic_code='12.1' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'f9b7f191b141e30b96c289727f7d8a45';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 12.1'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- F_B = |q|vB sin θ, θ = angle between v and B; F_B is perpendicular to both v and B.
- Right-hand rule gives the direction for positive q; reverse it for negative q.
- With E and B both present, the electric and magnetic forces act independently and add as vectors.
- Magnitude is quantitative only at 0°, 90° or 180°; other angles are qualitative.$v3$, what_students_need_to_understand = $v3$The angle sets the size before any direction work (F_max = |q|vB):

| Angle between v and B | Magnitude of F_B |
| 0° (parallel) | 0 |
| 90° (perpendicular) | F_max |
| 180° (antiparallel) | 0 |
| Any other angle | Between 0 and F_max (qualitative only) |$v3$, how_this_becomes_points = $v3$1. Find the angle between v and B; at 0° or 180° the magnetic force is zero.
2. Fingers along v, curl toward B: the thumb gives the force on a positive charge.
3. Reverse that direction for a negative charge, and state the force perpendicular to both v and B.$v3$, answer_move = $v3$Full credit: (1) v is to the right and B is into the page, so θ = 90° and F_B = qvB, its maximum. (2) Fingers right, curled into the page: the thumb points up. (3) The charge is positive, so no reversal: the force is upward, perpendicular to both v and B.$v3$, common_point_loss = $v3$Weak: “The force is into the page because the magnetic field points into the page.” It skips step 2: it copies the direction of B instead of applying the right-hand rule, so the force is not perpendicular to B.$v3$, practice_bridge = $v3$12.3 applies the same right-hand rule to the moving charges in a wire, giving the force on a current, F = IℓB sin θ.$v3$, quick_take = null where subject_key='ap_physics_2' and status='published' and topic_code='12.2' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '3cca2888364b84c5bacb348d605522f1';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 12.2'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Long straight wire: B = μ₀I/(2πr), r = perpendicular distance from the wire.
- Field lines are circles around the wire; B is tangent to them, never radial.
- Thumb along conventional current: curled fingers give B's direction.
- Straight length ℓ in a uniform external B: F = IℓB sin θ, θ between I and B.
- Fields from several wires add as vectors.$v3$, what_students_need_to_understand = $v3$Two different jobs share the right-hand rule:

| | Field made by the wire | Force on the wire |
| Equation | B = μ₀I/(2πr) | F = IℓB sin θ |
| Which B | The wire's own field at a point | The external field at the wire |
| Direction | Tangent to circles around the wire | Perpendicular to both the wire and B |$v3$, how_this_becomes_points = $v3$1. For each wire, find the perpendicular distance r to the point and the magnitude B = μ₀I/(2πr).
2. Find each field's direction with the right-hand rule, tangent to the circle through the point.
3. Add the fields as vectors: same directions add, opposite directions subtract.$v3$, answer_move = $v3$Full credit: (1) Equal currents at equal distances r give equal magnitudes, μ₀I/(2πr) each. (2) Thumbs up along each current: at the midpoint the left wire's field is into the page and the right wire's is out of the page. (3) Equal and opposite, so the net field at the midpoint is zero.$v3$, common_point_loss = $v3$Weak: “Add the two field magnitudes because both wires have the same current.” It skips step 2: without each field's direction it cannot see that the two fields oppose.$v3$, practice_bridge = $v3$12.4 runs this right-hand rule in reverse: from the induced field that Lenz's law requires to the direction of the induced current.$v3$, quick_take = null where subject_key='ap_physics_2' and status='published' and topic_code='12.3' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '5579649ba42d82af3479b089a1647a03';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 12.3'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Φ_B = BA cos θ, θ between B and the area vector (perpendicular to the surface); the sign shows B's component with or against it.
- Faraday's law: |ℰ| = |ΔΦ_B/Δt|; only a changing flux induces an emf.
- Lenz's law: the induced current's field opposes the change in flux.
- Rod on rails, moving ⊥ to its length, B uniform and ⊥ to the rails' plane: ℰ = Bℓv.$v3$, what_students_need_to_understand = $v3$Flux changes through B, A (a growing loop or a sliding rod) or θ (a rotating loop). The induced field opposes the change, not the field:

| Flux through loop | Change | Induced field |
| Up | Increasing | Down |
| Up | Decreasing | Up |
| Down | Increasing | Up |
| Down | Decreasing | Down |$v3$, how_this_becomes_points = $v3$1. Name the original flux direction through the loop and whether its magnitude is increasing or decreasing.
2. Choose the induced field that opposes that change (Lenz's law).
3. Turn the induced field into a current direction with the right-hand rule; get the size from |ℰ| = |ΔΦ_B/Δt|.$v3$, answer_move = $v3$Full credit: (1) The flux through the loop is upward and increasing. (2) Lenz's law: the induced field opposes that increase, so it points downward through the loop. (3) Viewed from above, a downward field inside the loop needs a clockwise induced current.$v3$, common_point_loss = $v3$Weak: “The induced field points upward because the external field points upward.” It skips step 1: it copies the field's direction and never asks whether the flux is increasing or decreasing.$v3$, practice_bridge = $v3$Unit 11's circuit rules treat ℰ like a battery's emf: with resistance R in the loop, the induced current is I = ℰ/R, or Bℓv/R for that rod on rails.$v3$, quick_take = null where subject_key='ap_physics_2' and status='published' and topic_code='12.4' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'adacfd20037bdc087ec86e6081998256';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 12.4'; end if; total := total + n;
if total <> 4 then raise exception 'expected 4, got %', total; end if;
end
$mig$;
