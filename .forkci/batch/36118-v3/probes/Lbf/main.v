module main

import lib

struct Zed {
	n int
}

struct Kick {
	n int
}

struct Free {
	n int
}

fn main() {
	println('ban ${lib.box(Zed{})}')
	w := lib.wrap(Zed{})
	println('main ${w is lib.Bound[Zed]} ${w is lib.Bound[lib.Ban]}')
}
