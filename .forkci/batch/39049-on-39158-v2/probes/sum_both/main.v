import units

struct Item {
	n int
}

type Value = Item | string

fn main() {
	println(units.same(Value('a'), Value('b')))
	println(units.same(units.Value('a'), units.Value('b')))
	println(units.same(units.Value('a'), units.Value(units.Thing{1})))
	println(units.has([units.Value('a')], units.Value('b')))
}
