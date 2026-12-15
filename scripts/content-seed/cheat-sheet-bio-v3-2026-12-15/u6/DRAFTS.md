# AP Biology Cheat Sheet v3 drafts: u6

DRAFTS FOR REVIEW. Generated from `proposed.json` by `cheat-sheet-v3-tools/drafts_md.py`; do not edit by hand.

## 6.1 DNA and RNA Structure

**Know**

```
- Prokaryotes: a circular chromosome. Eukaryotes: multiple linear chromosomes condensed with histones. Both can carry plasmids.
- Purines (A, G) pair with pyrimidines (C, T, U): A–T (A–U in RNA), G–C.
- DNA: deoxyribose, T, double-stranded, antiparallel. RNA: ribose, U, usually single-stranded.
```

**Know: mechanism**

```
| Structure | What it makes possible |
| Base order | stores the hereditary information |
| Complementary pairing | each strand specifies its partner, so copying is accurate |
| 5′ and 3′ ends | strands are read and built in a set direction |
```

**Score: steps**

```
1. Apply the pairing rule: A with T (U in RNA), G with C.
2. Use it to get the partner: a complementary strand, or base percentages in double-stranded DNA.
3. Connect the result to function: base order stores information; pairing lets each strand template the other.
```

**Score: Weak**

```
Weak: “DNA is the hereditary material because it stores genetic information.” It skips step 3: it never says how base order stores the information or how pairing lets it be copied.
```

**Score: Full credit**

```
Full credit: (Illustrative numbers, chosen for this model answer.) (1) In double-stranded DNA, A pairs with T and G with C, so A = T and G = C. (2) If A is 30%, T is 30%, so G + C = 40% and G = C = 20%. (3) Because each base specifies its partner, either strand is a template for the other, so the base order (the information) is copied accurately.
```

**Link**

```
6.2 uses this pairing: each parental strand templates a new partner strand in semiconservative replication.
```

## 6.2 DNA Replication

**Know**

```
- Semiconservative: each new DNA molecule has one parental (template) strand and one new strand.
- New strands grow only 5′→3′, so at each fork one strand is made continuously (leading) and the other in fragments (lagging).
- Not tested: enzymes or steps beyond helicase, topoisomerase, DNA polymerase, ligase and RNA polymerase.
```

**Know: mechanism**

```
| Enzyme | Job at the replication fork |
| Helicase | unwinds the double helix |
| Topoisomerase | relaxes supercoiling ahead of the fork |
| DNA polymerase | adds nucleotides 5′→3′; needs an RNA primer to start |
| Ligase | joins the lagging-strand fragments |
```

**Score: steps**

```
1. Use each parental strand as a template: A pairs with T, G with C.
2. Write the new strand antiparallel to the template, built 5′→3′.
3. Name the enzyme the question targets and the consequence if it fails.
```

**Score: Weak**

```
Weak: “DNA unzips and copies itself.” It skips step 1: it never says each old strand is a template for a complementary new strand.
```

**Score: Full credit**

```
Full credit: (Illustrative sequence.) (1) The parental strand 3′-TACGGA-5′ is the template; each new base pairs with its partner (A–T, G–C). (2) The new strand is 5′-ATGCCT-3′, antiparallel and built 5′→3′; the daughter molecule keeps the template strand (semiconservative). (3) If ligase is blocked, lagging-strand fragments stay unjoined, so that new strand is not continuous.
```

**Link**

```
6.7: a pairing error during replication that is not repaired becomes a mutation, a source of variation.
```

## 6.3 Transcription and RNA Processing

**Know**

```
- RNA polymerase reads one DNA template strand 3′→5′ and builds mRNA 5′→3′ (A in DNA pairs with U in RNA).
- mRNA carries the information to the ribosome; tRNA brings amino acids (anticodon pairs with codon); rRNA is part of the ribosome.
- Eukaryotic mRNA is processed: 5′ GTP cap, poly-A tail, introns removed and exons spliced.
```

**Know: mechanism**

```
| Sequence | Relation to the mRNA |
| Template strand | complementary and antiparallel; read 3′→5′ |
| Non-template (coding) strand | same as the RNA transcript, with T in place of U |
| Mature eukaryotic mRNA | exons joined, plus cap and tail; alternative splicing joins exons in different combinations, so one gene can give several mRNAs |
```

**Score: steps**

```
1. Find the template strand and read it 3′→5′.
2. Write the mRNA 5′→3′ by pairing: A→U, T→A, G→C, C→G.
3. In a eukaryote, apply processing: cap, poly-A tail, and, where introns are present, introns out and exons joined.
```

**Score: Weak**

