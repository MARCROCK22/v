import units

type MyDegree = string

fn (a MyDegree) == (b MyDegree) bool {
	return string(a)[0] == string(b)[0]
}

fn main() {
	println(units.same(MyDegree('ab'), MyDegree('ac')))
	println(units.same(MyDegree('ab'), MyDegree('b')))
	println(units.less(MyDegree('a'), MyDegree('b')))
}
