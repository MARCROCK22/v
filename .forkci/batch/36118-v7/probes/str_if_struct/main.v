module main

import lib

struct Ban {
	n int
}

fn main() {
	println(lib.shown(Ban{ n: 7 }))
}
