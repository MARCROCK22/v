import units

struct Item {
	n int
}

type MyValue = Item | string

fn main() {
	println(units.closed(MyValue(Item{1}), MyValue(Item{1})))
	println(units.closed(MyValue(Item{1}), MyValue(Item{2})))
}
