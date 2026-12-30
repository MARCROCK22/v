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
	println(lib.unwrap(Ge[int]{ z: 4 }))
}
