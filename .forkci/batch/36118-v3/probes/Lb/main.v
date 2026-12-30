module main

import lib

struct Ban {
	n int
}

struct Kick {
	n int
}

struct Free {
	n int
}

fn main() {
	println('ban ${lib.box(Ban{})}')
	w := lib.wrap(Ban{})
	println('main ${w is lib.Bound[Ban]} ${w is lib.Bound[lib.Ban]}')
}
