module main

import grid

fn main() {
	println(grid.Holder{grid.Items{[1, 2]}} in [grid.Holder{grid.Items{[1, 3]}}])
	println(grid.Holder{grid.Items{[1, 2]}} in [grid.Holder{grid.Items{[2, 2]}}])
}
