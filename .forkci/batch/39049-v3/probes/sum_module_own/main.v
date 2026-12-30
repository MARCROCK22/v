import units

struct Item {
	n int
}

type Value = Item | string

fn main() {
	println(Value('a') == Value('b'))
	println(units.run())
}
