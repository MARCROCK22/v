import units

type Degree = string

fn (a Degree) == (b Degree) bool {
	return string(a)[0] == string(b)[0]
}

fn main() {
	println(units.same(Degree('ab'), Degree('ac')))
	println(units.same(Degree('ab'), Degree('b')))
	println(units.less(Degree('a'), Degree('b')))
}
