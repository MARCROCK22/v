import units

struct Item {
	n int
}

type MyValue = Item | string

fn main() {
	println(units.has([MyValue('a'), MyValue(Item{1})], MyValue('b')))
	println(units.has([MyValue('a'), MyValue(Item{1})], MyValue(Item{1})))
}
