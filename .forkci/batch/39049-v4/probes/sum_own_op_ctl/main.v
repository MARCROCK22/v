import units

struct Item {
	n int
}

type MyValue = Item | string

fn (a MyValue) == (b MyValue) bool {
	x := a as string
	y := b as string
	return x.len == y.len
}

fn main() {
	println(units.same(MyValue('a'), MyValue('ab')))
	println(units.same(MyValue('a'), MyValue('b')))
}
