module main

import m

struct Local {
	size int
}


fn main() {
	lib := 5
	println(m.Box{}.n)
	println(lib)
}
