(declare-datatypes () ((human A B C)))
(declare-fun hate (human human) bool)
(declare-fun kills (human human) bool)
(declare-fun richer (human human) bool)

(assert (forall ((x human)) (kills A x)))
(assert (forall ((x human) (y human)) (and (=> (hate x y) (kills x y)) (=> (not (richer x y)) (kills x y)))))
(assert (forall ((x human)) (=> (hate A x) (not (hate C x)))))
(assert (forall ((x human)) (and (hate A x) (not (hate A B)))))
(assert (forall ((x human)) (=> (not (richer x A)) (hate B x))))
(assert (forall ((x human)) (=> (hate A x) (hate B x))))
(assert (forall ((x human)) (exists ((y human)) (not (hate x y)))))

(assert (not (kills A A)))

(check-sat)