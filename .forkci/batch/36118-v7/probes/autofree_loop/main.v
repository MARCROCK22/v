module main

import lib

struct Ban {
	n int
}

fn main() {
	println(lib.count(Ban{ n: 7 }))
}
