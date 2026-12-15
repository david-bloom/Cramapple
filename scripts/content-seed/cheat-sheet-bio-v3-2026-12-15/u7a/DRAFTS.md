# AP Biology Cheat Sheet v3 drafts: u7a

DRAFTS FOR REVIEW. Generated from `proposed.json` by `cheat-sheet-v3-tools/drafts_md.py`; do not edit by hand.

## 7.1 Introduction to Natural Selection

**Know**

```
- Natural selection is a major mechanism of evolution.
- Competition for limited resources causes differential survival and reproduction of favorable phenotypes.
- Fitness is measured by reproductive success.
- Fluctuating environments affect the rate and direction of evolution.
```

**Know: mechanism**

```
Adaptive change by selection needs heritable variation tied to differences in reproductive success:

| Missing piece | Result |
| No variation | Nothing to select among |
| Variation not heritable | Offspring do not inherit the advantage |
| No difference in reproductive success | No variant is favored: no selection |
```

**Score: steps**

```
1. Name the heritable variation and the selective pressure (often competition for a limited resource).
2. Say which phenotype survives and reproduces more: that is higher fitness.
3. Conclude for the population: alleles for that phenotype become more common over generations.
```

**Score: Weak**

```
Weak: “The birds needed thicker beaks to crack the hard seeds, so their beaks grew thicker.” It skips step 1: need does not create variation; selection only sorts heritable variation that already exists.
```

**Score: Full credit**

```
Full credit: (1) Beak depth varies among the birds and is heritable; after a drought mostly large, hard seeds remain, so birds compete for scarce food. (2) Deep-beaked birds crack the hard seeds, survive and leave more offspring: higher fitness. (3) Alleles for deep beaks become more common in later generations; if wet years return and small seeds dominate, selection can reverse direction.
```

**Link**

```
7.4 shows that allele frequencies also change by chance (genetic drift), so a frequency change alone does not prove selection: look for the fitness difference.
```

## 7.2 Natural Selection

**Know**

```
- Selection acts on phenotypic variation; alleles are favored only through the phenotypes they produce.
- Changing environments apply selective pressure.
- The same variant can raise fitness in one environment and lower it in another.
- Variation in the number or type of a cell's molecules affects survival and reproduction across environments.
```

**Know: mechanism**

```
Fitness belongs to a phenotype in an environment, not to the phenotype alone:

| Coat color | Dark lava rock | Light sand |
| Dark | Camouflaged: higher fitness | Seen by predators: lower fitness |
| Light | Seen by predators: lower fitness | Camouflaged: higher fitness |
```

**Score: steps**

```
1. Name the selective pressure and the heritable phenotypic variation it acts on.
2. Explain why one phenotype has higher reproductive success in this environment.
3. Describe how the population's trait or allele frequency changes over generations.
```

**Score: Weak**

```
Weak: “Each mouse's fur darkened during its life to match the dark rock.” It breaks step 3: individuals do not evolve; the population changes across generations as dark mice leave more offspring.
```

**Score: Full credit**

```
Full credit: (1) Owls hunt the mice by sight (the selective pressure); coat color varies in the population and is heritable. (2) On dark lava, dark mice are camouflaged, are caught less often, survive and leave more offspring. (3) Over generations the dark-coat allele becomes more common on the lava; on light sand the same allele lowers fitness and tends to stay rare.
```

**Link**

```
Antibiotic and pesticide resistance (7.8) is this reasoning on a timescale you can watch: the drug is the selective pressure, acting on variants already in the population.
```

## 7.3 Artificial Selection

**Know**

```
- Humans choose which individuals breed, based on traits they want.
- Like natural selection, it acts on existing heritable variation and changes trait and allele frequencies over generations.
- It is one way humans affect the variation in other species.
```

**Know: mechanism**

```
| Feature | Natural selection | Artificial selection |
| Selecting agent | The environment (predators, resources, climate) | Humans |
| Trait favored | Raises fitness in that environment | Chosen by breeders; need not help survival in the wild |
| Mechanism | Differential reproduction plus inheritance | The same |
```

**Score: steps**

```
1. Name the selected trait and who selects it.
2. Explain that humans let individuals with the chosen heritable trait breed more, so their alleles pass on.
3. State how the trait or allele frequency changes over generations.
```

**Score: Weak**

```
Weak: “The seeds got bigger because farming is unnatural; the farmers just made the plants grow bigger.” It skips step 2: with no inheritance mechanism, the change is not explained as evolution.
```

**Score: Full credit**

```
Full credit: (Illustrative numbers, chosen for this model answer.) (1) Seed mass varies among the crop plants and is heritable; breeders, not the environment, select for it. (2) Only plants with the heaviest seeds are allowed to breed, so their alleles pass to the next generation. (3) Over 10 generations, mean seed mass rises from 2.0 g to 2.6 g, a 30% increase ((2.6 − 2.0)/2.0 = 0.30): a heritable change in the population, driven by human choice.
```

**Link**

```
Breeding from a few chosen parents can narrow a crop's genetic diversity, the risk weighed in 7.11 when conditions change.
```

## 7.4 Population Genetics

**Know**

```
- A change in allele frequency over generations is evidence of evolution.
- Mutation adds new variation.
- Genetic drift: nonselective, random change in allele frequency, most marked in small populations.
- Gene flow: migration moves alleles between populations.
```

**Know: mechanism**

