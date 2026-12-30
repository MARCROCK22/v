import units

struct Item {
	n int
}

type Value = Item | string
type Other = Value

fn main() {
	println(units.same(Other(Value('a')), Other(Value('a'))))
	println(units.same(Other(Value('a')), Other(Value('b'))))
}
