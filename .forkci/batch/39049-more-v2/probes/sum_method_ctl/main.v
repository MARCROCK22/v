import units

struct Item {
	n int
}

type MyValue = Item | string

fn main() {
	println(units.Pair[MyValue]{MyValue(Item{1}), MyValue(Item{1})}.equal())
	println(units.Pair[MyValue]{MyValue(Item{1}), MyValue(Item{2})}.equal())
}
