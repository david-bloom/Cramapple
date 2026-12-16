do $mig$
declare n int; total int := 0;
begin
update app.topic_explainers set core_idea = $v3$- Organisms respond to environmental change by behavioral and physiological mechanisms.
- Organisms exchange information that alters behavior in response to internal or external cues.
- Signals (visual, audible, tactile, electrical, chemical) indicate dominance, food, territory or reproductive success.
- Not tested: specific mechanisms (beyond exam scope).$v3$, what_students_need_to_understand = $v3$- Cue (internal or external) → response (behavioral or physiological) → change in survival, reproduction or homeostasis.
- Innate and learned behavior and cooperation can raise fitness, so communication and the response to it are shaped by natural selection.$v3$, how_this_becomes_points = $v3$1. Name the stimulus (the cue) and the response it triggers.
2. State what the response does to survival, reproduction or homeostasis.
3. Connect that effect to fitness: if it raises reproductive success, selection can favor heritable variation in the response.$v3$, answer_move = $v3$Full credit: (Illustrative scenario, chosen for this model answer: a hawk appears, one bird gives an alarm call, and the flock flies into cover.) (1) Stimulus: the hawk, an external cue; response: an audible alarm signal, then flight to cover. (2) Birds in cover are less likely to be caught, so more survive. (3) Survivors can go on to reproduce, so birds that respond to the call have higher fitness, and selection can favor heritable variation in responding.$v3$, common_point_loss = $v3$Weak: “When a hawk appears, one bird calls and the others fly into the bushes. This is a behavior.” It skips step 2: it describes the behavior but never says what it does for survival or reproduction.$v3$, practice_bridge = $v3$7.2 Natural Selection: heritable variation in a response that raises reproductive success is what selection acts on.$v3$, quick_take = null where subject_key='ap_biology' and status='published' and topic_code='8.1' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '912c429b68b69300a32619a1d2cf2b71';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 8.1'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Energy flows one way: producers → consumers, with energy lost as heat at each transfer; matter cycles.
- Autotrophs capture energy by photosynthesis or chemosynthesis; heterotrophs metabolize organic matter they consume.
- Endotherms and ectotherms regulate temperature differently.
- Net energy gain → growth and reproduction; net loss → decline or death.$v3$, what_students_need_to_understand = $v3$| Cycle | Processes |
| Water | evaporation, condensation, precipitation, transpiration |
| Carbon | photosynthesis, respiration, decomposition, combustion |
| Nitrogen | fixation, assimilation, ammonification, nitrification, denitrification (largely microbial) |
| Phosphorus | weathering → soil, water → producers → consumers → decomposition, excretion |$v3$, how_this_becomes_points = $v3$1. Trace energy from its source through each trophic level.
2. At each transfer, account for energy lost as heat, so less is available to the next level.
3. Predict how a change in energy availability, such as a change in producer biomass, changes population size at the levels above.$v3$, answer_move = $v3$Full credit: (Illustrative scenario, chosen for this model answer: a drought in a grass → rabbit → fox food chain.) (1) Sunlight → grass (producer) → rabbits (primary consumers) → foxes (secondary consumers). (2) At each transfer, energy is lost as heat, so the least energy is available to the foxes. (3) The drought lowers grass biomass, so less energy reaches the rabbits; if food becomes limiting and other factors stay the same, the rabbit population is expected to decline, and then the fox population.$v3$, common_point_loss = $v3$Weak: “When the foxes die, decomposers return their energy to the soil, so the grass can use that energy again.” It breaks step 2: energy leaves as heat and is not recycled; only matter cycles.$v3$, practice_bridge = $v3$3.4 and 3.5: the carbon cycle's photosynthesis and respiration are those same processes, and respiration releases much of the heat lost at each transfer.$v3$, quick_take = null where subject_key='ap_biology' and status='published' and topic_code='8.2' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '12eeaa462c7619d0073ce8c6ef707e5d';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 8.2'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- A population: individuals of one species that interact with each other and their environment.
- Growth depends on birth rate, death rate and size: dN/dt = B − D (immigration and emigration also change N).
- Unconstrained reproduction gives exponential growth: dN/dt = rₘₐₓN (rₘₐₓ: maximum per capita growth rate).$v3$, what_students_need_to_understand = $v3$Read the shape before naming the model:

