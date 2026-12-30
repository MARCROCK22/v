module main

import m

struct Local {
	size int
}


fn main() {
	lib := Local{99}
	println(m.Box{}.n)
	println(lib.size)
}
