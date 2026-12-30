import units

struct Item {
	n int
}

type Value = Item | string

fn main() {
	println(units.closed(Value(Item{1}), Value(Item{1})))
	println(units.closed(Value(Item{1}), Value(Item{2})))
}
