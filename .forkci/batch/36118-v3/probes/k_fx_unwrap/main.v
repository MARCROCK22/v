module main

import lib

struct St {
	n int
}

type Al = []int

struct Ge[T] {
	z T
}

fn main() {
	println(lib.unwrap([St{ n: 1 }]!))
}
