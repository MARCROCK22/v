module main

import lib

struct Ge[T] {
	z T
}

struct Fg[T] {
	z T
}

fn main() {
	println("${lib.unwrap(Fg[int]{ z: 4 }).z}")
}
