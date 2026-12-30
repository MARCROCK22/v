import units

struct Item {
	n int
}

type Value = Item | string

fn main() {
	println(units.count([Value('a'), Value(Item{1}), Value('a')], Value('a')))
}
