import units

struct Item {
	n int
}

type MyValue = Item | string

fn main() {
	println(units.same([MyValue('a')], [MyValue('a')]))
	println(units.same([MyValue('a')], [MyValue('b')]))
}
