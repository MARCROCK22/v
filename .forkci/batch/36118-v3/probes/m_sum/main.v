module main

import lib

struct Ban {
	n int
}

struct Free {
	n int
}

fn main() {
	println('either free ${lib.either(Free{})}')
	println('either ban ${lib.either(Ban{})}')
	println('either lib ${lib.either(lib.Ban{})}')
	println('raw free ${lib.raw(Free{})}')
	println('raw ban ${lib.raw(Ban{})}')
	println('raw lib ${lib.raw(lib.Ban{})}')
}
