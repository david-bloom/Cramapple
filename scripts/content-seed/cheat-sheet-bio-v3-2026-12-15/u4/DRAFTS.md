# AP Biology Cheat Sheet v3 drafts: u4

DRAFTS FOR REVIEW. Generated from `proposed.json` by `cheat-sheet-v3-tools/drafts_md.py`; do not edit by hand.

## 4.1 Cell Communication

**Know**

```
- Cells communicate by direct contact or by chemical signals sent over a distance.
- A target cell is one with a receptor that binds the signal; cells without that receptor do not respond, however close they are.
```

**Know: mechanism**

```
Delivery sets the reach:

| Mode | Delivery | Reach |
| Direct contact | cell touches cell | adjacent cells only |
| Local (paracrine) | local regulator diffuses through extracellular fluid, broken down or diluted en route | nearby cells |
| Long-distance (e.g. endocrine) | e.g. a hormone carried in the bloodstream | target cells anywhere in the body |
```

**Score: steps**

```
1. Name the signal, the cell that releases it and the target cell(s).
2. Classify the mode by how the signal reaches the target: contact, diffusion through extracellular fluid, or long-distance transport (e.g. the bloodstream).
3. Explain which cells respond by receptor specificity: only cells with a matching receptor.
```

**Score: Weak**

```
Weak: "Both are just cells sending signals to each other." It skips step 2: it never says how each signal travels, so it cannot explain why one reaches distant cells and the other only its neighbors.
```

**Score: Full credit**

```
Full credit: (1) The hormone goes from an endocrine gland to a distant target cell; the local regulator goes from the injured cell to neighboring cells. (2) The hormone travels in the bloodstream (long-distance signaling); the local regulator diffuses through extracellular fluid and is broken down or diluted before it travels far (short-distance, paracrine). (3) In both, only cells with a matching receptor respond; the distance depends on the delivery.
```

**Link**

```
4.2 picks up at the receptor: where it sits depends on whether the ligand can cross the membrane, and binding starts the relay to a response.
```

## 4.2 Introduction to Signal Transduction

**Know**

```
- Reception → transduction → response: a ligand binds the receptor's specific binding domain, the signal is relayed inside the cell, the cell responds.
- Receptors: cell surface (GPCRs in eukaryotes; ligand-gated channels), cytoplasm or nucleus.
- Relays often use phosphorylation cascades and second messengers such as cAMP, which can amplify the signal.
```

**Know: mechanism**

```
| Ligand | Typical receptor | Then |
| Hydrophobic (e.g. steroid): crosses the plasma membrane | cytoplasm or nucleus | for a steroid, the hormone-receptor complex directly affects gene expression |
| Hydrophilic (e.g. peptide): cannot cross | surface, e.g. a GPCR | receptor changes shape, starting an intracellular cascade; ligand stays outside |
```

**Score: steps**

```
1. Decide whether the ligand can cross the plasma membrane (hydrophobic) or not (hydrophilic).
2. Place its receptor: inside the cell (cytoplasm or nucleus) or on the surface.
3. Assign each event to its stage: reception, transduction or response.
```

**Score: Weak**

```
Weak: "The hormone activates a receptor that starts a response." It skips step 1: it never says which hormone can cross the membrane, so it gives no reason for the two receptor locations.
```

**Score: Full credit**

```
Full credit: (1) The steroid is lipid-soluble and diffuses across the phospholipid bilayer; the peptide is hydrophilic and cannot cross. (2) So the steroid binds a receptor in the cytoplasm (or nucleus), and the peptide binds a GPCR on the cell surface. (3) Peptide: reception at the GPCR, transduction by an intracellular cascade (often with cAMP as second messenger), then the response; the hormone never enters. Steroid: reception is binding the intracellular receptor, and the hormone-receptor complex directly changes gene expression, the response.
```

**Link**

```
4.3 changes one component of this relay (a mutation or a drug) and traces what happens to every step after it.
```

## 4.3 Signal Transduction Pathways

**Know**

```
- A pathway's response can change gene expression or protein function, alter the cell's phenotype, or trigger apoptosis.
- A change to any pathway molecule (a mutation) or a chemical that activates or inhibits any component can alter every downstream step.
- Cascades amplify: a small signal can produce a large response.
```

**Know: mechanism**

```
If each step activates the next (an inhibitory link flips the result):

| Changed component | Downstream steps | Response |
| Locked active (mutation or activating chemical) | stay activated, signal or not | on constantly |
| Locked inactive or blocked (mutation or inhibitor) | not activated, even with the signal | absent |
```

**Score: steps**

```
1. Trace the normal pathway order from receptor to response.
2. Locate the changed component and state how its activity changes (locked active, locked inactive, reduced).
3. Carry that change link by link, noting whether each activates or inhibits the next, to the final response; say if it still needs the signal.
```

**Score: Weak**

```
Weak: "The mutation breaks the pathway so it doesn't work anymore." It skips step 2: the kinase is locked active, not off, so the prediction runs the wrong way.
```

**Score: Full credit**

```
Full credit: (1) Normally: signal → receptor → kinase cascade → transcription factor → growth genes on, each step activating the next. (2) The mutant kinase is locked in its active form, whether or not the ligand has bound. (3) It keeps phosphorylating the next component, so the transcription factor stays active and the growth genes are on constantly; the cell gets a "grow" signal independent of outside conditions, which can drive unregulated proliferation.
```

