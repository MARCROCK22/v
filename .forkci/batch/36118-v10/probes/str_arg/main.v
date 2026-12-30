module main

import lib

struct Ban {
	n int
}

fn main() {
	println(lib.show(Ban{ n: 7 }).contains('n: 7'))
}
