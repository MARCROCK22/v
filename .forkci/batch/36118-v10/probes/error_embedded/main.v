module main

import lib

struct Ban {
	Error
	n int
}

fn (b Ban) msg() string {
	return 'main ${b.n}'
}

fn main() {
	println(lib.fail(Ban{ n: 7 }))
	println(lib.plain(Ban{ n: 7 }))
}
