import units

struct Item {
	n int
}

type MyValue = Item | string

fn main() {
	println(units.picked([MyValue('a'), MyValue(Item{1}), MyValue('b')], MyValue('a')))
}
