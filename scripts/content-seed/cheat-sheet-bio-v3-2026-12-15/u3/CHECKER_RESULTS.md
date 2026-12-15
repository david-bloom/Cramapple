# AP Biology Unit 3 (3.1 to 3.5): checker results

Checkers: openai/gpt-6.1-sol (GPT) and moonshotai/kimi-k3.1-pro (Kimi), run through `check_unit.py`. Raw output is in `check_out/`.

## Controls (plants.json)
| Topic | Field | Planted defect | GPT | Kimi |
|---|---|---|---|---|
| 3.2 | core_idea | "Up to the optimum" changed to "Past the optimum" (temperature raises the rate) | caught | caught |
| 3.4 | mechanism table | water splitting replaces electrons lost at photosystem I, not II | caught | caught |
| 3.5 | mechanism table | glycolysis placed in the mitochondrial matrix, not the cytosol | caught | caught |

Both models caught all three plants. Every planted call returned JSON, so no `kimi_plant_rerun/` folder was needed. Kimi returned NO JSON on two clean calls (run_clean_0 for 3.1 to 3.3, and recheck1_clean_2 for 3.4 and 3.5). Those topics were then rechecked in smaller batches, and Kimi returned JSON each time.

## Real defects found and fixed
- 3.1 Link said inhibitors "change the active-site fit", but a competitive inhibitor occupies the site without reshaping it (GPT). Now: "lower activity by altering enzyme structure or occupying the active site."
- 3.2 Know said that conditions outside the optimum *disrupt* hydrogen bonds. That is too absolute: below the optimum, temperature mainly slows collisions (GPT). Now "can disrupt".
- 3.2 table, noncompetitive row said "activity changes", which loses the direction (GPT). Now "enzyme activity reduced", which matches the published wsu ("still reduce activity").
- 3.3 said that breaking the terminal-phosphate bond releases energy. Breaking a bond takes energy; the hydrolysis reaction as a whole releases energy (GPT). The table and Full credit now say "removes the terminal phosphate; the reaction releases energy". The published worked example has the same wording (see source defects).
- 3.3 table presented phosphorylation of the working protein as the only way ATP coupling works (GPT). It is now introduced as "One common coupling route, as in active transport", and step 2 says "(e.g., phosphate transfer)".
- 3.4 Weak: my shortened version had dropped the Calvin-cycle step names that the question ruled out, so the critique no longer matched the quote (GPT). The step names are restored, and the critique now says "lists Calvin-cycle steps the question ruled out".
- 3.4 Link: "same ETC ... with O₂ as the final electron acceptor" needed the condition "eukaryotic aerobic respiration" (both models). Fixed.
- 3.5 table: matrix and inner membrane were not marked as mitochondrial or eukaryotic (GPT). The table is now headed "(eukaryotic cell)" and its sites are labelled mitochondrial.
- 3.5 Full credit said "Low O₂ removes the final electron acceptor" (both models). The question's premise is low oxygen, not none, so it now reads "With too little O₂ as the final electron acceptor, the ETC backs up."
- 3.5 Know exclusion "enzyme names" was blanket, but ATP synthase is required (GPT). It now carries "(ATP synthase is required)".

## Suggestions applied or left
- Applied: 3.2 Link "units where they apply" (pH has no unit) (GPT).
- Left: GPT's notes on source fields (3.2 core/Reference overgeneralizes "outside the optimum ... denaturation"; 3.3 source core and worked example). These are reported below as source issues. The drafts already avoid them.

## Checker mistakes rejected
None. Every defect finding was accepted.

## My independent read (after the checker passes)
- 3.4 Know said "cyanobacteria produced Earth's oxygenated atmosphere" without the source's hedge. It now reads "evidence supports that cyanobacteria oxygenated Earth's atmosphere" (Reference: "Scientific evidence supports that ..."). Rechecked.
- 3.3 Link was reworded to "to support common ancestry" (hedged as in the source). Rechecked.
- 7.7 was considered as the 3.3 Link and rejected: its CED excerpt is eukaryote-only evidence. 7.6 lists biochemical evidence, so the Link points there.

