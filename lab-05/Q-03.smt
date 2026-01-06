(declare-sort H)
(declare-fun Knight (H) bool)
(declare-fun Knave (H) bool)
(declare-const Zed H)
(declare-const Alice H)
(assert (forall ((x H)) (= (Knight x) (not (Knave x)))))


(assert (= (Knight Zed) (or (Knight Zed) (Knave Alice) )))
(assert (= (Knight Alice) (xor (Knight Zed) (Knight Alice) )))

(check-sat)
(get-value ((Knight Alice) (Knight Zed)))

(assert (not (and (not (Knight Zed)) (Knight Alice))))
(check-sat)     