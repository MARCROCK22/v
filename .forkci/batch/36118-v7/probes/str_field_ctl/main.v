module main

import lib

struct Zan {
	n int
}

struct Outer {
	a int
	b Zan
}

fn main() {
	println(lib.fields(Outer{}))
}
