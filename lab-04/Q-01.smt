; Peter likes what Andrew does not
; There are movies that Andrew does not like
; There are movies that Peter likes
(push)
(declare-sort H) ; Domain
(declare-fun L (H H) bool) ; likes = binary predicates
(declare-fun M (H) bool) ; Unary predicate
(declare-const A H) ; Andrew
(declare-const P H) ; Peter

(assert (forall ((x H)) (=> (not (L A x)) (L P x))))
(assert (exists ((x H)) (and (M x) (not (L A x)))))
(assert (not (exists ((x H)) (and (M x) (L P x)))))

(check-sat)
(pop)


(push)
(declare-sort H)
(declare-fun men (H) bool) ;mortal
(declare-fun perfect (H) bool) ;perfect
(declare-fun mortal (H) bool)

(assert (forall ((x H)) (=> (mortal x) (men x))))
(assert (forall ((x H)) (not (and (mortal x) (perfect x)))))
(assert (not (forall ((x H)) (not (and (mortal x) (perfect x)) ))))

(check-sat)
(pop)

(push)
(declare-sort H)
(declare-fun men (H) bool) ;mortal
(declare-fun lie (H) bool) ;lie 
(declare-fun mortal (H) bool)

(assert (forall ((x H)) (=> (men x) (mortal x))))
(assert (exists ((x H)) (and (mortal x) (lie x)) ))
(assert (not (exists ((x H)) (and (men x) (lie x)) )))

(check-sat)
(pop)
