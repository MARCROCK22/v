import units

struct Item {
	n int
}

type MyValue = Item | string

fn main() {
	println(units.same(MyValue(Item{1}), MyValue(Item{1})))
	println(units.same(MyValue(Item{1}), MyValue(Item{2})))
	println(units.same(MyValue('a'), MyValue('b')))
}
