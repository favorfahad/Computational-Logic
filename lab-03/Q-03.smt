(define-fun xor4 ((a bool) (b bool) (c bool) (d bool)) Bool
        (and (or a b c d)
        ((_ at-most 1) a b c d))    
)

(declare-const P11 bool)
(declare-const P12 bool)
(declare-const P13 bool)
(declare-const P14 bool)
(declare-const P21 bool)
(declare-const P22 bool)
(declare-const P23 bool)
(declare-const P24 bool)
(declare-const P31 bool)
(declare-const P32 bool)
(declare-const P33 bool)
(declare-const P34 bool)
(declare-const P41 bool)
(declare-const P42 bool)
(declare-const P43 bool)
(declare-const P44 bool)



(assert (xor4 P11 P12 P13 P14))
(assert (xor4 P21 P22 P23 P24))
(assert (xor4 P31 P32 P33 P34))
(assert (xor4 P41 P42 P43 P44))

(assert ((_ at-most 1) P11 P21 P31 P41))
(assert ((_ at-most 1) P12 P22 P32 P42))
(assert ((_ at-most 1) P13 P23 P33 P43))
(assert ((_ at-most 1) P14 P24 P34 P44))


(assert (and
(not P12)
(not P13)
(not P23)
(not P24)
(not P31)
(not P32)
(not P43)
(not P44)
))

(check-sat)