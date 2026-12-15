# AP Biology Unit 7, topics 7.7 to 7.12: checker results (2026-12-15)

Checkers: openai/gpt-6.1-sol (GPT) and moonshotai/kimi-k3.1-pro (Kimi), through `cheat-sheet-v3-tools/check_unit.py`. Raw output: `check_out/` and `kimi_plant_rerun/check_out/`.

## Placeholders
All six published worked examples are the Unit 5 to 8 template ("A free-response prompt asks you to explain an observed biological pattern using <title> ...", weak answer "I would name the biology term and give a general statement."), and all six `practice_bridge` fields are the boilerplate "Practice this topic by doing one focused item ...". The Score cards and Links were built from the CED excerpt (section 10 LOs and EKs) and the published core, steps and point-loss lines. Each is reported as a SOURCE DEFECT (placeholder).

## Controls (planted defects)
| Plant | Topic, field | GPT | Kimi |
| "Cladograms show time ...; trees do not" (swapped) | 7.9 core_idea | caught | caught |
| Prezygotic "after fertilization" | 7.10 mechanism table | caught | caught (rerun) |
| Earliest fossil life "about 4.5 billion years ago" | 7.12 core_idea | caught | caught (rerun) |
| 100 of 1,000,000 written as "0.1%" (should be 0.01%) | 7.8 answer_move | caught | caught |

Kimi returned NO JSON on run_clean_0, run_clean_1 and run_plant_1 in the main run. Its 7.10 and 7.12 plants were rerun in `kimi_plant_rerun/` (2 topics, 2 plants, a copy of the snapshot): the first try (3 topics) gave NO JSON on the planted call, the second (7.10 and 7.12 only) caught both. Kimi's clean verdicts come from the rechecks (every topic was rechecked by Kimi on its final text). The first `kimi_plant_rerun` clean output (7.10 to 7.12, 3 Link findings, arbitrated below) was overwritten when the folder was rerun; its findings are recorded here.

## Real defects found and fixed
- 7.7 (GPT): "In all eukaryotes" made the shared features exceptionless; now "Characteristic of eukaryotes". The subset rule now says "derived" feature, and step 3 "likely". The Link no longer says each feature sits at a node; it is marked "on the branch where it was gained".
- 7.8 (GPT, twice): standing variation was presented as the only route to resistance. Core now "often evolves by selection on heritable variation already present"; the table is headed as that scenario; step 1 is "the heritable variation it acts on"; the Weak line now targets individual adjustment rather than timing.
- 7.9 (GPT): step 3 required a shared derived character the tree may not show; now "the branching pattern and any shared derived character the tree shows". The Link no longer equates every node with complete reproductive isolation.
- 7.10 (GPT): step 1 implied nothing reduces gene flow in sympatric speciation; now "isolation within one range (sympatric)".
- 7.11 (GPT): "persists, then recovers" over-predicted; now "more likely to persist".
- 7.10 Link (GPT and Kimi): "less diverse ecosystems are less resilient" hedged to "tend to be". The CED EK 8.6.A.1 states it without a hedge; the hedge was cheap and both models asked for it.

## Own independent read (after the checker rounds)
- 7.7 Full credit (3) said "inherited", more certain than step 3's "likely": now "most likely inherited".
- 7.9 Full credit put the four-limb character "at the node", inconsistent with the branch wording in the table and the 7.7 Link: now "the node of the four-limbed lineage".
- 7.10 step 2 had lost its verb in a trim: now "Explain how, without gene flow, ...".
- 7.11 Weak and core: "mutations are not created by the environment to order" was loose (GPT suggestion also noted that the environment can cause mutations): core now uses the CED wording "mutations are not directed by environmental pressure" (EK 8.7.A.3), Weak "mutations do not arise because the population needs them".
All of these were rechecked by both models.

