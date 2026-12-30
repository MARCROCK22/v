module main

import m

struct Local {
	size int
}


fn main() {
	size := 99
	println(m.Box{}.n)
	println(size)
}
