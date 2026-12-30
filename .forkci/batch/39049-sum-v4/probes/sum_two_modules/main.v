import mid
import units

struct Item {
	n int
}

type Value = Item | string

fn main() {
	println(mid.same(Value('a'), Value('a')))
	println(mid.same(Value('a'), Value('b')))
	println(mid.same(units.Value('a'), units.Value('b')))
}
