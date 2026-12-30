import grid

struct Row {
	cells [size]int
}

fn main() {
	println(Row{}.cells.len)
	println(grid.area())
}
