import units

struct Item {
	n int
}

type Value = Item | string

fn main() {
	println(units.differ(Value('a'), Value('a')))
	println(units.differ(Value('a'), Value('b')))
}
