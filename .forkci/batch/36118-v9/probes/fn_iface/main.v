module main

import lib

struct Ban {
	n int
}

fn same(b Ban) Ban {
	return Ban{ n: b.n + 6 }
}

fn main() {
	bound := lib.Bound[fn (b Ban) Ban]{
		proto: same
	}
	println(lib.test(lib.Any(bound), Ban{ n: 1 }))
	println(lib.test(lib.Any(lib.Free{}), Ban{ n: 1 }))
}
