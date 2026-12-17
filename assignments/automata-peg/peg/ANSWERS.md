# Task 3: answers

Answer in a few sentences each, in your own words.

1. Is the set of valid command lines a regular language? Argue why or why not. If it is, why is a PEG still a good tool for this task?

   Answer: Yes, the command language is regular because it uses fixed patterns, repetition and optional parts without nested structures. A PEG is useful because it can recognize commands and extract structured data at the same time.

2. `add Pay rent due 2026-02-31` parses, but there is no 31 February. Is that a problem of syntax or of semantics? Where would you check it, and why not in the grammar?

   Answer: This is a semantic problem. The date has the correct format, but February cannot have 31 days. I would check the actual date after parsing because calendar rules are easier to handle separately.

3. What happens with `for 1h30m` if DURATION tries `Nh` before `NhMm`? Explain it with how ordered choice and the full-line match work.

   Answer: If Nh is tried first, the PEG matches 1h and leaves 30m unread. It does not go back to try NhMm. The full-line match fails because some input remains. Therefore, I try NhMm first.

4. A context-free grammar can be ambiguous: one string, two parse trees. Why can a PEG never return two different results for one input? What does it give up in exchange?

   Answer: A PEG uses ordered choice and selects the first successful alternative. This gives only one result for each successful parse. However, the order of the rules matters, and other possible interpretations are ignored.

Sources and help used (if any): Course materials, Janet PEG documentation, and ChatGPT for explanations, code examples and help with English answers.
