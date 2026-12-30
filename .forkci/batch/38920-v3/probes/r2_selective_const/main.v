module main

import m

struct Local {
	size int
}

const size = 99

fn main() {
	println(m.Box{}.n)
	println(size)
}
