# Task 1: answers

Answer in a few sentences each, in your own words.

1. Your representation: how do you write Q, Σ, δ, q₀ and F? Why did you choose it?
   Answer: I use a struct with five keys: :states, :alphabet, :transitions, :start and :finals. They represent Q, Σ, δ, q₀ and F. I chose this representation because it is easy to understand and reuse for different DFAs.

2. Why is the empty word accepted by `even-as` and `div-by-3`? Which state does your automaton end in on it?

   Answer: The empty word contains zero symbols, so the state does not change. even-as stays in :even because zero is even. div-by-3 stays in :r0 because zero is divisible by 3. Both are accepting states.

3. `exactly-ab` is incomplete. Add the missing dead state on paper. Which transitions lead to it? Compare two choices for a byte outside Σ: rejecting it, as `accepts?` must, or raising an error. Why is rejecting consistent with the definition of a language over Σ?

   Answer: The missing transitions are q0 on b, q1 on a, and q2 on both a and b. They all lead to the dead state, which loops on both symbols.

   I return false because a word containing a symbol outside the alphabet cannot belong to the language. Raising an error would interrupt the program.

4. Why can `div-by-3` not have fewer than 3 states? Give, for each pair of its states, a word that is accepted from one state and rejected from the other.

   Answer: All three states are reachable and distinguishable. - r0 and r1: the empty word is accepted only from r0. - r0 and r2: the empty word is accepted only from r0. - r1 and r2: reading 1 leads to r0 from r1, but stays in r2 from r2.
   Therefore, no two states can be merged, and the DFA needs at least three states.

Sources and help used (if any):
Course materials, the Janet parity DFA example, and ChatGPT for explanations, code examples, debugging.
