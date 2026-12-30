import units

struct Item {
	n int
}

type MyValue = Item | string

struct Cell {
	v MyValue
}

fn main() {
	println(units.same(Cell{'a'}, Cell{'a'}))
	println(units.same(Cell{'a'}, Cell{'b'}))
}
