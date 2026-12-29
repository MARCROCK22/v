module main

import lib

struct Ban {
	n int
}

fn main() {
	w := lib.wrap(Ban{ n: 1 })
	println(w is lib.Bound[Ban])
	println(w is lib.Bound[lib.Ban])
}
