module main

import lib

struct Zan {
	n int
}

fn main() {
	println(lib.guarded(Zan{ n: 7 }))
}
