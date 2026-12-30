module main

import lib

struct Ban {
	n int
}

struct Outer {
	a int
	b Ban
}

fn main() {
	println(lib.fields(Outer{}))
}
