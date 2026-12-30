import units

struct Item {
	n int
}

type Value = Item | string

fn main() {
	println(units.Pair[Value]{Value(Item{1}), Value(Item{1})}.equal())
	println(units.Pair[Value]{Value(Item{1}), Value(Item{2})}.equal())
}
