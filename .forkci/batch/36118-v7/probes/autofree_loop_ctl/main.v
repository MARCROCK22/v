module main

import lib

struct Zan {
	n int
}

fn main() {
	println(lib.count(Zan{ n: 7 }))
}