## Final status per topic (both models clean on the final text)
| Topic | Last check of final text | GPT | Kimi |
|---|---|---|---|
| 3.1 | recheck1 | pass | pass |
| 3.2 | recheck2 | pass (source-only suggestion) | pass |
| 3.3 | recheck3 | pass (source-only suggestions) | pass |
| 3.4 | recheck4 | pass | pass |
| 3.5 | recheck2 | pass | pass |

## What the checkers cannot show
They treat the published fields, worked examples, Reference entries and the CED excerpt (a fact-pack paraphrase) as truth. They judge derived statements against general biology only. Neither the render nor the redundancy against the Reference entries was checked by a model.

## WARN lines and totals
No WARN lines. Totals from validate.py: 1057 → 1225 words (+16%). Characters (core, mechanism, steps): 3.1 [326, 318, 198], 3.2 [355, 342, 220], 3.3 [360, 337, 255], 3.4 [355, 338, 301], 3.5 [319, 360, 243].

## Exclusions respected
- 3.3: "Not tested: the Gibbs free energy equation (the concept of energy is required)." No ΔG anywhere.
- 3.4: Calvin-cycle steps, molecule structures and enzyme names beyond ATP synthase, and specific electron-carrier names, are not tested. No RuBP or G3P except inside the quoted Weak answer, as the error.
- 3.5: specific electron-carrier names, intermediates, enzyme names (ATP synthase required) and memorized glycolysis or Krebs steps are not tested. NADH, FADH₂, NAD⁺ and FAD are used because the CED's own EK names them.

## Gateway cost
About $1.28 across all calls (sum of the script's cost lines; the two NO JSON Kimi calls printed no cost).

## Source defects (reported, not edited)
- 3.2 wsu: "This is a recurring experimental context". Unsupported exam-frequency claim. Not carried.
- 3.5 wsu: "A heavily tested energetics topic, often in data and experiment questions." Unsupported exam-frequency claim. Not carried.
- 3.3 core bullet 3: "ATP hydrolysis releases energy in a stepwise sequence where each pathway's product typically becomes the next step's reactant." This conflates ATP hydrolysis with sequential metabolic pathways. Corrected in the draft as a separate statement: "Pathways are sequential: a step's product is typically the next step's reactant."
- 3.3 worked example (point-attaining answer): "breaks the bond to its terminal phosphate group, releasing energy". Breaking a bond takes energy; the hydrolysis reaction as a whole releases energy. Draft wording: "ATP hydrolysis removes the terminal phosphate, an energy-releasing reaction".
- 3.3 wsu bullet 3: "this energy-coupling logic is evidence of the pathways' common ancestry". The evidence is the conservation of the pathways across domains (EK 3.3.B.1), not the coupling logic.
- 3.2 core bullet 2 and the Reference convention "Temperature and pH outside the optimum range" state that any departure from the optimum disrupts hydrogen bonds (core: "denaturation"). Below-optimum temperature mainly slows collisions. The draft hedges this as "can disrupt". The wording follows the CED paraphrase, so this is minor.
- 3.4 worked example (point-attaining answer, minor): "ATP and NADPH diffuse into the stroma". Both are produced on the stromal side of the thylakoid membrane. The draft says "supply ... the Calvin cycle in the stroma".

## Parent pass (2026-12-15)
An independent gpt-6.1-sol pass (`parent1`) over 3.1-3.5 found one draft defect:
- **3.1 Link:** said temperature, pH and inhibitors "lower activity by altering enzyme structure". Now: "3.2 explains how temperature and pH change activity (collision rate, or shape outside the optimum) and how inhibitors bind the active or an allosteric site."
- Recheck: clean on both models (`parentfix1`). The 3.3 energy-input-must-exceed-loss line follows the CED and its Reference entry; GPT noted it as a source-level simplification. Final words 1057 -> 1232 (+17%).
