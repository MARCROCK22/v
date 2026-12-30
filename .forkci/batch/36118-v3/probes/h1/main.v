module main

import lib

struct Ge[T] {
	z T
}

struct Fg[T] {
	z T
}

fn main() {
	println("${lib.tests(Ge[int]{ z: 4 })} ${lib.clo(Ge[int]{ z: 4 }, fn (s Ge[int]) string { return s.z.str() })}")
}
