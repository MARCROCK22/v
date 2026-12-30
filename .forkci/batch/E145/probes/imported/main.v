module main

import shapes
import shapes as s
import shapes { value_or }

fn main() {
	println(shapes.describe('a', none))
	println(s.value_or(none, 3))
	println(value_or(none, 'b'))
	println(shapes.wrapped('c'))
}
