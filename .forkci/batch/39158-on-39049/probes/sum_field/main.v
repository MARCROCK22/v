import units

struct Item {
	n int
}

type Value = Item | string

struct Cell {
	v Value
}

fn main() {
	println(units.same(Cell{'a'}, Cell{'a'}))
	println(units.same(Cell{'a'}, Cell{'b'}))
}
