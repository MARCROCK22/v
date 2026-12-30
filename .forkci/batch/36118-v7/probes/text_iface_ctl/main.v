module main

import lib

struct Zan {
	n int
}

fn main() {
	println(lib.open(Zan{ n: 7 }).n)
}
