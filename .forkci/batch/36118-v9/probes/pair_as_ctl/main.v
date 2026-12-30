module main

import lib

struct Zan {
	n int
}

fn main() {
	println(lib.first(Zan{ n: 7 }).n)
	println(lib.second(Zan{ n: 8 }).n)
}
