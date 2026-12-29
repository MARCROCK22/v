module main

import lib

struct Ban {
	n int
}

struct Free {
	n int
}

fn main() {
	println('raw free ${lib.raw(Free{})}')
	println('raw ban ${lib.raw(Ban{})}')
	println('raw lib ${lib.raw(lib.Ban{})}')
}
