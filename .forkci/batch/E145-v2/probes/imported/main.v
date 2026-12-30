module main

import shapes

fn main() {
	println(shapes.describe('a', none))
	println(shapes.value_or(none, 3))
	println(shapes.value_or(none, 'b'))
	println(shapes.wrapped('c'))
}
