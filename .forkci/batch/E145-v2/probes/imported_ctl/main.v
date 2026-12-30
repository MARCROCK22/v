module main

import shapes

fn main() {
	println(shapes.describe[string]('a', none))
	println(shapes.value_or[int](none, 3))
	println(shapes.value_or[string](none, 'b'))
	println(shapes.wrapped('c'))
}
