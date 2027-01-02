fn make_grid() [2][2]int {
	return [[1, 2]!, [3, 4]!]!
}

const grid = make_grid()

fn main() {
	println('${grid}')
	println(grid.str())
	println(grid[1][0])
}
