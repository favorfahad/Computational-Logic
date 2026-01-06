(declare-sort H)
(declare-sort toys)
(declare-fun expensive (toys) bool)
(declare-fun Buy (H toys) bool)
(declare-const peter H)
(declare-fun e-trains (toys) bool)

(assert (forall ((x toys)) (=> (not (expensive x)) (Buy peter x))))
(assert (forall ((x toys)) (=> (expensive x) (e-trains x))))
(assert (not (forall ((x toys)) (=> (not (e-trains x)) (Buy peter x) ))))

(check-sat)