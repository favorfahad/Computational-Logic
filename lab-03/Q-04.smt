

;We must schedule the lectures of the following courses:
; C=calculus, L=logic, P=programming, H=physics, A=algebra
;we only have three slots: 9am,10am, 11am
;so some classes will be held in parallel
;we want to accomplish (if possible) the following desiderata:
;student X want to attend both C, H, A
;student Y wants to attend both L and P
;student Z wants to attend C and H but cannot come before 10am

(define-fun xor3 ((x Bool) (y Bool) (z Bool)) Bool 
                (and 
                         (or x y z)
                         (not (and x y))
                         (not (and x z))
                         (not (and y z))
                 )
)

(declare-const C9 Bool)
(declare-const C10 Bool)
(declare-const C11 Bool)
(assert (xor3 C9 C10 C11))

(declare-const L9 Bool)
(declare-const L10 Bool)
(declare-const L11 Bool)
(assert (xor3 L9 L10 L11))

(declare-const P9 Bool)
(declare-const P10 Bool)
(declare-const P11 Bool)
(assert (xor3 P9 P10 P11))

(declare-const H9 Bool)
(declare-const H10 Bool)
(declare-const H11 Bool)
(assert (xor3 H9 H10 H11))

(declare-const A9 Bool)
(declare-const A10 Bool)
(declare-const A11 Bool)
(assert (xor3 A9 A10 A11))

;student X desiderata
(assert (not (and C9 H9)))
(assert (not (and C9 A9)))
(assert (not (and H9 A9)))
(assert (not (and C10 H10)))
(assert (not (and C10 A10)))
(assert (not (and H10 A10)))
(assert (not (and C11 H11)))
(assert (not (and C11 A11)))
(assert (not (and H11 A11)))

;student Y desiderata
(assert (not (and L9 P9)))
(assert (not (and L10 P10)))
(assert (not (and L11 P11)))

;student Z desiderata
(assert (not C9))
(assert (not H9))
(assert (not (and C10 H10)))
(assert (not (and C11 H11)))



(check-sat)
(get-model)

;solution found  A9, P9, H10, L10, C11
;let us force a different solution by asking C10 instead of C11
(assert C10)
(check-sat)
(get-model)

;solution A9 C10 H11 P9 L10

