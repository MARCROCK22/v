module main

import m

struct Local {
	size int
}

fn f(lib Local) int {
	return m.Box{}.n + lib.size
}

fn main() {
	println(f(Local{99}))
}
