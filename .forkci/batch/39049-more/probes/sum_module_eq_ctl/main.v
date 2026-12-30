import units

struct Item {
	n int
}

type Entry = Item | string

fn main() {
	println(units.same(Entry(Item{1}), Entry(Item{1})))
	println(units.same(Entry(Item{1}), Entry(Item{2})))
}
