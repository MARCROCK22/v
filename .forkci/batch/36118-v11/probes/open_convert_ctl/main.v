module main

import lib

struct Zan {
	n int
}

fn (b Zan) invoke() string {
	return 'main ${b.n}'
}

fn main() {
	println(lib.call(Zan{ n: 7 }))
}