```
| Process | Effect |
| Bottleneck | Most individuals die regardless of genotype; survivors' frequencies differ by chance |
| Founder effect | A few individuals start a new population with only their alleles |
| Drift | Lets small isolated populations diverge |
| Gene flow | Tends to keep populations alike, which can prevent divergence into species |
```

**Score: steps**

```
1. Count alleles, not individuals: p = (2 × homozygotes + heterozygotes) ÷ (2 × N).
2. Compare the frequencies before and after.
3. Name the cause: selection if survival tracks phenotype; drift (bottleneck, founder) if a small group survives or leaves by chance; gene flow if individuals migrate.
```

**Score: Weak**

```
Weak: “36 of 100 beetles are BB, so the B allele frequency is 0.36.” It breaks step 1: that is a genotype frequency; each Bb beetle also carries a B, so p = (72 + 48)/200 = 0.60.
```

**Score: Full credit**

```
Full credit: (Illustrative numbers, chosen for this model answer.) (1) Before a flood: 36 BB, 48 Bb, 16 bb, so p(B) = (72 + 48)/200 = 0.60. After: 1 BB, 4 Bb and 5 bb survive, so p(B) = (2 + 4)/20 = 0.30. (2) p(B) fell from 0.60 to 0.30: the population evolved. (3) The flood killed beetles regardless of genotype and left a small group, so this is a bottleneck (genetic drift), not selection.
```

**Link**

```
Drift pulls small isolated populations apart while gene flow holds populations together: the setup for allopatric speciation in 7.10.
```

## 7.5 Hardy-Weinberg Equilibrium

**Know**

```
- A null model: with a large population, no migration, no new mutations, random mating and no selection, allele and genotype frequencies stay constant; never fully met.
- p + q = 1 (alleles); p² + 2pq + q² = 1 (genotypes; 2pq = heterozygotes).
- At equilibrium (two alleles, complete dominance), q² = frequency of the recessive phenotype, so q = √q².
```

**Know: mechanism**

```
A significant departure is evidence that at least one condition is not met; each suggests a possible mechanism:

| Condition not met | Mechanism at work |
| Large population | Genetic drift |
| No migration | Gene flow |
| No new mutations | Mutation |
| Random mating | Nonrandom mating |
| No selection | Natural selection |
```

**Score: steps**

```
1. Assuming equilibrium, find q from the recessive homozygote frequency (q = √q²), then p = 1 − q.
2. Expected genotypes: p², 2pq and q², times N for counts.
3. Compare observed with expected (χ² = Σ(o − e)²/e, df = categories − 1); reject or fail to reject the null that the sample fits the expected frequencies.
```

**Score: Weak**

```
Weak: “16% are bb, so q = 0.16, p = 0.84, and 0.84 × 0.16 ≈ 13% are heterozygotes.” It breaks step 1: q = √0.16 = 0.40; step 2 then fails too, since heterozygotes are 2pq.
```

**Score: Full credit**

```
Full credit: (Illustrative numbers, chosen for this model answer.) A past survey, taken at equilibrium, found 16% of beetles bb; a new sample of 100 has 50 BB, 36 Bb, 14 bb. (1) q² = 0.16, so q = √0.16 = 0.40 and p = 0.60. (2) Expected: p² = 0.36 → 36 BB; 2pq = 0.48 → 48 Bb; q² = 0.16 → 16 bb. (3) χ² = (50 − 36)²/36 + (36 − 48)²/48 + (14 − 16)²/16 = 5.44 + 3.00 + 0.25 = 8.69; df = 3 − 1 = 2; 8.69 > 5.99 (critical value at the 0.05 significance level), so reject the null hypothesis: the data support a departure from these frequencies (the sample's p(B) is (100 + 36)/200 = 0.68), evidence that at least one condition, such as no selection, is not met.
```

**Link**

```
The same χ² test checks whether a cross's offspring fit a Mendelian ratio (5.3), with expected counts from a Punnett square instead of p², 2pq and q².
```

## 7.6 Evidence of Evolution

**Know**

```
- Evidence types: geographical, geological, physical, biochemical and mathematical.
- Fossils are dated by the age of their rock layer and by radioactive isotope decay.
- Homologous structures, including vestigial ones, indicate common ancestry.
- DNA and protein sequence comparisons provide evidence of common ancestry.
```

**Know: mechanism**

```
| Evidence | What it shows |
| Fossils in dated rock layers | How form changed over time, and in what order |
| Homologous and vestigial structures | One ancestral structure, modified or reduced in descendants |
| DNA or protein sequences | Generally, fewer differences mean a more recent common ancestor |
```

**Score: steps**

```
1. State the claim: common ancestry or change over time.
2. Cite the specific evidence, with its data.
3. Explain how that evidence supports the claim.
```

**Score: Weak**

```
Weak: “Species A and B are related because of fossils, DNA and anatomy.” It skips steps 2 and 3: no data are cited, and nothing links the evidence to the claim.
```

**Score: Full credit**

```
Full credit: (Illustrative numbers, chosen for this model answer.) (1) Claim: species A shares a more recent common ancestor with B than with C. (2) Evidence: in the same 100-amino-acid protein, A differs from B at 2 positions (98% identical) and from C at 15 (85% identical). (3) Reasoning: sequence differences accumulate after lineages split, so A's fewer differences from B generally indicate a more recent split from their common ancestor.
```

**Link**

```
These difference counts are the raw data a cladogram is built from in 7.9.
```