**Link**

```
4.6 shows another route to uncontrolled division: disrupted cell-cycle regulation, such as a failed checkpoint, can lead to cancer.
```

## 4.4 Feedback

**Know**

```
- Negative feedback: the response reduces the stimulus, moving the variable back toward its set point (homeostasis). Most regulatory systems, such as temperature and blood glucose control, use it.
- Positive feedback: the response amplifies the stimulus until a system change occurs, such as childbirth or a blood clot.
```

**Know: mechanism**

```
Classify by the response's effect on the stimulus, not by the example's name:

| Response vs original stimulus | Variable over time | Loop |
| opposes it | returns toward the set point | negative |
| strengthens it | moves further from the start until an endpoint stops the loop | positive |
```

**Score: steps**

```
1. Identify the variable, the stimulus (its change) and the response.
2. State the response's effect on the original stimulus: reduces it or amplifies it.
3. Name the loop from that effect: negative or positive feedback.
```

**Score: Weak**

```
Weak: "Insulin is negative feedback and oxytocin is positive feedback." It skips step 2: the labels are right, but nothing says what each response does to its stimulus, so neither is justified.
```

**Score: Full credit**

```
Full credit: (1) Glucose: stimulus = rising blood glucose; response = insulin release. Labor: stimulus = cervical stretching; response = oxytocin release, stronger contractions. (2) Insulin lowers blood glucose, reducing the stimulus that caused it; stronger contractions stretch the cervix further, amplifying it. (3) Glucose: negative feedback, back toward the set point. Labor: positive feedback, until birth.
```

**Link**

```
4.1 and 4.2 supply the parts of these loops: insulin and oxytocin are signals that act only on target cells with matching receptors.
```

## 4.5 Cell Cycle

**Know**

```
- Interphase: G1 (growth, organelles duplicate), S (DNA replicates into sister chromatids), G2 (protein synthesis, ATP production, centrosome replication).
- Mitosis: prophase (chromosomes condense, spindle forms) → metaphase (align at equator) → anaphase (chromatids separate) → telophase (nuclei reform), often overlapping cytokinesis (cytoplasm divides).
```

**Know: mechanism**

```
Read the phase from the evidence:

| Evidence | Stage |
| DNA not yet replicated | G1, or G0 if the cell has left the cycle |
| DNA and centrosomes doubled, envelope intact, spindle not yet formed | G2 |
| Envelope breaking down, spindle forming | prophase |
| Sister chromatids moving apart | anaphase |
| Cleavage furrow or cell plate | cytokinesis |
```

**Score: steps**

```
1. List the evidence given: DNA content, centrosome number, nuclear envelope, spindle, chromosome position.
2. Use each piece of evidence to rule phases in or out.
3. Name the exact phase (not just "interphase" or "mitosis") with its key event.
```

**Score: Weak**

```
Weak: "The cell is in mitosis because it's getting ready to divide." It skips step 2: an intact envelope with no spindle yet formed means mitosis has not begun; "getting ready to divide" describes G2.
```

**Score: Full credit**

```
Full credit: (1) DNA content and centrosomes are doubled; the nuclear envelope is intact; no spindle fibers have formed. (2) Doubled DNA means S phase is complete, ruling out G1; an intact envelope with no spindle yet means mitosis has not begun (in prophase the envelope breaks down and the spindle assembles). (3) The cell is in G2 of interphase, where centrosome replication, protein synthesis and ATP production prepare it for division.
```

**Link**

```
4.6 adds the checkpoints that decide whether a cell may move from one of these phases to the next.
```

## 4.6 Regulation of Cell Cycle

**Know**

```
- Internal checkpoints regulate progression and can hold the cycle until conditions, such as DNA integrity, are right.
- Cyclin-CDK interactions control progression through the cycle.
- Disruption can lead to cancer (division continues with damaged DNA) or to apoptosis.
- Not tested: specific cyclin-CDK pairs and growth factors.
```

**Know: mechanism**

```
| | Checkpoint works | Checkpoint fails |
| DNA damage | detected; the cycle is held | not acted on; the cycle continues |
| Outcome | repair, or apoptosis if damage is too severe | damaged DNA can be copied and passed to daughter cells |
| Over generations | helps keep damaged DNA from being passed on | mutations can accumulate, which can lead to cancer |
```

**Score: steps**

```
1. State the checkpoint's normal job: detect a problem such as DNA damage and hold the cycle (cyclin-CDK control).
2. State the normal outcome: repair, or apoptosis if the damage is too severe.
3. Explain the failure: division continues and the damage passes to daughter cells, which can lead to cancer.
```

**Score: Weak**

```
Weak: "The checkpoint usually stops the cell cycle, but it's broken so the cell divides too fast." It skips step 3: the failure is division with damaged DNA that daughter cells inherit, not speed.
```

**Score: Full credit**

```
Full credit: (1) Normally the checkpoint detects the DNA damage from S phase and halts the cycle through cyclin-CDK-based control. (2) The cell then has time to repair the damage, or undergoes apoptosis if it is too severe, so the damaged DNA is not passed on. (3) With the mutation the cycle continues: the cell divides despite the damage, daughter cells inherit the mutations, and accumulating damage of this kind can lead to cancer.
```

**Link**

```
6.7 explains how the mutations a failed checkpoint lets through can change proteins and phenotype.
```
