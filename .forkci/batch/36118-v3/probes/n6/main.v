module main

import lib

struct Ban {
	n int
}

fn main() {
	w := lib.wrap(Ban{ n: 1 })
	b := lib.Bound[Ban]{ proto: Ban{ n: 2 } }
	println(b.proto.n)
	println(w is lib.Bound[Ban])
}
