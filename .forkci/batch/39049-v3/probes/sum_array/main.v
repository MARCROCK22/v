import units

struct Item {
	n int
}

type Value = Item | string

fn main() {
	println(units.same([Value('a')], [Value('a')]))
	println(units.same([Value('a')], [Value('b')]))
}
