module main

import shapes { describe, value_or }

fn main() {
	println(describe[string]('a', none))
	println(value_or[int](none, 3))
	println(value_or[string](none, 'b'))
}
