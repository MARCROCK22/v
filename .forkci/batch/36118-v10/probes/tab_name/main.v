module main

import lib

struct Ban {
	n int
}

fn main() {
	println(lib.name(Ban{ n: 7 }))
	println(lib.name(lib.Ban{}))
}
