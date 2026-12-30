import units

struct Item {
	n int
}

type MyValue = Item | string

struct Cell {
	v MyValue
}

fn (c Cell) area() int {
	return 1
}

fn main() {
	println(units.shapes_same(Cell{'a'}, Cell{'a'}))
	println(units.shapes_same(Cell{'a'}, Cell{'b'}))
}
