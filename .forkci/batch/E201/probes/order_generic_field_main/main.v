module main

import value { Box, Item }

struct S {
	b Box[int]
}

fn main() {
	println('${S{}.b.id}')
}
