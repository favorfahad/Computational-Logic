(define-fun xor3 ((x bool) (y bool) (z bool))
        (and (or x y z) ((_ at-most) x y z))
)

(declare-sort Belize1 bool)
(declare-sort Belize2 bool)
(declare-sort Belize3 bool)
(assert (xor3 Belize1 Belize2 Belize3))

(declare-sort Guatemala1 bool)
(declare-sort Guatemala2 bool)
(declare-sort Guatemala3 bool)
(assert (xor3 Guatemala1 Guatemala2 Guatemala3))

(declare-sort El_Salvador1 bool)
(declare-sort El_Salvador2 bool)
(declare-sort El_Salvador3 bool)
(assert (xor3 El_Salvador1 El_Salvador2 El_Salvador3))

(declare-sort Honduras1 bool)
(declare-sort Honduras2 bool)
(declare-sort Honduras3 bool)
(assert (xor3 Honduras1 Honduras2 Honduras3))

(declare-sort Nicaragua1 bool)
(declare-sort Nicaragua2 bool)
(declare-sort Nicaragua3 bool)
(assert (xor3 Nicaragua1 Nicaragua2 Nicaragua3))

(declare-sort Costa_Rica1 bool)
(declare-sort Costa_Rica2 bool)
(declare-sort Costa_Rica3 bool)
(assert (xor3 Costa_Rica1 Costa_Rica2 Costa_Rica3))

(declare-sort Panama1 bool)
(declare-sort Panama2 bool)
(declare-sort Panama3 bool)
(assert (xor3 Panama1 Panama2 Panama3))

(assert (not (and Belize1 Guatemala1)))
(assert (not Belize2 Guatemala2))
(assert (not Belize3 Guatemala3))

(assert (not Guatemala1 El_Salvador1))
(assert (not Guatemala2 El_Salvador2))
(assert (not Guatemala3 El_Salvador3))

(assert (not Guatemala1 Honduras1))
(assert (not Guatemala2 Honduras2))
(assert (not Guatemala3 Honduras3))

(assert (not Honduras1 Nicaragua1))
(assert (not Honduras2 Nicaragua2))
(assert (not Honduras3 Nicaragua3))

(assert (not Nicaragua1 Costa_Rica1))
(assert (not Nicaragua2 Costa_Rica2))
(assert (not Nicaragua3 Costa_Rica3))

(assert (not Costa_Rica1 Panama1))
(assert (not Costa_Rica1 Panama1))
(assert (not Costa_Rica3 Panama3))

(check-sat)