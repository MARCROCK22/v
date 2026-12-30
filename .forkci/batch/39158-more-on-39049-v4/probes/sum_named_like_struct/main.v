import units

type Thing = int | string

fn main() {
	println(units.same(Thing('a'), Thing('a')))
	println(units.same(Thing('a'), Thing('b')))
}
