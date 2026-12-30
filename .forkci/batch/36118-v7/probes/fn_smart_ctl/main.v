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
	println(lib.call(Act(lib.Bound[fn (Zan) Zan]{ proto: same }), Zan{ n: 1 }).n)
	println(lib.call(Act(lib.Free{}), Zan{ n: 1 }).n)
}
