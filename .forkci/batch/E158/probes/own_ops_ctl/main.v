import units

type MyDegree = string

fn (a MyDegree) == (b MyDegree) bool {
	return string(a)[0] == string(b)[0]
}

fn (a MyDegree) < (b MyDegree) bool {
	return string(a)[0] < string(b)[0]
}

fn main() {
	println(units.ops(MyDegree('ab'), MyDegree('ac')))
	println(units.ops(MyDegree('ab'), MyDegree('b')))
}
