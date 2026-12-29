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
	println(lib.clo(Ge[int]{ z: 4 }, fn (s Ge[int]) string { return s.str() }))
}
