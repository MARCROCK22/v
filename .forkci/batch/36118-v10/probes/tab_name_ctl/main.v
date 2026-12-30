module main

import lib

struct Zan {
	n int
}

fn main() {
	println(lib.name(Zan{ n: 7 }))
	println(lib.name(lib.Ban{}))
}
