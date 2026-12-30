module main

import shape

enum Kind {
	a
	$if shape.size == 5 {
		b
	} $else {
		c
	}
}

fn main() {
	println(Kind.b)
}
