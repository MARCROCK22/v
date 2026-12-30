import units

struct Item {
	n int
}

type MyValue = Item | string

fn main() {
	println(units.count([MyValue('a'), MyValue(Item{1}), MyValue('a')], MyValue('a')))
}
