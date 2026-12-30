module main

import lib

enum Zan {
	a
	b
}

fn main() {
	println(lib.shown(Zan.b))
}