| Data show | Model |
| Increase per interval rises with N at a constant per capita rate (J-curve) | consistent with exponential, dN/dt = rₘₐₓN, unconstrained |
| Growth slows and levels off (S-curve) | consistent with logistic, limited by K (8.4) |
| N falls | deaths plus emigration exceed births plus immigration |$v3$, how_this_becomes_points = $v3$1. Read the data: does the increase per interval rise with N, level off, or turn negative?
2. Find dN/dt = B − D from births and deaths per unit time (in an open population, add immigration and subtract emigration).
3. Call it exponential (dN/dt = rₘₐₓN) only if growth is unconstrained, then predict with the equation.$v3$, answer_move = $v3$Full credit: (Illustrative numbers, chosen for this model answer.) (1) Each day's increase is larger than the last, and the closed culture (no migration) has unlimited resources. (2) At N = 500: B = 75 and D = 25 per day, so dN/dt = 75 − 25 = 50 individuals per day, a per capita rate of 50 ÷ 500 = 0.1 per day. (3) Unconstrained, so rₘₐₓ = 0.1 per day: at N = 1,000, dN/dt = 0.1 × 1,000 = 100 per day, double the rate at N = 500.$v3$, common_point_loss = $v3$Weak: “The population went from 500 to 550, so it is growing exponentially.” It skips step 1: one increase cannot show whether growth per interval rises with N, and nothing checks for limiting factors.$v3$, practice_bridge = $v3$8.4: the logistic model represents limited resources by multiplying rₘₐₓN by (K − N)/K, so the J-curve bends toward K.$v3$, quick_take = null where subject_key='ap_biology' and status='published' and topic_code='8.3' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '89992cd6f5482b5020e51d8b8c8f4089';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 8.3'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Carrying capacity (K): the population size the available resources can sustain.
- Logistic growth: dN/dt = rₘₐₓN(K − N)/K.
- Density-dependent factors (competition, disease, predation, resource availability) act more strongly as density rises.
- Density-independent factors (weather, natural disasters) act regardless of density.$v3$, what_students_need_to_understand = $v3$(K − N)/K sets how much of rₘₐₓN is realized:

