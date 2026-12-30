module main

import lib

struct Zan {
	n int
}

fn (b Zan) check() string {
	return 'main${b.n}'
}

type Thing = Zan
type Kept = lib.Bound[Zan]

fn main() {
	a := lib.Anything(Thing(Zan{ n: 7 }))
	println('${lib.holds(a, Zan{})} ${lib.back(a, Zan{}).n}')
	c := lib.Checker(Kept(lib.Bound[Zan]{
		proto: Zan{ n: 8 }
	}))
	println('${lib.open(c, Zan{})} ${lib.proto(c, Zan{}).n}')
}
