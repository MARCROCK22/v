module main

import lib

enum Mode {
	y
	on
}

pub fn Mode.num() int {
	return 1
}

struct Cfg {
	n int = Mode.num()
}

fn main() {
	println(lib.make[Cfg]().n)
	println(lib.f())
}
