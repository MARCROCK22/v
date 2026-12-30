import units

struct Item {
	n int
}

type MyValue = Item | string

fn main() {
	println(units.same(units.Pair[MyValue]{1, MyValue(Item{1})}, units.Pair[MyValue]{1, MyValue(Item{1})}))
	println(units.same(units.Pair[MyValue]{1, MyValue(Item{1})}, units.Pair[MyValue]{1, MyValue(Item{2})}))
}
