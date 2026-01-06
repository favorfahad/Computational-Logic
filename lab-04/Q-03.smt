(declare-sort H)
(declare-fun member(H) bool)
(declare-fun cut(H H) bool)
(declare-const guido H)
(declare-const caesare H)


(assert  (forall ((x H))
                        (=> (and (member x) (exists ((y H)) (and (member y) (cut x y))))
                            (forall ((z H)) (=> (member z) (cut z x)))
                        )
                                ) )

(assert (and (member guido) (member caesare)))
(assert (cut guido caesare))
(assert (not (cut caesare caesare)))

(check-sat)