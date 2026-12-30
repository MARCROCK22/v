import units

struct Item {
	n int
}

type Value = Item | string

struct Cell {
	v Value
}

fn (c Cell) area() int {
	return 1
}

fn main() {
	println(units.shapes_same(Cell{'a'}, Cell{'a'}))
	println(units.shapes_same(Cell{'a'}, Cell{'b'}))
}
