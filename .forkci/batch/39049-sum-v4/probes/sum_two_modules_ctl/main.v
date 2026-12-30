import mid
import units

struct Item {
	n int
}

type MyValue = Item | string

fn main() {
	println(mid.same(MyValue('a'), MyValue('a')))
	println(mid.same(MyValue('a'), MyValue('b')))
	println(mid.same(units.Value('a'), units.Value('b')))
}
