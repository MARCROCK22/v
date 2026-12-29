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
	println(lib.clo(Al([1]), fn (s Al) string { return s.str() }))
}
