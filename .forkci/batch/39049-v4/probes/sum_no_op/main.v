import units

struct Item {
	n int
}

type Value = Item | string

fn main() {
	println(units.same(Value(Item{1}), Value(Item{1})))
	println(units.same(Value(Item{1}), Value(Item{2})))
	println(units.same(Value('a'), Value('b')))
}
