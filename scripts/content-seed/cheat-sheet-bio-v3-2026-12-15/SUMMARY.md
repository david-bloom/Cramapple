# AP Biology: Cheat Sheet v3 drafts, summary and decisions (2026-12-15)

Status: DRAFTS FOR REVIEW. Nothing has been written to Development or Production. Nothing has been rendered, and no human has read the drafts.

Nine subagents drafted all 60 published AP Biology topics under `docs/product/CHEAT_SHEET_GUIDELINES_2026_11_21.md`. They followed `../cheat-sheet-v3-tools/AGENT_BRIEF.md`, including its AP Biology notes.

**Folders.**
- `u1` (1.1-1.7)
- `u2` (2.1-2.10)
- `u3` (3.1-3.5)
- `u4` (4.1-4.6)
- `u5` (5.1-5.5)
- `u6` (6.1-6.8)
- `u7a` (7.1-7.6)
- `u7b` (7.7-7.12)
- `u8` (8.1-8.7)

Each folder holds `source_snapshot.json`, `proposed.json`, `DRAFTS.md`, `CHECKER_RESULTS.md`, `plants.json` and `check_out/`. Six folders also hold `kimi_plant_rerun/`. The snapshot is a read-only SELECT from Production, taken on 2026-12-15 through the Supabase connector. Each row's md5 is kept for a later apply guard.

**Snapshot check.** The parent recomputed all 60 explainer md5s from the saved text, and all 60 match Production. Reference entries: Unit 1 has 22, Unit 2 has 44, Unit 3 has 29, and Units 4-8 have none. No Biology topic has a hook.

**Placeholder topics: 32 (all of Units 5-8).**
- **Worked example:** every one is the same template. The question reads "A free-response prompt asks you to explain an observed biological pattern using <title>. What should your answer make explicit?" The weak answer reads "I would name the biology term and give a general statement." The strong answer restates the topic's own answer-move and points lines.
- **`practice_bridge`:** every one is the same boilerplate line, "Practice this topic by doing one focused item and checking whether your response includes the content, the evidence, and the point-earning connection for AP Biology Unit n, Topic n.m."
- **Other fields:** they are one-clause stubs.
- **What the drafts do instead:** they build every Score card and Link from the CED excerpt (fact pack section 10). Each card works through a concrete, labelled illustrative case, and every number in it was recomputed.
- **Units 1-4:** every topic has a real, topic-specific worked example. All 13 `practice_bridge` lines in Units 1 and 4 are "return to practice" habit lines, not links, so each draft has a real Link instead.

**Checker input.** The fact pack's exam-wide rules sit in sections 1, 5 and 6, which the excerpt builder does not pick up. They cover the calculator and formula sheet, the task verbs, and chi-square being in scope. They were added to the `ap_biology` subject note in `subjects.py`, together with the list of exclusions and the removed topics. Every checker prompt carries that note.

## What was checked
- **Validator:** 0 problems and 0 WARN lines in all 9 folders.
- **Plants:** 35 planted defects, 3 or 4 per folder.
  - gpt-6.1-sol caught all 35.
  - kimi-k3.1-pro caught 28 in the main runs. The other 7 sat in four planted batches that returned NO JSON (1.1 and 1.3; 5.1 and 5.3; 6.5; 7.10 and 7.12). Each was rerun on a copy in `kimi_plant_rerun/`, and Kimi caught every one. The rerun for u6 covered 6.4 and 6.5, and the parent ran `report` on every rerun folder to confirm.
- **Agent passes:** the agents' two-model passes and their own strict reads found and fixed about 75 real defects. Almost all were rules stated more absolutely than the biology allows:
  - "water–water hydrogen bonds" for every water property;
  - ion movement as concentration only;
  - "only with" conditions in Hardy-Weinberg;
  - "as N rises, growth slows", which is false below K/2 (8.4);
  - cytokinesis listed as a stage of mitosis.
