import units

struct Item {
	n int
}

type MyValue = Item | string

fn main() {
	println(units.same(MyValue('a'), MyValue('b')))
	println(units.same(units.Value('a'), units.Value('b')))
	println(units.same(units.Value('a'), units.Value(units.Thing{1})))
	println(units.has([units.Value('a')], units.Value('b')))
}
