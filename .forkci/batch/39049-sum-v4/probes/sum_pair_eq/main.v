import units

struct Item {
	n int
}

type Value = Item | string

fn main() {
	println(units.same(units.Pair[Value]{1, Value(Item{1})}, units.Pair[Value]{1, Value(Item{1})}))
	println(units.same(units.Pair[Value]{1, Value(Item{1})}, units.Pair[Value]{1, Value(Item{2})}))
}
