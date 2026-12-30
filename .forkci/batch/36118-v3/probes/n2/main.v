module main

import lib

struct Ban {
	n int
}

fn main() {
	w := lib.wrap(Ban{ n: 1 })
	l := lib.wrap(lib.Ban{})
	println(w is lib.Bound[Ban])
	println(l is lib.Bound[Ban])
}
