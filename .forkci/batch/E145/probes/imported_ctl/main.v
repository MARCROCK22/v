module main

import shapes
import shapes as s
import shapes { value_or }

fn main() {
	println(shapes.describe[string]('a', none))
	println(s.value_or[int](none, 3))
	println(value_or[string](none, 'b'))
	println(shapes.wrapped('c'))
}
