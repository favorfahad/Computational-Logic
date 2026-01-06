(declare-sort human)
(declare-fun violent (human) bool)
(declare-fun sportsman (human) bool)
(declare-fun fan (human) bool)

(assert (exists ((y human)) (and (violent y) (fan y))))
(assert (forall ((x human)) (=> (not (violent x)) (sportsman x))))
(assert (not (forall ((x human)) (and (fan x) (not (sportsman x))))))

(check-sat)