module main

import lib

struct Zan {
	n int
}

fn same(b Zan) Zan {
	return Zan{ n: b.n + 6 }
}

fn main() {
	println(lib.gen_it(Zan{ n: 7 }, same))
}
