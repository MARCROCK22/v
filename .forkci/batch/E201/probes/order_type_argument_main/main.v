module main

import value { Box, Item }

struct Cell[T] {
	v T
}

fn main() {
	println('${Cell[Item]{}.v.id}')
}
