module main

import shapes { describe, value_or }

fn main() {
	println(describe('a', none))
	println(value_or(none, 3))
	println(value_or(none, 'b'))
}
