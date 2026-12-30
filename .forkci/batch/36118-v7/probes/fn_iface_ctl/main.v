module main

import lib

struct Zan {
	n int
}

fn same(b Zan) Zan {
	return Zan{ n: b.n + 6 }
}

fn main() {
	bound := lib.Bound[fn (b Zan) Zan]{
		proto: same
	}
	println(lib.test(lib.Any(bound), Zan{ n: 1 }))
	println(lib.test(lib.Any(lib.Free{}), Zan{ n: 1 }))
}
