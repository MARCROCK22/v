import units

type Degree = string

fn (a Degree) == (b Degree) bool {
	return string(a)[0] == string(b)[0]
}

fn main() {
	println(units.find([Degree('ab'), Degree('b')], Degree('ac')))
}
