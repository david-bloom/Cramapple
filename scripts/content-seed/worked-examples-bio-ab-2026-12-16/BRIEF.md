# Brief: author worked examples for placeholder topics (drafts only)

You are writing the three worked-example fields for Cramapple cheat-sheet topics whose published worked example is a placeholder template. Students see these on a Course Mode "Worked example" screen: the question, then the topic's steps (`hp`), then your full-credit answer, then the topic's `am` ("The point-earner"). In a Repair panel, the question, weak answer and full-credit answer appear as a parallel practice item.

Input: a JSON list, one object per topic: `t` (topic code), `title`, `hp` (numbered steps), `am` (starts "Full credit:", a labelled illustrative case worked in (1), (2), (3)), `cpl` (starts "Weak: “…”" then says which step it skips).

For EVERY topic, write:
- `q` (mini_example_question): a self-contained, exam-style prompt that sets up EXACTLY the case worked in `am`, with the same function, numbers, genotype, data or scenario, and asks for what `am` delivers, using an AP task verb (explain, predict, justify, calculate, determine, find...). If `am` has a parenthetical label such as "(Illustrative numbers, chosen for this model answer.)", start `q` with a short matching label: "(Illustrative numbers.)", "(Illustrative data.)", "(Illustrative genotype.)", "(Illustrative scenario.)", whichever fits. Never reveal the answer in the question. 1-3 sentences.
- `w` (weak_answer): the text inside the quotation marks of `cpl`'s Weak line, verbatim, without the quotation marks. Do not add the "It skips step…" explanation.
- `p` (point_attaining_answer): the full-credit answer, written as a student's answer to `q`. Use exactly three numbered lines, "1. …\n2. …\n3. …", which follow `am`'s (1), (2), (3) one-for-one and match `hp` steps 1-3. Keep every number, symbol, value and claim from `am`. Do not drop a hedge or condition ("generally", "can", "if...", "when..."). No label text, no tables, no markdown, no bold.

Hard rules:
1. No new facts. Every fact, number and condition in `q` and `p` must already be in that topic's `am`, `cpl` or `hp`. You may restate, reorder and connect them; you may not add a new example, new value, new mechanism or new claim. If `am` doesn't specify something the question needs, leave it out of the question rather than invent it.
2. No exam statistics or frequency claims ("commonly tested", percentages of students, reader reports).
3. Keep `am`'s notation (Unicode: ′, ″, ∫, ≈, ², →, χ², ⁺). Plain text only.
4. Recompute every number in `p` yourself. If `am` itself looks wrong or internally inconsistent, still copy it faithfully but list the topic in `issues` with the reason.
5. If `cpl` has no quoted Weak answer, or `am` has no (1)(2)(3), list the topic in `issues` and do your best.

Output: write ONE JSON file at the path given in your task: {"items": {"<t>": {"q": "...", "w": "...", "p": "..."}, ...}, "issues": [{"t": "...", "note": "..."}]}. Write it with a Python script you run as `python3 -I`, and use json.dump(..., ensure_ascii=False, indent=1). Then re-load it, check that it has every topic code from the input and that each `p` has exactly three lines starting "1. ", "2. ", "3. ". Report the topic count and the issues list. Do not touch any database, git repository or any file outside the folder you are given.
