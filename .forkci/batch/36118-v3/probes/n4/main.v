module main

import lib

struct Ban {
	n int
}

fn main() {
	w := lib.wrap(Ban{ n: 1 })
	if w is lib.Bound[Ban] {
		println(w.proto.n)
	} else { println('else') }
}
