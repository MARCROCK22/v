module main

import a

@[noinit]
struct Box[T] {
	label T
}

fn main() {
	println(a.make(7).value)
}
