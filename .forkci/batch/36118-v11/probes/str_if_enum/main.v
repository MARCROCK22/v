module main

import lib

enum Ban {
	a
	b
}

fn main() {
	println(lib.shown(Ban.b))
}
