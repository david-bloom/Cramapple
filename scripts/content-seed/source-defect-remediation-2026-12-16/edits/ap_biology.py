# AP Biology source-defect remediation edits (worked examples + Reference entries).
# (subject_key, kind, key, field, old, new)
S = 'ap_biology'
E = [
    # 1.6 strong: 3'-end addition conflated with antiparallel structure.
    (S, 'w', '1.6', 'point_attaining_answer',
     "and new nucleotides can only be added to a growing strand's 3' end, so the two strands must be oriented oppositely to be synthesizable and to pair correctly base-by-base.",
     "and complementary bases pair correctly base-by-base along the helix only when the two backbones run in opposite directions. Separately, new nucleotides are added only at a growing strand's 3' end, which sets the direction of synthesis."),
    # Unit 1 Reference: adhesion is not water-water hydrogen bonding.
    (S, 'ref', 'Properties from hydrogen bonds between adjacent water molecules', 'body',
     "Hydrogen bonds between adjacent polar water molecules result in these three properties.",
     "Water's polarity produces these three properties: hydrogen bonds between adjacent water molecules give cohesion and surface tension, and attraction between water and another substance gives adhesion."),
    # 3.3 strong: energy comes from the hydrolysis reaction as a whole, not bond breaking.
    (S, 'w', '3.3', 'point_attaining_answer',
     "ATP hydrolysis breaks the bond to its terminal phosphate group, releasing energy and transferring that phosphate",
     "ATP hydrolysis removes its terminal phosphate group, a reaction that releases energy overall, and transfers that phosphate"),
    # 4.6 strong: checkpoint machinery senses damage and regulates cyclin-CDK; drop "never passed on".
    (S, 'w', '4.6', 'point_attaining_answer',
     "| Control | cyclin-CDK activity detects DNA damage during S phase and halts the cycle |",
     "| Control | checkpoint machinery detects DNA damage during S phase and halts the cycle by regulating cyclin-CDK activity |"),
    (S, 'w', '4.6', 'point_attaining_answer',
     "so damaged DNA is never passed on",
     "which helps keep damaged DNA from being passed on"),
    # 3.4 strong: ATP and NADPH do not "diffuse into the stroma".
    (S, 'w', '3.4', 'point_attaining_answer',
     "ATP and NADPH diffuse into the stroma, supplying the energy and reducing power the Calvin cycle needs",
     "ATP and NADPH supply the energy and reducing power the Calvin cycle in the stroma needs"),
    # 2.10 strong: outer-membrane-from-host-vesicle simplification.
    (S, 'w', '2.10', 'point_attaining_answer',
     "| Double membrane | inner membrane from the engulfed free-living prokaryote, outer from the host's engulfing vesicle |",
     "| Double membrane | fits a free-living prokaryote engulfed by a host cell |"),
    # 2.3 Reference: too narrow (EK 2.3.A.2).
    (S, 'ref', 'Orientation of embedded protein regions', 'body',
     "Hydrophilic protein regions are inside the protein or exposed to the cytosol, and hydrophobic regions",
     "Embedded proteins can be hydrophilic, hydrophobic, or both, and are oriented accordingly: hydrophilic regions are inside the protein or exposed to the cytosol or extracellular fluid, and hydrophobic regions"),
    # 2.6 Reference: concentration-only gradient for ions.
    (S, 'ref', 'Facilitated diffusion', 'body',
     "down their concentration gradient with no energy input.",
     "down their gradient (the electrochemical gradient for ions) with no energy input."),
    # 2.7 Reference: missing equal-pressure-potential condition.
    (S, 'ref', 'Direction of osmosis', 'body',
     "which is the same as moving from low solute concentration",
     "which, when pressure potentials are equal, is the same as moving from low solute concentration"),
    # 3.2 Reference: implies any departure from the optimum denatures.
    (S, 'ref', 'Denaturation', 'body',
     "Disruption of a protein's structure by a change in temperature, pH, or chemical environment, which eliminates its ability to catalyze reactions.",
     "Disruption of a protein's structure by a change in temperature, pH, or chemical environment, severe enough to eliminate its ability to catalyze reactions. A smaller shift away from the optimum can reduce efficiency without eliminating activity."),
]

# Not in E: the old meaning string occurs in TWO items (labels 'Adhesion' and
# 'Surface tension'), so it fails the exactly-once rule. Apply by label, to the
# 'Adhesion' item only: (subject_key, kind, key, field, item_label, old, new)
E_BY_LABEL = [
    (S, 'ref', 'Properties from hydrogen bonds between adjacent water molecules', 'items', 'Adhesion',
     "Result of hydrogen bonds between adjacent polar water molecules",
     "Result of attraction between polar water molecules and another substance"),
]
