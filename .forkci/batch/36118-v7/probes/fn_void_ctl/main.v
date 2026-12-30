module main

import lib

struct Zan {
	n int
}

fn same(b Zan) Zan {
	return Zan{ n: b.n + 6 }
}

type Act = lib.Bound[fn (Zan, int)] | lib.Free

fn main() {
	bound := lib.Bound[fn (Zan, int)]{
		proto: fn (b Zan, i int) {}
	}
	println(lib.is_it(Act(bound), Zan{}))
	println(lib.is_it(Act(lib.Free{}), Zan{}))
}
