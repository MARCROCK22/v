module main

import other

fn at(limit int) int {
	a := [1, 2, 3]!
	b := [4, 5, 6]
	return a[limit] + b[limit] + a[..limit].len + b[limit..].len
}

fn main() {
	println(at(1))
	println(other.get())
}
