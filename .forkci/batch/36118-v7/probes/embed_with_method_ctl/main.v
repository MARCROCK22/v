module main

import lib

struct Base {
	k int
}

fn (b Base) check() string {
	return 'main'
}

struct Zan {
	Base
	n int
}

fn main() {
	println(lib.guarded(Zan{ n: 7 }))
}
