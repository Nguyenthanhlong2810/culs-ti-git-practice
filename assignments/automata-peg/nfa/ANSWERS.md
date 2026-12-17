# Task 2: answers

Answer in a few sentences each, in your own words.

1. Your representation: how do you write an NFA, and how is a DFA state named after a set of NFA states? Did you have to change task 1 for it?

   Answer: I represent an NFA using a struct with five keys, similar to my DFA. Each transition can lead to multiple states. I use a sorted tuple of NFA states to represent each DFA state. I did not need to change Task 1.

2. An NFA with n states can need a DFA with up to 2ⁿ states. Why exactly 2ⁿ, and why is that an upper bound?

   Answer: Each NFA state can be either included or excluded from a subset. With n states, there are 2ⁿ possible subsets. This is the upper bound because some subsets may be unreachable.

3. Why does `third-from-end-a` need all 8 states, so that no smaller DFA exists? Hint: what must the DFA remember about the last three symbols? Find two words that end in different states and a suffix that tells them apart.

   Answer: The DFA must remember the last three symbols. Each symbol can be a or b, so there are 2³ = 8 possible combinations.

   Any two different combinations can be distinguished by adding zero, one or two symbols to move a differing symbol into the third position from the end.

   For example, consider bab and bbb. Adding the suffix b gives:
   - babb → accepted.
   - bbbb → rejected.
     Therefore, all eight states are necessary.

4. Your construction builds only reachable subsets. For `third-from-end-a`, how many of the 16 subsets of {q0, q1, q2, q3} are never reached, and why do all reached ones contain q0?

   Answer: There are 16 possible subsets, but only 8 are reachable. The other 8 are unreachable because they do not contain q0. Every reachable subset contains q0 because it is the initial state and has a self-loop on both a and b.

5. Bonus only: what is the ε-closure, and where in `nfa-accepts?` and `nfa->dfa` did you have to apply it?

   Answer:

Sources and help used (if any):Course materials, the Janet DFA example, and ChatGPT for explanations, code examples, debugging and adjust my english answers.
