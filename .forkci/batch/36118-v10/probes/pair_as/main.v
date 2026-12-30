module main

import lib

struct Ban {
	n int
}

fn main() {
	println(lib.first(Ban{ n: 7 }).n)
	println(lib.second(Ban{ n: 8 }).n)
}
