import units

struct Item {
	n int
}

type Value = Item | string
type Outer = Value | int

fn main() {
	println(units.same(Outer(Value('a')), Outer(Value('a'))))
	println(units.same(Outer(Value('a')), Outer(Value('b'))))
}
