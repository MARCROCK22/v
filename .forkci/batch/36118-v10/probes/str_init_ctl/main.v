module main

import lib

struct Zan {
	n int
}

fn main() {
	println(lib.show(Zan{ n: 7 }).contains('n: 7'))
}
