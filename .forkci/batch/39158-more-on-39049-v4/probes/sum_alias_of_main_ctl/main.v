import units

struct Item {
	n int
}

type MyValue = Item | string
type Other = MyValue

fn main() {
	println(units.same(Other(MyValue('a')), Other(MyValue('a'))))
	println(units.same(Other(MyValue('a')), Other(MyValue('b'))))
}