```
Weak: “The whole transcript, introns included, goes to the ribosome and is translated.” It skips step 3: in eukaryotes, introns are removed and exons spliced before the mRNA is translated.
```

**Score: Full credit**

```
Full credit: (Illustrative sequence.) (1) The template strand is 3′-TACGCATTT-5′, read 3′→5′ by RNA polymerase. (2) The mRNA is 5′-AUGCGUAAA-3′. (3) In a eukaryote, the transcript gets a 5′ GTP cap and a poly-A tail, and any introns are excised and exons spliced, so only exon sequence is translated.
```

**Link**

```
7.7 lists intron-containing genes, the ones this processing acts on, among the shared features that support eukaryotic common ancestry.
```

## 6.4 Translation

**Know**

```
- Ribosomes translate in the cytoplasm (also rough ER in eukaryotes); prokaryotes translate during transcription.
- Initiation at AUG (methionine) → elongation by triplet codons → termination at a stop codon.
- The code is redundant and nearly universal: evidence of common ancestry.
- Not tested: translation-factor details; memorizing codons other than AUG.
```

**Know: mechanism**

```
| Molecule | Role |
| mRNA codon (3 bases) | specifies one amino acid, or stop |
| tRNA | anticodon pairs with the codon; delivers that amino acid |
| Ribosome (with rRNA) | holds mRNA and tRNAs; links the amino acids |

Retroviruses run part of the flow backward: reverse transcriptase makes DNA from viral RNA, and it integrates into the host genome.
```

**Score: steps**

```
1. Get the mRNA; if given the DNA template, transcribe it first.
2. Start at AUG, then read non-overlapping triplets 5′→3′ in frame.
3. Use the codon table for each codon until a stop codon.
```

**Score: Weak**

```
Weak: “The codons are TAC, AAG, CCG, ATT.” It skips step 1: it reads the DNA template as codons instead of transcribing it to mRNA first.
```

**Score: Full credit**

```
Full credit: (Illustrative sequence; codon table given: AUG = Met, UUC = Phe, GGC = Gly, UAA = stop.) (1) Template 3′-TACAAGCCGATT-5′ → mRNA 5′-AUGUUCGGCUAA-3′. (2) From AUG: AUG | UUC | GGC | UAA. (3) Met–Phe–Gly, then stop; each tRNA anticodon pairs with its codon on the ribosome and delivers the amino acid.
```

**Link**

```
6.7 changes one base in a sequence like this and follows the new codon to the amino acid and the protein.
```

## 6.5 Regulation of Gene Expression

**Know**

```
- Regulatory DNA sequences interact with regulatory proteins; genes may be constitutive or inducible.
- Prokaryotes: some genes grouped in inducible or repressible operons. Eukaryotes: groups of genes share transcription factors.
- Epigenetic changes (reversible DNA or histone changes) affect expression.
- Tissue-specific expression drives differentiation.
```

**Know: mechanism**

```
Operons controlled by a repressor:

| Operon | Without the signal | With the signal molecule |
| Inducible | repressor bound to the operator: genes off | inducer inactivates the repressor: genes transcribed |
| Repressible | repressor inactive: genes transcribed | corepressor activates the repressor: genes off |
```

**Score: steps**

```
1. Identify the control point: regulatory sequence and protein, operon, epigenetic mark or transcription factor.
2. Say how the signal or regulator changes that step (binding, processing, translation or protein activity).
3. State the effect on the amount or activity of the gene product.
```

**Score: Weak**

```
Weak: “The genes turn on when the sugar is present.” It skips step 2: no repressor, inducer or change in binding, so no mechanism.
```

**Score: Full credit**

```
Full credit: (Illustrative inducible operon.) (1) A repressor bound to the operator keeps RNA polymerase from transcribing the operon's genes. (2) The sugar acts as the inducer: it binds the repressor, which releases the operator. (3) RNA polymerase transcribes the genes, so their mRNA and then enzyme levels rise; when the sugar is used up, the repressor binds again and expression falls.
```

**Link**

```
6.6 shows the eukaryotic version: transcription factors binding promoters and enhancers give each cell type its own set of proteins.
```

## 6.6 Gene Expression and Cell Specialization

**Know**

```
- Transcription factors bind promoter or enhancer sequences; RNA polymerase then starts transcription at the promoter.
- Negative regulators inhibit expression by blocking transcription.
- Certain small RNAs regulate expression.
- Cells of one organism generally share a genome; differential expression gives each cell type different products and functions.
```

**Know: mechanism**

```
Same gene, different cells:

| In this cell | Gene transcribed? |
| Needed transcription factors present and active, gene not repressed | transcribed |
| Needed transcription factors absent | little or no transcription |
| Negative regulator bound | transcription blocked or reduced |
```

