import units

struct Item {
	n int
}

type MyValue = Item | string

fn main() {
	println(units.mixed(MyValue('a'), MyValue('b')))
	println(units.mixed(1, 1))
}
