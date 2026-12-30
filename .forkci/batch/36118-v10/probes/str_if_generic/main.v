module main

import lib

struct Crate[T] {
	n T
}

fn main() {
	println(lib.shown(Crate[int]{ n: 7 }))
}
