module main

import value { Box, Item }

fn r() Item {
	return Item{}
}

fn main() {
	println('${r().id}')
}
