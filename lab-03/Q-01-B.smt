(declare-const PJ bool)
(declare-const MJ bool)
(declare-const JJ bool)
(declare-const P bool)
(declare-const AJ bool)

(assert (=> PJ (and MJ JJ)))
(assert (=> JJ (and (not P) (not AJ))))
(assert (not (=> (or P AJ) (not PJ))))

(check-sat)