**Score: steps**

```
1. For cells that share a genome, state that their DNA is the same.
2. Name the regulators that differ and the genes they switch on or off.
3. Connect the different set of proteins to the different cell function.
```

**Score: Weak**

```
Weak: “Muscle cells contract because they have muscle genes and nerve cells don't.” It skips step 1: both cells carry the same genes; they differ in which genes are expressed.
```

**Score: Full credit**

```
Full credit: (Illustrative cells.) (1) A muscle cell and a nerve cell from one person have the same genome. (2) Transcription factors present in the muscle cell bind the promoters and enhancers of contractile-protein genes, so RNA polymerase transcribes them; in the nerve cell those factors are absent, so the genes stay silent. (3) Only the muscle cell makes these muscle-specific proteins, so only it can contract as muscle does.
```

**Link**

```
5.5 applies the same logic to the environment: one genotype can give different phenotypes when conditions change which genes are expressed.
```

## 6.7 Mutations

**Know**

```
- Causes: replication or repair errors, radiation, reactive chemicals; a source of variation.
- Nondisjunction → aneuploidy; changes in chromosome number or structure can cause disorders.
- Horizontal gene transfer (transformation, transduction, conjugation, transposition) and viral recombination add variation.
- Not tested: specific mutations or disorders.
```

**Know: mechanism**

```
| Change in a coding sequence | Effect on the protein |
| Substitution, silent | same amino acid (redundant code) |
| Substitution, missense | one amino acid changed |
| Substitution, nonsense | premature stop: shortened protein |
| Insertion or deletion of 1 or 2 bases (frameshift) | reading frame shifts: later codons generally change |
```

**Score: steps**

```
1. Compare the original and mutant sequences (DNA or mRNA), codon by codon.
2. Read the changed codons with the codon table and classify the mutation.
3. Trace the effect on protein structure and function (or on expression, for a regulatory change), then phenotype.
```

**Score: Weak**

```
Weak: “Mutant A has a substitution, so the protein is different.” It skips step 2: it never reads the new codon (UAG, a stop), so it misses that the protein is cut short.
```

**Score: Full credit**

```
Full credit: (Illustrative sequence; codon table given: AUG = Met, AAG = Lys, UUC = Phe, GGC = Gly, AGU = Ser, UCG = Ser, GCU = Ala, UAG and UAA = stop.) (1) Original mRNA 5′-AUG AAG UUC GGC UAA-3′. Mutant A: one template base changed, so codon 2 reads UAG. Mutant B: one base deleted, removing the A at mRNA position 4. (2) A: UAG is a stop, so nonsense. B: codons become AUG AGU UCG GCU…, a frameshift. (3) A stops after Met instead of Met–Lys–Phe–Gly; B reads Met–Ser–Ser–Ala…; either change can disrupt protein structure and function, and so change the phenotype.
```

**Link**

```
7.4: mutation adds the new alleles that selection, drift and gene flow then act on.
```

## 6.8 Biotechnology

**Know**

```
- Gel electrophoresis separates DNA fragments by size and charge.
- PCR amplifies a DNA region by repeated cycles: denature, anneal, extend.
- Bacterial transformation: bacteria take up foreign DNA, such as a plasmid.
- DNA sequencing gives base order; comparing samples gives DNA fingerprints.
- Not tested: technique details beyond these.
```

**Know: mechanism**

```
| Method | Input → output | What the data can show |
| PCR | little DNA → many copies of a region | enough DNA to analyze |
| Gel electrophoresis | DNA fragments → bands (DNA moves toward +; shorter fragments travel farther) | fragment sizes; matching patterns |
| Transformation | bacteria + plasmid → bacteria with the plasmid gene | the gene was taken up |
```

**Score: steps**

```
1. Identify the method's input and what it produces.
2. Read the data: band positions, sizes, matches.
3. Connect the result to the claim, as support rather than proof.
```

**Score: Weak**

```
Weak: “Gel electrophoresis shows that suspect 1 left the sample.” It skips step 2: it names the technique but never compares band sizes across lanes.
```

**Score: Full credit**

```
Full credit: (Illustrative gel.) (1) PCR copies the same DNA regions from the crime-scene sample and two suspects; electrophoresis separates the copies by size. (2) The scene sample has bands at 500 and 200 base pairs; suspect 1 at 500 and 200; suspect 2 at 650 and 200. The 200 bp band is farthest from the wells. (3) Only suspect 1 matches at every band, so the data support that the sample came from suspect 1.
```

**Link**

```
7.6 uses DNA and protein sequence comparisons as molecular evidence for common ancestry.
```
