import units

type Degree = string

fn main() {
	println(units.same(Degree('ab'), Degree('ab')))
	println(units.differ(Degree('ab'), Degree('ab')))
	println(units.less(Degree('a'), Degree('b')))
	println(units.less(Degree('b'), Degree('b')))
	println(units.add(Degree('a'), Degree('b')))
}
