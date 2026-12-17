# Task 1: deterministic finite automata.
# Self-check from assignments/automata-peg: janet dfa/test.janet
#
# Choose your own representation of a DFA. The tests only call the three
# functions below and read the four example automata by name.

(defn accepts? [dfa input]
 (var state (get dfa :start))
 (each byte input
   (set state (and (index-of byte (get dfa :alphabet))
                   (get-in dfa [:transitions state byte])))
   (when (nil? state) (break))                
 )
 (if (index-of state (get dfa :finals)) true false )
)

(defn complete? [dfa]
  (var ok true)
  (each state (get dfa :states)
    (each byte (get dfa :alphabet)
      (when (nil? (get-in dfa [:transitions state byte]))
       (set ok false))
    )
  )
  ok  
)

(defn state-count [dfa]
 (length (get dfa :states))
)

# Even number of `a`s, over {a, b}. Minimal and complete.
(def even-as 
 {:states [:even :odd]
  :alphabet [97 98]
  :start :even
  :finals [:even]
  :transitions {
    :even {97 :odd 98 :even}
    :odd  {97 :even 98 :odd}
  }
 })

# Binary numbers divisible by 3, over {0, 1}. Minimal and complete.
(def div-by-3 
 {:states [:r0 :r1 :r2]
  :alphabet [48 49]
  :start :r0
  :finals [:r0]
  :transitions 
  { :r0 {48 :r0 49 :r1}
    :r1 {48 :r2 49 :r0}
    :r2 {48 :r1 49 :r2}
  }
 }
)

# Words that end with `ab`, over {a, b}. Minimal and complete.
(def ends-with-ab 
 { :states [:q0 :q1 :q2]
   :alphabet [97 98]
   :start :q0
   :finals [:q2]
   :transitions
   { :q0 {97 :q1 98 :q0}
     :q1 {97 :q1 98 :q2}
     :q2 {97 :q1 98 :q0}
   }  
 }
)

# Exactly the word `ab`, over {a, b}, with no dead state, so incomplete.
(def exactly-ab 
 { :states [:q0 :q1 :q2]
   :alphabet [97 98]
   :start :q0
   :finals [:q2]
   :transitions
   { :q0 {97 :q1}
     :q1 {98 :q2}
     :q2 {}
   }
 }
)
