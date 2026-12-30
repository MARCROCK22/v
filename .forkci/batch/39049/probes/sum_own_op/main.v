import units

struct Item {
	n int
}

type Value = Item | string

fn (a Value) == (b Value) bool {
	x := a as string
	y := b as string
	return x.len == y.len
}

fn main() {
	println(units.same(Value('a'), Value('ab')))
	println(units.same(Value('a'), Value('b')))
}