- **Parent pass (gpt-6.1-sol, `parent1`, every topic):** found 5 draft defects. The parent fixed them and applied one suggestion, and both models then rechecked each one clean (`parentfix1`):
  - 2.8: the pumps are now ATP-driven pumps;
  - 3.1: the Link no longer says temperature and pH always lower activity;
  - 5.4: the 1 : 2 : 1 ratio now carries its cross condition;
  - 6.6: "same genome" is now conditional;
  - 8.2: the population declines are now conditional;
  - 2.2: microvilli and cristae are now distinguished (the suggestion).
- **Final status:** every topic's final text is clean on both models except two Kimi findings, which the agents and the parent rejected with reasons:
  - The 1.4 Link: Kimi called 2.4 "Plasma Membranes". It is Membrane Permeability, and LO 2.4.B covers the cell wall.
  - The 7.11 Link to 8.7: EK 8.7.A.2 is heterozygote advantage. Kimi sees only the Unit 7 excerpt.
  - GPT passes both final texts.
- **Parent spot reads with recomputed arithmetic and sequences:**
  - 2.2: SA:V 3 : 1 and 1.5 : 1.
  - 2.7: Ψ = −0.5 MPa, lower than −0.2 MPa, so water moves into the cell.
  - 4.5.
  - 5.3: 1/16, 3/4 and 3/8.
  - 5.4: χ² = 436; 17 map units.
  - 6.1, 6.2, 6.3, 6.4 and 6.7: every transcription and reading frame.
  - 7.3: +30%.
  - 7.4: p 0.60 → 0.30.
  - 7.5: q = 0.40 and χ² = 8.69. df = 2 is right, because the expected counts come from a fixed earlier survey.
  - 8.3: 50/day and 100/day.
  - 8.4: 50/yr and 18/yr.
  - All correct.
- **Scope checks** (grep over every draft):
  - No exam statistics and no exam-frequency claims.
  - No Gibbs equation, Calvin-cycle intermediates, electron-carrier names beyond NADH, FADH₂ and NADPH (the CED names those), primase, or codons memorized beyond AUG. Codons in 6.4 and 6.7 come from a codon table given in the answer.
  - RuBP and G3P appear only in 3.4's Weak line, as the out-of-scope error.
  - None of the removed topics (Fitness, Changes in Signal Transduction Pathways, Chromosomal Inheritance, Extinction) appears as a topic.
  - "Not tested:" lines quote the CED exclusions to scope in 1.4-1.7, 3.3-3.5, 4.6, 6.2, 6.4, 6.7, 6.8 and 8.1.

## Length
| Folder | Topics | Words now | Words drafted | Change |
|---|---:|---:|---:|---:|
| u1 | 7 | 1,603 | 1,669 | +4% |
| u2 | 10 | 2,039 | 2,206 | +8% |
| u3 | 5 | 1,057 | 1,232 | +17% |
| u4 | 6 | 1,207 | 1,551 | +29% |
| u5 | 5 | 628 | 1,332 | +112% |
| u6 | 8 | 1,044 | 1,909 | +83% |
| u7a | 6 | 767 | 1,566 | +104% |
| u7b | 6 | 770 | 1,440 | +87% |
| u8 | 7 | 886 | 1,872 | +111% |
| **Total** | **60** | **10,001** | **14,777** | **+48%** |

Units 1-4 grew 13% (5,906 → 6,658). Units 5-8 grew 98% (4,095 → 8,119). Their published fields are placeholders, and they have no Reference entries, so Know now carries the CED's Essential Knowledge and Score works a real case.

## Source defects in published fields (report only; never edited in Production)
**Placeholders (Units 5-8, 32 topics):** the template worked example and the boilerplate `practice_bridge` described above, one of each per topic.

**Exam-frequency claims, not carried:**
- 1.4 wsu: "AP Biology often rewards structure-function reasoning"
- 2.7 wsu: "a common AP context"
- 3.2 wsu: "a recurring experimental context"
- 3.5 wsu: "A heavily tested energetics topic"
- 4.3 wsu: "AP questions reward mechanistic explanations"
- 5.3 wsu: "a common quantitative and reasoning context"
- 7.2 wsu: "one of the most important AP Biology reasoning patterns"
- 7.5 wsu: "a high-yield quantitative topic"
- 7.12 wsu: "This is lower frequency"
- 8.7 wsu: "AP ecology questions often ask"

