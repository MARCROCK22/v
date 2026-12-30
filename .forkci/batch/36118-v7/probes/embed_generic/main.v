module main

import lib

struct Crate[T] {
	n T
}

struct Outer {
	Crate[int]
}

fn main() {
	println(lib.guarded(Outer{}))
}
