module main

import lib

struct Zan {
	Error
	n int
}

fn (b Zan) msg() string {
	return 'main ${b.n}'
}

fn main() {
	println(lib.fail(Zan{ n: 7 }))
	println(lib.plain(Zan{ n: 7 }))
}
