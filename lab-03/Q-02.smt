(declare-const A bool)
(declare-const B bool)
(declare-const C bool)

(assert (not (=
(or (and (not A) B (not C)) (and A B (not C)) (and A B C)) (or (and A B) (and B (not C))))
                                                                                                    )
                                                                                                        )
(check-sat)