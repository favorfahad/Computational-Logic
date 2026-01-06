(declare-const p bool)
(declare-const q bool)

(assert (and
            (=> p q) (not (and p q))
            )
                )
(check-sat)
(get-model)

(assert (not(and (not p) (not q))
            ))
(check-sat)
(get-model)

(assert (not 
            (and (not p) q)))

(check-sat)
(get-model)