| N | (K − N)/K | Growth |
| Small, far below K | close to 1 | nearly exponential |
| K/2 | 1/2 | fastest (largest dN/dt) |
| K | 0 | stops |
| Above K | negative | population declines |$v3$, how_this_becomes_points = $v3$1. Classify the factor: does its effect per individual get stronger as density rises (dependent) or not (independent)?
2. Explain how that factor changes births or deaths per individual, and so the per capita growth rate, as density changes.
3. Use K and (K − N)/K to predict growth near or above carrying capacity.$v3$, answer_move = $v3$Full credit: (Illustrative numbers, chosen for this model answer.) (1) Competition for food is density-dependent: the more crowded the deer, the less food each gets. A hard frost is density-independent. (2) As N rises, food per deer falls, so per capita births fall and deaths rise: the per capita growth rate drops. (3) With rₘₐₓ = 0.2 per year and K = 1,000: at N = 500, dN/dt = 0.2 × 500 × (500 ÷ 1,000) = 50 deer per year; at N = 900, dN/dt = 0.2 × 900 × (100 ÷ 1,000) = 18 deer per year.$v3$, common_point_loss = $v3$Weak: “A hard frost killed many mice, so frost is density-dependent because it affected the population.” It breaks step 1: affecting a population is not the test; frost acts whether the mice are crowded or not.$v3$, practice_bridge = $v3$8.5: competition and predation, the density-dependent factors here, are the interactions that shape whole communities.$v3$, quick_take = null where subject_key='ap_biology' and status='published' and topic_code='8.4' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '80bba13888c17c0547f84fae90462089';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 8.4'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Community structure: species composition and diversity, measured with Simpson's Diversity Index, D = 1 − Σ(n/N)² (n: one species' count; N: all individuals).
- Interactions (competition, predation, symbioses) determine access to energy and matter and drive population dynamics.
- Models: predator–prey, cooperation, trophic cascades, niche partitioning.$v3$, what_students_need_to_understand = $v3$Effect on each participant (+ benefits, − harmed, 0 unaffected):

| Interaction | Species 1 | Species 2 |
| Competition | − | − |
| Predation | + (predator) | − (prey) |
| Parasitism | + (parasite) | − (host) |
| Mutualism | + | + |
| Commensalism | + | 0 |$v3$, how_this_becomes_points = $v3$1. Name each interaction, using the prompt's evidence.
2. State the effect on each participant (+, − or 0) and on its population.
3. Follow the change to community structure: composition, diversity, or a trophic cascade.$v3$, answer_move = $v3$Full credit: (Illustrative scenario, chosen for this model answer: after an insect-eating bird is removed, caterpillars increase and shrub leaves decrease.) (1) Bird and caterpillar: predation; caterpillar and shrub: herbivory (caterpillar +, shrub −). (2) Predation was + for birds and − for caterpillars; without it, more caterpillars survive and their population grows, so the shrubs lose more leaves. (3) A trophic cascade: removing one predator raised the herbivore population and cut plant foliage, an effect across two lower trophic levels.$v3$, common_point_loss = $v3$Weak: “The birds and the caterpillars have a predator–prey relationship.” It skips step 2: it names the interaction but not who benefits, who is harmed, or what happens to each population.$v3$, practice_bridge = $v3$8.6: a species whose removal sets off a cascade like this, out of proportion to its numbers, is a keystone species.$v3$, quick_take = null where subject_key='ap_biology' and status='published' and topic_code='8.5' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '4764a39eb0e874290a2e068be763784e';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 8.5'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Levels: genetic, species and ecosystem diversity.
- Less diverse ecosystems are less resilient to change.
- Keystone species, producers and essential abiotic and biotic factors maintain diversity.
- A keystone species' effect is disproportionate to its abundance; its removal often leads to collapse.$v3$, what_students_need_to_understand = $v3$Why more diversity tends to buffer change:

| Level | Mechanism |
| Genetic | more variation, so some individuals are more likely to survive a new pressure |
| Species | if one species declines, others can fill its role in the food web |
| Ecosystem | more habitat types support more species and interactions |$v3$, how_this_becomes_points = $v3$1. Specify the level of diversity (genetic, species or ecosystem) that changed.
2. Explain the mechanism: how more or less diversity changes the response to the change.
3. Predict the effect on resilience or structure; for a keystone species, expect an effect out of proportion to its numbers.$v3$, answer_move = $v3$Full credit: (Illustrative scenario, chosen for this model answer: a predator that is a small share of a tide-pool community is removed, and one mussel species soon covers most of the rock.) (1) Species diversity falls. (2) The predator had kept the dominant competitor in check; without it, the mussel outcompetes other species for space. (3) The predator is a keystone species, with an effect far beyond its abundance; the less diverse community is less resilient to later change.$v3$, common_point_loss = $v3$Weak: “The community with more biodiversity is better because biodiversity is good for ecosystems.” It skips steps 1 and 2: no level of diversity and no mechanism.$v3$, practice_bridge = $v3$8.7: invasive species, human activity and geological or weather events are disruptions that can remove a keystone species or reduce diversity.$v3$, quick_take = null where subject_key='ap_biology' and status='published' and topic_code='8.6' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '6b132a8f803dcee6992bf70964ae48af';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 8.6'; end if; total := total + n;
update app.topic_explainers set core_idea = $v3$- Adaptation: genetic variation favored by selection; mutations are not environmentally directed.
- Heterozygote advantage: heterozygote fitness exceeds both homozygotes'.
- Invasives use niches lacking predators or competitors, or outcompete natives.
- Humans speed extinctions (biomagnification, eutrophication); geological and weather events alter habitat.$v3$, what_students_need_to_understand = $v3$| Disruption | First effect | Next |
| Invasive competitor | natives lose food or space | natives, then their consumers, may fall |
| Eutrophication | nutrient runoff → algal bloom | decay of dead algae uses up O₂; low O₂ can kill fish |
| Biomagnification | a persistent, poorly excreted toxin moves up by feeding | concentration rises at each trophic level |$v3$, how_this_becomes_points = $v3$1. Identify the disruption and the first component it affects.
2. Trace direct, then indirect, effects through interactions or trophic levels, using the prompt's evidence.
3. State the outcome for populations, diversity or ecosystem function.$v3$, answer_move = $v3$Full credit: (Illustrative scenario, chosen for this model answer: an invasive snail with no predators in a lake eats the same limited algae as a native snail, the main food of a fish; data show the invader rising and the native snail falling.) (1) Disruption: the invasive snail; first affected: the algae both snails eat. (2) With no predators, the invader increases and takes more of the limited algae, so the native snail declines, and so does the fish population that relies on it. (3) Native populations fall; if a native species is lost locally, diversity drops and the lake is likely less resilient.$v3$, common_point_loss = $v3$Weak: “The invasive snail harms the lake ecosystem.” It skips step 2: no mechanism and no chain of effects, only a vague claim of harm.$v3$, practice_bridge = $v3$7.11 Variations in Populations: preexisting genetic variation can let some individuals survive a disruption, so selection favors their traits.$v3$, quick_take = null where subject_key='ap_biology' and status='published' and topic_code='8.7' and md5(concat_ws('|',core_idea,what_students_need_to_understand,how_this_becomes_points,answer_move,common_point_loss,practice_bridge,quick_take)) = '0155dab54a4b2b9f7bb0ded4185db3ef';
get diagnostics n = row_count; if n <> 1 then raise exception 'guard failed for 8.7'; end if; total := total + n;
if total <> 7 then raise exception 'expected 7, got %', total; end if;
end
$mig$;
