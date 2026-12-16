do $mig$
declare n int; total int := 0;
begin
update app.topic_explainers set core_idea = $v3$- Law of reflection: θᵢ = θᵣ, both measured from the normal (the line perpendicular to the surface where the ray strikes).
- A ray is a straight line perpendicular to the wavefront, in the direction the wave travels.
- Rays model light only where its wave nature can be neglected; interference and diffraction need the wave model (Unit 14).$v3$, what_students_need_to_understand = $v3$Each small patch of a surface reflects about its own local normal; the surface decides how those normals vary.

| Surface | Local normal across the lit area | Reflection |
| Smooth | approximately constant | specular: reflects uniformly |
| Rough | varies | diffuse: scattered in many directions |$v3$, how_this_becomes_points = $v3$1. Draw the normal at the point where the ray strikes.
2. Measure the incident angle from the normal; if an angle is given from the surface, convert it (90° minus that angle).
3. Draw the reflected ray on the other side of the normal with θᵣ = θᵢ.$v3$, answer_move = $v3$Full credit: (1) Draw the normal at the point of incidence. (2) The given 30° is measured from the normal, so θᵢ = 30° (an angle of 30° from the surface would instead give θᵢ = 90° − 30° = 60°). (3) θᵣ = θᵢ = 30° from the normal, on the opposite side of it.$v3$, common_point_loss = $v3$Weak: “The reflected ray is 60° from the normal because 30° was measured from the surface.” It breaks step 2: the 30° was already measured from the normal, so converting it is wrong.$v3$, practice_bridge = $v3$13.2 applies θᵢ = θᵣ to curved mirrors: each principal ray reflects by this law, which is why rays parallel to the axis of a concave mirror meet at its focal point.$v3$, quick_take = null where subject_key='ap_physics_2' and status='published' and topic_code='13.1' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '2cb6ee921d635f6b1f4963c6841c3997';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 13.1'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Scope: plane, convex spherical and concave spherical mirrors only.
- Real image: reflected rays from a point actually meet. Virtual image: they only appear to diverge from a point.
- 1/sᵢ + 1/sₒ = 1/f, with signed distances; |M| = |hᵢ/hₒ| = |sᵢ/sₒ|.
- Spherical: the focal point is about midway between the mirror and its center of curvature.$v3$, what_students_need_to_understand = $v3$| Mirror | Rays parallel to the axis, after reflecting | Focal point |
| Concave (converging) | meet at a common point | in front of the mirror |
| Convex (diverging) | spread as if from a common point | behind the mirror |
| Plane | stay parallel | at infinity |$v3$, how_this_becomes_points = $v3$1. Trace reflected rays from an object point (spherical: parallel to the axis, through or toward the focal point, through or toward the center of curvature).
2. Reflected rays meet: real image; only backward extensions meet: virtual.
3. Locate and size it: plane by symmetry; spherical by 1/sᵢ + 1/sₒ = 1/f and |M|.$v3$, answer_move = $v3$Full credit: (1) Rays from the face reflect off the plane mirror and spread toward the eye; extended backward, they appear to come from a point behind the mirror. (2) The reflected rays never actually meet behind the mirror, so the image is virtual; visibility does not decide it. (3) The image is as far behind the mirror as the face is in front, so |M| = |sᵢ/sₒ| = 1.$v3$, common_point_loss = $v3$Weak: “Visible images are real images, so the plane-mirror image is real.” It breaks step 2: it decides by visibility, not by whether the reflected rays actually meet.$v3$, practice_bridge = $v3$13.4 uses the same equation, |M| and real-versus-virtual test for lenses, but with refracted rays, so a lens forms its real image on the far (transmitted) side.$v3$, quick_take = null where subject_key='ap_physics_2' and status='published' and topic_code='13.2' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'b006203aa38d643bbcd7670884a3ff6b';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 13.2'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Refraction: a ray changes direction at a boundary because light's speed changes there.
- n = c/v: a larger index means slower light in that medium.
- Snell's law: n₁ sin θ₁ = n₂ sin θ₂, both angles from the normal.
- Critical angle: θc = sin⁻¹(n₂/n₁), only when n₁ > n₂.$v3$, what_students_need_to_understand = $v3$| Ray travels | Bends | Total internal reflection |
| lower n into higher n | toward the normal | cannot occur |
| higher n into lower n | away from the normal | when θ₁ exceeds θc |
| along the normal | not refracted | no |

