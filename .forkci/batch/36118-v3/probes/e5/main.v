module main

import lib

struct Ge[T] {
	z T
}

struct Fg[T] {
	z T
}

fn main() {
	println("${lib.clo(Fg[int]{ z: 4 }, fn (s Fg[int]) string { return s.z.str() })}")
}