**Science errors:**
- **1.6 worked example (strong):** says the strands "must be oriented oppositely to be synthesizable" because nucleotides are added at the 3′ end. 3′-end addition sets the direction of synthesis; the antiparallel helix is a separate structural fact.
- **Unit 1 Reference entry "Properties from hydrogen bonds between adjacent water molecules":** calls adhesion a result of hydrogen bonds between water molecules. Adhesion is attraction between water and another substance. Fact pack EK 1.1.A.2 is worded the same way.
- **3.3 core, bullet 3:** "ATP hydrolysis releases energy in a stepwise sequence where each pathway's product typically becomes the next step's reactant" runs two ideas together.
- **3.3 worked example:** says breaking the terminal phosphate bond releases energy. The hydrolysis reaction as a whole releases energy.
- **3.3 wsu:** presents the energy-coupling logic as evidence of common ancestry. The evidence is that the pathways are conserved across the three domains (EK 3.3.B.1).
- **4.6 worked example (strong):** says "cyclin-CDK activity detects DNA damage". Checkpoint machinery senses the damage and regulates cyclin-CDK. It also says damaged DNA is "never passed on", which overstates it.
- **4.4 wsu:** positive feedback is "reserved for processes that must reach a specific conclusion quickly". This over-claims; the CED says it amplifies until a system change occurs.

**Imprecise or over-absolute:**
- 1.1 core: hydrogen bonds with charged solutes; water's attraction to ions is ion–dipole.
- 1.3 core: "Macromolecules are polymers"; lipids are generally not polymers.
- 1.4 wsu: "branched glycogen and starch"; starch also includes unbranched amylose.
- 2.1 wsu: lists "nucleus" as part of the endomembrane system; the CED says nuclear envelope.
- 2.3 Reference "Orientation of embedded protein regions": too narrow.
- Concentration-only gradients for ions: 2.5 core, 2.6 core and wsu, and the Facilitated diffusion Reference entry.
- 2.7 answer move and the Reference "Direction of osmosis": no equal-pressure-potential condition.
- 2.10 core and worked example: the outer membrane from the host vesicle is a simplification.
- 3.2 core and its Reference: any departure from the optimum denatures.
- 3.4 worked example: "ATP and NADPH diffuse into the stroma".
- 4.2 step 3: universal hydrophobic-ligand rule.
- 4.5 core: G1 "growth"; the CED says organelles and cytosol duplicate.
- 5.4 wsu: names polygenic traits, which are not in the 5.4 CED.
- 5.4 core: omits linkage, pleiotropy and organelle inheritance.
- 8.1 core: "developmental" responses, which are not in the CED.

**Scope mismatch:** the 7.11 core, wsu, hp, am and cpl fields are about sources of variation (mutation, recombination). CED LO 7.11.A is how genetic diversity affects resilience. The draft follows the CED.

**Fact-pack paraphrase notes** (not Production fields; check them against the CED PDF before any rubric quotes them):
- EK 1.1.A.2: adhesion.
- EK 5.3.A.1: blurs segregation with independent assortment.
- EK 5.4.A.2: lists haplodiploidy among sex-chromosome examples.
- EK 6.3.A.1: says "tRNA binds amino acids via anticodon-codon pairing".
- EK 6.7.C.1: groups transposition under horizontal gene transfer. The draft follows the CED.
- EK 7.4.B.1: gene flow "prevents" divergence.
- EK 8.2.D.1: "chemosynthesis (anaerobic)".
- EK 8.4.A.2: says density limits "produce logistic growth".
- Topic 8.4's title is "Effect of Density of Populations" in section 4 (and in Production), but "on Populations" in section 10.