## Suggestions left
- 7.9 (GPT): qualify "Trees show time" as "time-calibrated trees". Left: the draft follows CED EK 7.9.A.2 as written; GPT itself calls this a source-level point.
- 7.11 (GPT): the published 7.11 fields address sources of variation, not LO 7.11.A (diversity and resilience). Agreed; reported as a SOURCE DEFECT; the draft follows the CED.
- 7.12 (GPT): drop "This is lower frequency". Already not carried; reported as a SOURCE DEFECT.

## Checker mistakes rejected
- 7.11 Link (Kimi, four rounds; GPT as a "verify" suggestion): says 8.7 is "Disruptions to Ecosystems" and does not cover heterozygote advantage. Rejected: in the fact pack, 8.7 Disruptions in Ecosystems has LO 8.7.A with EK 8.7.A.2 "Heterozygote advantage: heterozygote fitness exceeds either homozygote". The checkers see only the Unit 7 excerpt. Documented disagreement; the biology in the line was accepted by both.
- 7.12 Link (Kimi): endosymbiosis is "2.11, not 2.10". Rejected: in this CED Unit 2 has 10 topics and 2.10 is Origins of Cell Compartmentalization (EK 2.10.A.1, endosymbiosis). Kimi passed 7.12 clean on recheck5.

## Final status per topic
| Topic | GPT (final text) | Kimi (final text) |
| 7.7 | pass (recheck3) | pass (recheck3) |
| 7.8 | pass (recheck2) | pass (recheck2) |
| 7.9 | pass, one suggestion left (recheck3) | pass (recheck3) |
| 7.10 | pass (recheck3) | pass (recheck3) |
| 7.11 | pass, suggestions only (recheck4) | fail on the Link topic number only: documented disagreement above |
| 7.12 | pass, source suggestion (run_clean_1; text unchanged since) | pass (recheck5) |

## What the checkers cannot show
Sources are treated as truth (the CED excerpt is a paraphrase in the fact pack). Facts outside the excerpt (NEW items below) were judged on standard biology only. The checkers saw only the Unit 7 excerpt, so cross-unit Links (2.10, 8.6, 8.7) were checked by me against the fact pack, not by them.

## NEW items (standard biology, not in the sources)
- 7.7 answer_move: "E. coli, a prokaryote, typically lacks them" (linear chromosomes and intron-containing genes; the membrane-bound organelle part is supported by EK 2.10.A.2).
- 7.9 mechanism: "branches can rotate at a node" (implied by the published "branching patterns, not tip order").
- 7.9 answer_move: trout, frog and lizard all share a common ancestor; frog and lizard are four-limbed and the trout is not.
- 7.10 mechanism: barrier examples (different mating times, behaviors or habitats; gametes that cannot fuse; hybrid fails to develop or is sterile). The CED names only pre- and post-zygotic mechanisms.
- 7.12 mechanism: "lab experiments make amino acids from inorganic molecules under early-Earth-like conditions" and "some RNA catalyzes reactions".

## Labelled illustrative numbers
- 7.8 answer_move: 100 of 1,000,000 bacteria carry the resistance allele = 0.01% (100/1,000,000 = 0.0001).
- 7.11 answer_move: population A 1 allele, population B 5 alleles; 20 of 200 plants = 10%.

## WARN lines
None. validate.py final: TOTAL words 770 -> 1440 (+87%), WARN: 0, PROBLEMS: 0. The rise in words is because the placeholder fields were replaced with concrete Score cards and CED Know content.

## Cost
About $1.54 from the cost lines printed, plus four Kimi NO JSON calls whose cost was not printed.

## Parent pass (2026-12-15)
An independent gpt-6.1-sol pass (`parent1`) over 7.7-7.12 found no draft defects (source notes on 7.11 and 7.12 only). The open Kimi finding on the 7.11 Link to 8.7 is rejected: fact pack EK 8.7.A.2 is heterozygote advantage, and the Unit 7 excerpt the checker sees does not include Unit 8. Kimi plants 7.10 and 7.12 were confirmed caught in `kimi_plant_rerun/`. Final words 770 -> 1440 (+87%).
