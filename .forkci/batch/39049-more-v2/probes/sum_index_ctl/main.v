import units

struct Item {
	n int
}

type MyValue = Item | string

fn main() {
	println(units.eqi(MyValue(Item{1}), MyValue(Item{1})))
	println(units.eqi(MyValue(Item{1}), MyValue(Item{2})))
}
