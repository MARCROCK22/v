module main

import lib

enum Zan {
	a
	b
}

fn main() {
	println(lib.show(Zan.b).contains('b'))
}
