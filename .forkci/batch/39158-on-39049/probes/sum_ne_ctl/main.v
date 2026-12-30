import units

struct Item {
	n int
}

type MyValue = Item | string

fn main() {
	println(units.differ(MyValue('a'), MyValue('a')))
	println(units.differ(MyValue('a'), MyValue('b')))
}