## Decisions for David
1. **Units 5-8 Score cards (32 topics).** Production has no real worked example for any of them, so every Weak and Full-credit line there is newly written on a labelled illustrative case. Approve these as the published examples, or commission real worked examples first and redraft Score against them? This is the largest call in the subject: about half the sheet.
2. **7.11 scope.** Published 7.11 teaches sources of variation, while the CED topic is genetic diversity and resilience. The draft follows the CED. Approve it, or keep the published framing?
3. **4.6 worked example.** It is scientifically wrong ("cyclin-CDK activity detects DNA damage"). The draft avoids the error, but the published worked example stays wrong until it is replaced.
4. **8.4 title.** Keep the Production title "Effect of Density of Populations", or change it to "on"? The fact pack has both.
5. **Centrosome replication.** The CED and the published fields put it in G2. In standard biology it starts in S and finishes by the end of G2. The draft follows the CED.
6. **NEW standard facts used** (each is listed in its folder's report):
   - chi-square critical values 3.84 (df 1), 5.99 (df 2) and 7.81 (df 3);
   - Simpson's index D = 1 − Σ(n/N)² (8.5);
   - the 9 : 3 : 3 : 1 and test-cross ratios (5.3);
   - 1% ≈ 1 map unit (5.4);
   - the (K − N)/K table (8.4);
   - the +/−/0 interaction table (8.5);
   - codon tables given inside answers (6.4, 6.7).
   - No "10% rule" was used.
7. **Labelled illustrative content**, each opened with a label and recomputed:
   - 5.1: a 2n = 8 cell.
   - 5.3: AaBb × Aabb.
   - 5.4: a test cross of 1,000 (420/410/90/80).
   - 6.1: 30% A.
   - 6.2, 6.3, 6.4 and 6.7: short template sequences.
   - 6.8: gel bands at 500, 200 and 650 bp.
   - 7.3: seed mass 2.0 → 2.6 g.
   - 7.4: beetle genotype counts.
   - 7.5: 16% bb, observed 50/36/14.
   - 7.6: 98% vs 85% identity.
   - 7.8: 100 of 1,000,000.
   - 7.11: 1 vs 5 alleles.
   - 8.3: B = 75, D = 25, N = 500.
   - 8.4: rₘₐₓ = 0.2, K = 1,000.
   - Scenarios without numbers: 5.5, 6.5, 6.6, 7.1, 7.2, 7.9, 7.10, 8.1, 8.2, 8.5, 8.6, 8.7.
8. **The source defects above.** They need content fixes in Production in a later, approved session.

## Gateway cost
About $13.6 in total, about $0.23 per topic, above the $0.10-0.15 guide:
- agents about $12.81 (u1 $1.53, u2 $1.99, u3 $1.28, u4 $1.01, u5 $1.21, u6 $1.67, u7a $1.14, u7b $1.54, u8 $1.44);
- parent pass and rechecks about $0.77.

Kimi is about 80% of it. The placeholder units needed new Score cards and more recheck rounds. Kimi NO JSON calls printed no cost, so the true total is a little higher.

## Not done
- No Development rehearsal, no apply, no rollback snapshot. Each needs the per-subject APPROVAL record.
- No render check in the app.
- No human read.


## Fixes applied (2026-12-16, APPROVAL-0308)
The worked-example and Reference defects in this subject that were still live were fixed in Development and Production; see `scripts/content-seed/source-defect-remediation-2026-12-16/README.md` for the per-subject list and what was left unchanged.

## Placeholder worked examples replaced (2026-12-16, APPROVAL-0309)
The placeholder worked examples reported above now carry authored worked examples, built from each topic's v3 illustrative case and applied to Development and Production. Evidence: `../worked-examples-bio-ab-2026-12-16/`.

## 6.3 cap wording (2026-12-16, APPROVAL-0313)

"5′ GTP cap" is now "5′ cap" in 6.3's core idea, point-earner and worked example. Biology v3 aggregate `80772701` → `cee7766a`. See `../biology-6-3-cap-wording-2026-12-16/`.
