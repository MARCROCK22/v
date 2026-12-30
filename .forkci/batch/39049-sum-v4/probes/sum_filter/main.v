import units

struct Item {
	n int
}

type Value = Item | string

fn main() {
	println(units.picked([Value('a'), Value(Item{1}), Value('b')], Value('a')))
}
