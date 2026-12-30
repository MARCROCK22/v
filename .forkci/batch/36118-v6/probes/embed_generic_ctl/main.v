module main

import lib

struct Zrate[T] {
	n T
}

struct Outer {
	Zrate[int]
}

fn main() {
	println(lib.guarded(Outer{}))
}
