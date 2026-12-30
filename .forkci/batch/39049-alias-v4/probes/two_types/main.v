import units

type Degree = string

fn main() {
	println(units.same(Degree('a'), Degree('b')))
	println(units.same(units.Degree(1.25), units.Degree(1.75)))
	println(units.same('a', 'a'))
}
