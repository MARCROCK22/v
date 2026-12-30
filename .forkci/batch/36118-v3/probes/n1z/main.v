module main

import lib

struct Zed {
	n int
}

fn main() {
	w := lib.wrap(Zed{ n: 1 })
	println(w is lib.Bound[Zed])
}
