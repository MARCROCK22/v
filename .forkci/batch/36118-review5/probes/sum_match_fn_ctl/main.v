module main

import lib

struct Zan {
	n int
}

fn same(b Zan) Zan {
	return Zan{ n: b.n + 6 }
}

type Act = lib.Bound[fn (Zan) Zan] | lib.Free

fn main() {
	ban := Zan{
		n: 7
	}
	other := Zan{
		n: 1
	}
	bound := lib.Bound[fn (Zan) Zan]{
		proto: same
	}
	_ = other
	println(lib.match_it(Act(bound), ban))
	println(lib.match_it(Act(lib.Free{}), ban))
}
