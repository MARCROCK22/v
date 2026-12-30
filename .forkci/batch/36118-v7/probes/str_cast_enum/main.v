module main

import lib

enum Ban {
	a
	b
}

fn main() {
	println(lib.show(Ban.b).contains('b'))
}
