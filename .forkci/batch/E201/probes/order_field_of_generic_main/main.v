module main

import value { Box, Item }

struct G[T] {
	i Item
	t T
}

fn main() {
	println('${G[int]{}.i.id}')
}
