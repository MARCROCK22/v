module main

import lib

struct Zrate[T] {
	n T
}

fn main() {
	println(lib.shown(Zrate[int]{ n: 7 }))
}
