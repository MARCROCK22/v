module main

import lib

struct Ban {
	n int
}

fn main() {
	println(lib.guarded(Ban{ n: 7 }))
}
