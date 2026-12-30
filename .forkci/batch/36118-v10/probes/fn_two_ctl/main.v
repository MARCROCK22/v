module main

import lib

struct Zan {
	n int
}

fn same(b Zan) Zan {
	return Zan{ n: b.n + 6 }
}

type Act = lib.Bound[fn (Zan) Zan] | lib.Bound[fn (lib.Ban) lib.Ban]

fn main() {
	println(lib.which(Act(lib.Bound[fn (Zan) Zan]{ proto: same }), Zan{}))
	println(lib.which(Act(lib.Bound[fn (lib.Ban) lib.Ban]{ proto: lib.own }), Zan{}))
}
