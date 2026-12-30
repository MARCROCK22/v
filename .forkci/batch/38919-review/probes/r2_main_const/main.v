module main

import m

struct Local {
	size int
}

const lib = Local{99}

fn main() {
	println(m.Box{}.n)
	println(lib.size)
}
