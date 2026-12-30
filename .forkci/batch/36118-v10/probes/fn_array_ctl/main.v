module main

import lib

struct Zan {
	n int
}

fn same(b Zan) Zan {
	return Zan{ n: b.n + 6 }
}

type Act = lib.Bound[[]fn (Zan) Zan] | lib.Free

fn main() {
	bound := lib.Bound[[]fn (Zan) Zan]{
		proto: [same]
	}
	println(lib.is_it(Act(bound), Zan{}))
	println(lib.is_it(Act(lib.Free{}), Zan{}))
}
