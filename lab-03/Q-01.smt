(declare-const PJ bool)
(declare-const MJ bool)
(declare-const J bool)
(declare-const P bool)
(declare-const A bool)

(define-fun xor ((a bool) (b bool)) Bool
(and 
(or a b) (not (and a b))
)
)


(assert (=> PJ (and MJ J)))
(assert (=> J (= P A)))
(assert (not (=> (xor P A) (not PJ))))

(check-sat)