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
	println(lib.if_it(Act(bound), other).n)
	println(lib.if_it(Act(lib.Free{}), other).n)
}
