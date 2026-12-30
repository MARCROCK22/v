import units

struct Item {
	n int
}

type Value = Item | string

fn main() {
	println(units.mixed(Value('a'), Value('b')))
	println(units.mixed(1, 1))
}
