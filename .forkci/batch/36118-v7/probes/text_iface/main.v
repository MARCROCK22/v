module main

import lib

struct Ban {
	n int
}

fn main() {
	println(lib.open(Ban{ n: 7 }).n)
}
