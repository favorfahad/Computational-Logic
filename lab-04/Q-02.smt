(declare-sort H)
(declare-fun yours (H) bool) ; yours
(declare-fun mine (H) bool)
(declare-fun skiing (H) bool)

(assert (exists ((x H)) (and (yours x) (not (mine x)))))
(assert (forall ((x H)) (=> (mine x) (skiing x))))
(assert (not (exists ((x H)) (=> (yours x) (not (skiing x))) )))

(check-sat) 