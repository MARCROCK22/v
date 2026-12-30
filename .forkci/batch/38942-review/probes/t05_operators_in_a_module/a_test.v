module main

import grid

fn test_a() {
	assert grid.Holder{grid.Items{[1, 2]}} in [grid.Holder{grid.Items{[1, 3]}}]
	assert grid.Holder{grid.Items{[1, 2]}} !in [grid.Holder{grid.Items{[2, 2]}}]
}
