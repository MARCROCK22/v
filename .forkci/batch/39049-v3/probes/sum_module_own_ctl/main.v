import units

struct Item {
	n int
}

type MyValue = Item | string

fn main() {
	println(MyValue('a') == MyValue('b'))
	println(units.run())
}
