(define-fun xor3 ((a bool) (b bool) (c bool)) Bool
        (and
        (or a b c)
        ((_ at-most 1) a b c)
        )
)   

(declare-const A1 bool)
(declare-const A2 bool)
(declare-const A3 bool)
(declare-const B1 bool)
(declare-const B2 bool)
(declare-const B3 bool)
(declare-const C1 bool)
(declare-const C2 bool)
(declare-const C3 bool)
(declare-const D1 bool)
(declare-const D2 bool)
(declare-const D3 bool)
(declare-const E1 bool)
(declare-const E2 bool)
(declare-const E3 bool)


(assert (xor3 A1 A2 A3))
(assert (xor3 B1 B2 B3))
(assert (xor3 C1 C2 C3))
(assert (xor3 D1 D2 D3))
(assert (xor3 E1 E2 E3))


(assert ((_ at-most 2) A1 B1 C1 D1 E1))
(assert ((_ at-most 2) A2 B2 C2 D2 E2))
(assert ((_ at-most 2) A3 B3 C3 D3 E3))

(assert (or (and A1 B1)(and A2 B2)(and A3 B3)(and A1 E1)(and A2 E2)(and A3 E3)))
(assert (or (and B1 A1)(and B2 A2)(and B3 A3)(and B1 C1)(and B2 C2)(and B3 C3)))
(assert (or (and C1 B1)(and C2 B2)(and C3 B3)(and C1 D1)(and C2 D2)(and C3 D3)))
(assert (or (and D1 C1)(and D2 C2)(and D3 C3)(and D1 E1)(and D2 E2)(and D3 E3)))
(assert (or (and E1 D1)(and E2 D2)(and E3 D3)(and E1 A1)(and E2 A2)(and E3 A3)))

(check-sat)
(get-model)

