module main

import grid

fn main() {
	println(grid.Holder{grid.Items{[1, 2]}}.items.list.len)
}
