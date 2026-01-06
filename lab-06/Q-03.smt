(declare-datatypes () ((H A B C D)))
(declare-fun lie (H) bool)
(declare-fun e (H) bool) ;eat

(assert ((_ at-most 1) (e A) (e B) (e C) (e D)))
(assert (or (e A) (e B) (e C) (e D)))

(assert (= (not (lie A)) (e B)))
(assert (= (not (lie B)) (e D)))
(assert (= (not (lie C)) (not (e C))))
(assert (= (not (lie D)) (lie B)))

(assert ((_ at-most 1) (not (lie A)) (not (lie B))(not (lie C))(not (lie D))))
(assert (or (not (lie A)) (not (lie B))(not (lie C))(not (lie D))))

(check-sat)
(get-value ((e A) (e B) (e C) (e D)))

(assert (not (e C)))
(check-sat)