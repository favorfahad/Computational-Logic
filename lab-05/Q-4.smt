(declare-datatypes () ((H a m g)))
(declare-datatypes () ((E r s)))
(declare-fun climber (H) bool)
(declare-fun skiier (H) bool)
(declare-fun love (H E) bool)


(assert (forall ((x H)) (=> (not (skiier x)) (climber x) )))
(assert (forall ((x H)) (=>  (climber x) (not (love x r)))))
(assert (forall ((x H)) (=> (not (love x s)) (not (skiier x)) )))
(assert (forall ((x E)) (=> (love m x) (not (love a x)) )))
(assert (and (love a r) (love a s)))


(push)
;negation of the assertion to be checked
(assert (forall ((x H)) (not (and (not (climber x)) (skiier x)))))
(check-sat)

; the exercise is solved, the query has a positive answer
; as an extra task, we want to know who is the person who is skier and not climber
(pop)
(check-sat)     
(get-value ( (and (not (climber a)) (skiier a)) ))
(get-value ( (and (not (climber g)) (skiier g)) ))
(get-value ( (and (not (climber m)) (skiier m)) ))

