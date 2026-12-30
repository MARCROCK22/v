import units

type MyDegree = string

fn (a MyDegree) == (b MyDegree) bool {
	return string(a)[0] == string(b)[0]
}

fn main() {
	println(units.find([MyDegree('ab'), MyDegree('b')], MyDegree('ac')))
}
