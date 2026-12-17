# Task 3: a command language parsed with a PEG.
# Self-check from assignments/automata-peg: janet peg/test.janet
#
# Write the grammar from the spec as rules of one PEG. Convert numbers,
# escapes and durations with captures inside the grammar, so that :main
# captures exactly one value: the finished dictionary.

(def grammar
  (peg/compile
    ~{:S (some " ")
      :_ (any " ")
      :end (+ (look " ") -1)
      :digit (range "09")

      :hour (number (+ (* (range "01") :digit) (* "2" (range "03"))))
      :minute (number (* (range "05") :digit))
      :time (/ (* :hour ":" :minute :end)
               ,(fn [h m] {:hour h :minute m}))
      :at (* :S "at" :S (constant :time) :time)

      :stop (* (/ "stop" :stop) (opt :at))
      :done (* (/ "done" :done) :S (constant :id)
               (number (* (range "19") (any :digit))) :end)

      :tag (* :S "#" (<- (some (+ (range "az" "09") "-"))) :end)
      :tags (* (constant :tags) (group (any :tag)))
      :period (* :S (constant :range)
                 (/ (<- (+ "today" "week" "all")) ,keyword) :end)
      :list (* (/ "list" :list) (opt :period) :tags)

      :word (* (not "#") (not (* (+ "due" "at" "for") :end))
               (some (* (not (set " \"")) 1)))
      :bare (<- (* :word (any (* :S :word))))
      :char (+ (* "\\" (<- (set "\"\\")))
               (<- (* (not (set "\"\\")) 1)))
      :quoted (* "\"" (% (some :char)) "\"")
      :title (* :S (constant :title) (+ :quoted :bare) :end)

      :month (+ (* "0" (range "19")) (* "1" (range "02")))
      :day (+ (* "0" (range "19")) (* (range "12") :digit)
              (* "3" (range "01")))
      :date (/ (* (number (4 :digit)) "-" (number :month) "-"
                  (number :day) :end)
               ,(fn [y m d] {:year y :month m :day d}))
      :due (* :S "due" :S (constant :date) :date (opt :at))

      :num (number (some :digit))
      :duration (+ (/ (* :num "h" :num "m") ,(fn [h m] (+ (* 60 h) m)))
                   (/ (* :num "h") ,(fn [h] (* 60 h)))
                   (* :num "m"))
      :for (* :S "for" :S (constant :duration) :duration :end)

      :start (* (/ "start" :start) :title :tags (opt :at))
      :add (* (/ "add" :add) :title :tags (opt :due) (opt :for))
      
      :main (/ (* :_ (constant :command)
                  (+ :stop :done :list :start :add) :_ -1)
               ,struct)}
   )
)

(defn parse
  "The command `line` as a dictionary, or nil when it is not a command."
  [line]
  (first (peg/match grammar line)))
