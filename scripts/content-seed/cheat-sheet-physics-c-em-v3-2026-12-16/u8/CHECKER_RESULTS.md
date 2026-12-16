# Checker results: AP Physics C: E&M, Unit 8 (8.1 to 8.6)

Models: openai/gpt-6.1-sol and moonshotai/kimi-k3.1-pro, through `check_unit.py`. Gateway cost from the script lines: about $1.79 in all (run, one Kimi rerun after a NO JSON batch, recheck1 to recheck4). The cost of the failed Kimi `run_clean_1` call is not printed.

## Controls (plants.json)
| Topic | Field | Plant | GPT | Kimi |
| 8.1 | core_idea | CED scope narrowed to "four or fewer point charges; larger systems are never analyzed" (drops "charged objects or systems" and the high-symmetry allowance) | caught | caught |
| 8.3 | mechanism table | doubling r from a point charge gives × ½ instead of × ¼ | caught | caught |
| 8.5 | mechanism table | flux against the normal (180°) given as +EA instead of −EA | caught | caught |
| 8.6 | answer_move | cylindrical-shell field "falling off as 1/r²" instead of 1/r | caught | caught |

The 8.5 plant was repointed after the table's "outward normal" became "normal" (the text changed, the planted error did not). Both models caught all four plants. Kimi flagged nothing in any clean pass, so its clean passes are a weak signal; GPT was the strict reviewer here.

## Real defects found and fixed
- 8.1 core: "add by components, never as magnitudes" was too absolute (magnitudes add for same-direction forces); now "add as vectors, by components", and the table carries the special cases.
- 8.1 Full credit: the force magnitudes appeared without the Coulomb-law setup, and the charges were never stated. It now states the charges and positions and shows the equation and substitution for both F_A and F_B.
- 8.1 Link: "the same pairs" implied only the pairs with q₀; now "every distinct pair in the system (three pairs for three charges)".
- 8.2 Weak: "ρ = σ/thickness" is a valid equivalent slab model, so it did not show an error. It now uses the published wrong equation, Q = σ × thickness × area.
- 8.2 Link: q_enc = σ(2πR₁l) needed the condition that the Gaussian cylinder encloses length l of the shell.
- 8.3: E = kQ/r² written as a magnitude with a signed Q; now E = k|Q|/r² (also in Full credit), and the Link uses dE = k|dq|/r². The scaling table needed "one point source Q; change one thing at a time".
- 8.4 table: the surviving components hold only for uniform charge; the intro now says "Uniform charge". Full credit now shows the integral, E = ∫kx dq/(x² + R²)^(3/2), before the closed form.
- 8.5: converting an angle from the plane (θ = 90° − α) holds only when E crosses on the normal's side. This condition is now stated in Know and in step 2. Link: size independence needs the same enclosed charge.
- 8.6 (most important): "q_enc uses the object's own radius, not the Gaussian r" was over-general (inside a uniform volume charge q_enc does depend on r). It now reads "q_enc is the charge inside: outside a shell, its own R₁ and σ (not r); inside a uniform ρ, the part within r". Step 3 now says "the charge actually inside the surface". Link: 12.4 restricted to steady currents.
- 8.6 Full credit: the symbolic solve and the numerical substitution are now shown as separate steps.

## Own strict read (after the checker rounds)
- 8.5 table said "outward normal" for an open surface; now "normal" (with "outward for a closed surface" in Know and step 1). Rechecked.
- 8.1 core: two bullets both said "force is a vector"; the first now names Coulomb's law as giving the magnitude only. Rechecked.
- Every number recomputed: 8.1 9.99 × 10⁻⁵, 5.62 × 10⁻⁵, 1.15 × 10⁻⁴ N (weak 1.56 × 10⁻⁴); 8.2 3.30 × 10⁻¹¹ C; 8.3 899 N/C, 1.80 × 10⁻³ N; 8.4 0.5 m, 0.8, 172.6 N/C (weak 337); 8.5 50 N·m²/C (weak 86.6); 8.6 150.7 N/C (weak 452). All agree with the published worked examples.

## Checker findings rejected (documented disagreements)
- GPT, 8.1, 8.4 and 8.6 core: "quote the boundary statement exactly, in full". 8.1 and 8.6 quote verbatim CED fragments covering the whole scope ("four or fewer interacting charged objects or systems" plus the high-symmetry clause; "point charges and charge distributions that have spherical, cylindrical, or planar symmetry"), under "Only expected:", as the brief directs. 8.4 lists all five geometries, "part of a semicircular arc" included, in a shortened but scope-exact form. The full sentence does not fit the 360-character cap (tried: 376). GPT itself says the scope is preserved.
- GPT, 8.5 and 8.6 Full credit: "equation, substitution and evaluation collapsed into one equality chain". Each stage is visible in the chain (formula = substituted values = result). The scoring advice is about not integrating and substituting limits in one step. 8.6 now separates the symbolic solve from the substitution, and the 8.5 chain has no integral. Left as is.
- Source suggestions GPT raised (8.1 am prohibition, 8.1 strong "partially work against", 8.2 core "never read off directly", 8.4 am "only attempt", 8.5 core complementary-angle rule, 8.6 "never the Gaussian radius"): the drafts avoid all of them. They are reported as source defects.

## Final status per topic
| Topic | GPT | Kimi | Last check |
| 8.1 | clean (suggestions only) | clean | recheck4 |
| 8.2 | clean (suggestion only) | clean | recheck1 |
| 8.3 | clean | clean | recheck2 |
| 8.4 | one documented disagreement (verbatim boundary quote) | clean | recheck1 |
| 8.5 | one documented disagreement (equality chain) | clean | recheck2 |
| 8.6 | two documented disagreements (verbatim quote, equality chain) | clean | recheck2 |
Every topic's final text was checked by both models; no topic was edited after its last check.

## What the checkers cannot show
They treat the published fields and the CED excerpt as truth, and they judge derived facts (the symmetry table in 8.4, the pillbox row in 8.6) on standard physics only. Kimi's clean passes flagged nothing, so the clean verdicts rest mostly on GPT and on the author's own read.

## WARN lines left (15, all accepted notation)
Underscores in Φ_E (8.5, 8.6), q_enc (8.2 Link, 8.6), I_enc (8.6 Link) and F_A, F_B (8.1 Full credit), and the exponent ^(3/2) in 8.4 Full credit. All are listed as accepted WARNs in the E&M subject notes.

## Word totals (validate.py)
1802 -> 1634 words (−9%); per topic 8.1 268→297, 8.2 275→262, 8.3 258→268, 8.4 338→278, 8.5 293→261, 8.6 370→268. WARN: 15, PROBLEMS: 0.
