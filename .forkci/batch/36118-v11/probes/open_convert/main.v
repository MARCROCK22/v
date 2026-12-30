module main

import lib

struct Ban {
	n int
}

fn (b Ban) invoke() string {
	return 'main ${b.n}'
}

fn main() {
	println(lib.call(Ban{ n: 7 }))
}
