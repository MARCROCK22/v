import units

struct Item {
	n int
}

type Value = Item | string

fn main() {
	println(units.has([Value('a'), Value(Item{1})], Value('b')))
	println(units.has([Value('a'), Value(Item{1})], Value(Item{1})))
}
