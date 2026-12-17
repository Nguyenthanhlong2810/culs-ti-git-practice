# Task 2: from NFA to DFA.
# Self-check from assignments/automata-peg: janet nfa/test.janet
# Bonus self-check: janet nfa/test-epsilon.janet
#
# Choose your own representation of an NFA. `nfa->dfa` returns a DFA in
# your own task 1 representation, so it runs on the functions imported here.

(import ../dfa/dfa)


#define move function to use for nfa accepts and nfa -> dfa
#main purpose to remove the duplicate elements and arrange them
(defn move [nfa states byte]
  (def targets @{})
  (each q states
    (each dest (get-in nfa [:transitions q byte] [])
      (put targets dest true)))
  (tuple/slice (sort (keys targets)))    
)

#define function accepting?, this use for check states contains at least 1 accepting state or not
(defn accepting? [nfa states]
  (if (some (fn [q] (index-of q (get nfa :finals))) states)
    true false)
)

(defn nfa-accepts? [nfa input]
  (var states [(get nfa :start)])
  (each byte input
    (unless (index-of byte (get nfa :alphabet))
      (set states [])
      (break))
    (set states (move nfa states byte))
  )
  (accepting? nfa states)
)

(defn nfa->dfa [nfa]
  (def start [(get nfa :start)])
  (def states @[start])
  (def finals @[])
  (def transitions @{})
  (var i 0)

  (while (< i (length states))
    (def current (get states i))
    (def row @{})

    (when (accepting? nfa current)
      (array/push finals current))

    (each byte (get nfa :alphabet)
      (def target (move nfa current byte))
      (put row byte target)

      (unless (index-of target states)
        (array/push states target)))

    (put transitions current row)
    (++ i))

  {:states states
   :alphabet (get nfa :alphabet)
   :start start
   :finals finals
   :transitions transitions}
)

# Words whose third symbol from the end is `a`, over {a, b}. The 4-state
# NFA from the spec: q0 loops on a and b, guesses the `a`, counts two more.
(def third-from-end-a 
 {:states [:q0 :q1 :q2 :q3]
  :alphabet [97 98]
  :start :q0
  :finals [:q3]
  :transitions
  {:q0 {97 [:q0 :q1] 98 [:q0]}
   :q1 {97 [:q2] 98 [:q2]}
   :q2 {97 [:q3] 98 [:q3]}
   :q3 {}
  }
 }
) 

# Words that end with `ab`, over {a, b}. The 3-state NFA from the spec.
(def ends-with-ab-nfa
 {:states [:p0 :p1 :p2]
  :alphabet [97 98]
  :start :p0
  :finals [:p2]
  :transitions
  {:p0 {97 [:p0 :p1] 98 [:p0]}
   :p1 {98 [:p2]}
   :p2 {}
  } 
 }
) 

# Bonus: ε-NFAs for a*b* and for a+ | b+, over {a, b}.
(def a-star-b-star nil) # TODO (bonus)
(def a-plus-or-b-plus nil) # TODO (bonus)
