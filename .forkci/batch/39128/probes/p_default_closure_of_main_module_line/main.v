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
	cb fn () int = fn () int {
		return 9
	}
	n  int = Mode.num()
}

fn main() {
	c := lib.make[Cfg]()
	println('${c.n} ${c.cb()}')
	println(lib.f())
}
