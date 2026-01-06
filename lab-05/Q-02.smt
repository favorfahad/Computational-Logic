(declare-sort pets)
(declare-fun cats (pets) bool)
(declare-fun whiskers (pets) bool)
(declare-fun felines (pets) bool)
(declare-const Tom pets)

(assert (forall ((x pets)) (and (cats x) (felines x))))
(assert (forall ((x pets)) (and (felines x) (whiskers x))))
(assert (not (=> (not (whiskers Tom)) (not (cats Tom)))))

(check-sat)