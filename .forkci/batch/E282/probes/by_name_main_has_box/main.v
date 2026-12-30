module main

import a

struct Box[T] {
	label T
}

fn main() {
	println(a.make(7).value)
}