At exactly θc the refracted ray travels along the surface (90°); beyond θc all light reflects and none is transmitted.$v3$, how_this_becomes_points = $v3$1. Compare n₁ and n₂ to predict toward or away from the normal.
2. Going from higher to lower n, find θc = sin⁻¹(n₂/n₁) and compare θ₁ with it.
3. If θ₁ > θc, state total internal reflection (no transmitted ray); otherwise apply Snell's law, angles from the normal.$v3$, answer_move = $v3$Full credit: (Illustrative numbers, chosen for this model answer: n₁ = 1.50 glass, n₂ = 1.00 air, θ₁ = 50°.) (1) Glass to air is higher to lower n, so total internal reflection is possible. (2) θc = sin⁻¹(1.00/1.50) ≈ 41.8°. (3) 50° > 41.8°, so total internal reflection occurs: no ray enters the air; the light reflects back into the glass.$v3$, common_point_loss = $v3$Weak: “The ray bends into the air but makes a larger angle with the normal.” It skips step 2: away from the normal is right for glass to air, but it never compares θ₁ with θc.$v3$, practice_bridge = $v3$14.3 explains the speed change behind n = c/v: at a boundary the frequency stays the same while the wave's speed and wavelength change.$v3$, quick_take = null where subject_key='ap_physics_2' and status='published' and topic_code='13.3' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = 'bef8a21b74804f327c25cd8cc5361758';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 13.3'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Convex (converging) lens: rays parallel to the axis refract to meet at the focal point on the transmitted side.
- Concave (diverging) lens: they diverge as if from the focal point on the incident side.
- A lens has a focal point on each side.
- Thin-lens equation 1/sᵢ + 1/sₒ = 1/f (signed distances) and |M| = |hᵢ/hₒ| = |sᵢ/sₒ|, as for mirrors.$v3$, what_students_need_to_understand = $v3$Real versus virtual is decided the same way for both optics: by whether the rays actually meet.

| | Mirror | Lens |
| Rays | reflect, stay on the incident side | refract, pass through |
| Real image | in front of the mirror | on the transmitted side |
| Virtual image | appears behind the mirror | appears on the incident side |$v3$, how_this_becomes_points = $v3$1. Trace principal rays through the lens: parallel to the axis, through the center, through (or toward) a focal point.
2. If the refracted rays meet, the image is real; if only their backward extensions meet, it is virtual.
3. With numbers, use 1/sᵢ + 1/sₒ = 1/f and |M| = |sᵢ/sₒ| for location and size.$v3$, answer_move = $v3$Full credit: (Illustrative numbers, chosen for this model answer: f = 10 cm, sₒ = 15 cm, real-image distances positive.) (1) The ray parallel to the axis refracts through the far focal point; the ray through the center goes straight; they cross on the far side. (2) The refracted rays actually meet, so the image is real. (3) 1/sᵢ = 1/10 − 1/15 = 1/30, sᵢ = 30 cm; |M| = 30/15 = 2, twice the object's size.$v3$, common_point_loss = $v3$Weak: “It is virtual because lenses bend rays and the image is not on the object side.” It breaks step 2: it decides by the type of optic and the side, not by whether the refracted rays meet.$v3$, practice_bridge = $v3$14.7 shows where this ray model stops: when an opening is close in size to the wavelength, light spreads by diffraction, and the ray model alone is insufficient.$v3$, quick_take = null where subject_key='ap_physics_2' and status='published' and topic_code='13.4' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '734973951e5fa02e717bc67bb37f62fd';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 13.4'; end if; total := total + n;
if total <> 4 then raise exception 'expected 4, got %', total; end if;
end
$mig$;
