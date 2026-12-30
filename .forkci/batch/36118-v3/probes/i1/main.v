module main

import lib

struct Ge[T] {
	z T
}

struct Fg[T] {
	z T
}

fn main() {
	println(lib.tests(Ge[int]{ z: 4 }))
	println(lib.tests(lib.Ge[int]{}))
	println(lib.tests(Fg[int]{}))
}
