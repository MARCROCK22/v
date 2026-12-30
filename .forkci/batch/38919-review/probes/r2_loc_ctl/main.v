module main

import m

struct Local {
	size int
}


fn main() {
	local := Local{99}
	println(m.Box{}.n)
	println(local.size)
}
