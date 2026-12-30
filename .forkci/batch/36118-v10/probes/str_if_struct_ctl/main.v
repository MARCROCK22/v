module main

import lib

struct Zan {
	n int
}

fn main() {
	println(lib.shown(Zan{ n: 7 }))
}
