import units

struct Item {
	n int
}

type Value = Item | string

fn main() {
	println(Value('a') == Value('a'))
	println(Value('a') == Value('b'))
	println(units.same(Value('a'), Value('b')))
	println([Value('a')] == [Value('b')])
}
