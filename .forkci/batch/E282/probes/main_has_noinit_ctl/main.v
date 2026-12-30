module main

import a

@[noinit]
struct Cup[T] {
	label T
}

fn main() {
	println(a.make(7).value)
}
