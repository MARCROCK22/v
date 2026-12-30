module main

import lib

struct Ban {
	n int
}

fn same(b Ban) Ban {
	return Ban{ n: b.n + 6 }
}

fn main() {
	println(lib.gen_it(Ban{ n: 7 }, same))
}
