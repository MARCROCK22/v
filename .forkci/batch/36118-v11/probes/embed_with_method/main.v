module main

import lib

struct Base {
	k int
}

fn (b Base) check() string {
	return 'main'
}

struct Ban {
	Base
	n int
}

fn main() {
	println(lib.guarded(Ban{ n: 7 }))
}
