(declare-datatypes () ((province Vr Co So Lo Mi Be Br Pv Le Mo Cr Mn)))
(declare-fun c (province) Int) ;color
(declare-fun b (province province) bool) ;border


(assert (forall  ((x province) (y province)) (=> (b x y) (not (= (c x) (c y))))))

(assert (and (b So Co) (b So Le) (b So Be) (b So Br)
(b Co So) (b Co Mo) (b Co Le) (b Co Vr)
(b Le Co) (b Le Mo) (b Le So) (b Le Be)
(b Be So) (b Be Br) (b Be Mi) (b Be Le) (b Be Mo) (b Be Cr)
(b Br So) (b Br Be) (b Br Mn) (b Br Cr)
(b Vr Co) (b Vr Mi) (b Vr Mo) 
(b Mi Pv) (b Mi Vr) (b Mi Mo) (b Mi Lo) (b Mi Cr) (b Mi Be)
(b Lo Mi) (b Lo Cr) (b Lo Pv)
(b Cr Mi) (b Cr Lo) (b Cr Be) (b Cr Br) (b Cr Mn)
(b Mo Vr) (b Mo Mi) (b Mo Co) (b Mo Le) (b Mo Be)
(b Mn Br) (b Mn Cr)
(b Pv Mi) (b Pv Lo)
))

(push)
(assert (forall ((x province)) (and (<= (c x) 3) (>= (c x) 1))))
(check-sat)
(pop)