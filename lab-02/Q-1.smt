
; MG = Mary goes
; LG = Lucia goes
; R  = it rains

(declare-const MG Bool)
(declare-const LG Bool)
(declare-const R Bool)

(assert (=> LG MG))       ; Mary goes to the party if Lucia goes.
(assert (=> R (not LG)))  ; If it rains, Lucia does not go to the party.

; The inference is correct iff negating the conclusion we get unsat
(assert (not (=> (not R) MG)))
(check-sat)
