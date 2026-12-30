import units

type Degree = string

fn (a Degree) == (b Degree) bool {
	return string(a)[0] == string(b)[0]
}

fn (a Degree) < (b Degree) bool {
	return string(a)[0] < string(b)[0]
}

fn main() {
	println(units.ops(Degree('ab'), Degree('ac')))
	println(units.ops(Degree('ab'), Degree('b')))
}
