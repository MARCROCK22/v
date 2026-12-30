import units

struct Item {
	n int
}

type MyValue = Item | string
type Outer = MyValue | int

fn main() {
	println(units.same(Outer(MyValue('a')), Outer(MyValue('a'))))
	println(units.same(Outer(MyValue('a')), Outer(MyValue('b'))))
}
